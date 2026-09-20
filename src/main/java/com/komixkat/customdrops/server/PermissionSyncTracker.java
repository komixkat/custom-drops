package com.komixkat.customdrops.server;

import com.komixkat.customdrops.CustomDropsMod;
import com.komixkat.customdrops.network.SyncPayload;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;

import java.util.Map;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;

/**
 * Keeps clients' edit permission in sync with the server.
 *
 * The server only pushes its config on join and on config changes; op/deop
 * (and permission-file edits) change a player's effective permission level
 * without any such push, so the client would keep showing "no permissions"
 * forever. This tracker remembers which canEdit flag was last sent to each
 * player and re-broadcasts the config whenever their computed flag changes.
 */
public final class PermissionSyncTracker {

    private static final Map<UUID, Boolean> LAST_SENT = new ConcurrentHashMap<>();
    private static final int CHECK_INTERVAL_TICKS = 20; // 1 second

    private static int ticks = 0;

    private PermissionSyncTracker() {}

    public static void register() {
        try {
            ServerTickEvents.END_SERVER_TICK.register(PermissionSyncTracker::onServerTick);
        } catch (Throwable t) {
            CustomDropsMod.LOGGER.warn("Could not register server permission sync tracker", t);
        }
    }

    private static void onServerTick(MinecraftServer server) {
        if (++ticks % CHECK_INTERVAL_TICKS != 0) {
            return;
        }
        for (ServerPlayer player : server.getPlayerList().getPlayers()) {
            boolean canEdit = SyncPayload.hasOpPermission(player);
            Boolean last = LAST_SENT.get(player.getUUID());
            if (last == null || last.booleanValue() != canEdit) {
                LAST_SENT.put(player.getUUID(), canEdit);
                SyncPayload.sendTo(player, CustomDropsMod.config());
            }
        }
    }

    /** Record the flag about to be sent, so re-sync only happens on real changes. */
    public static void recordSent(ServerPlayer player, boolean canEdit) {
        if (player == null) {
            return;
        }
        if (canEdit) {
            LAST_SENT.put(player.getUUID(), Boolean.TRUE);
        } else {
            LAST_SENT.put(player.getUUID(), Boolean.FALSE);
        }
    }

    public static void remove(ServerPlayer player) {
        if (player == null) {
            return;
        }
        LAST_SENT.remove(player.getUUID());
    }
}