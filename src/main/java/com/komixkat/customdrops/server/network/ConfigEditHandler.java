package com.komixkat.customdrops.server.network;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.komixkat.customdrops.CustomDropsMod;
import com.komixkat.customdrops.config.ConfigLoader;
import com.komixkat.customdrops.config.CustomDropsConfig;
import com.komixkat.customdrops.network.SyncPayload;
import net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;

public final class ConfigEditHandler {

    private static final Gson GSON = new GsonBuilder().setPrettyPrinting().create();

    private ConfigEditHandler() {}

    public static void register() {
        try {
            ServerPlayNetworking.registerGlobalReceiver(SyncPayload.ConfigEditPayload.TYPE,
                (payload, context) -> {
                    ServerPlayer player = context.player();

                    if (!SyncPayload.hasOpPermission(player)) {
                        CustomDropsMod.LOGGER.warn("Player {} attempted config edit without permission", player.getName().getString());
                        return;
                    }

                    try {
                        CustomDropsConfig incoming = GSON.fromJson(payload.configJson(), CustomDropsConfig.class);
                        if (incoming == null) return;

                        // The per-world config dir has top precedence when the server
                        // loads its config (profile first, world dir overrides on top),
                        // so saving the edit here guarantees it is what gets applied.
                        ConfigLoader.save(CustomDropsMod.worldConfigDir(context.server()), incoming);
                        CustomDropsMod.reloadConfig(context.server());

                        // The config data is updated, but the loot tables loaded in the
                        // running world are only rebuilt by a resource reload - the same
                        // step the reset command performs. Without it the new rules stay
                        // inert until the next natural reload.
                        MinecraftServer server = context.server();
                        server.reloadResources(server.getPackRepository().getSelectedIds())
                            .thenRun(() -> {
                                SyncPayload.broadcast(server, CustomDropsMod.config());
                                player.sendSystemMessage(Component.literal(
                                    "Custom Drops: rules saved and applied to the server."));
                                CustomDropsMod.LOGGER.info("Config edited by OP {}: saved to world config and applied.",
                                    player.getName().getString());
                            })
                            .exceptionally(throwable -> {
                                CustomDropsMod.LOGGER.error("Failed to reload resources after config edit", throwable);
                                return null;
                            });
                    } catch (Exception e) {
                        CustomDropsMod.LOGGER.error("Failed to apply config edit from OP {}", player.getName().getString(), e);
                    }
                });
        } catch (Throwable t) {
            CustomDropsMod.LOGGER.warn("Could not register config edit handler", t);
        }
    }
}