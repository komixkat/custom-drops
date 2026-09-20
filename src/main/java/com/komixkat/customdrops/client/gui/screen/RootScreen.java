package com.komixkat.customdrops.client.gui.screen;

import com.komixkat.customdrops.CustomDropsMod;
import com.komixkat.customdrops.client.network.ServerConfigCache;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;

public final class RootScreen extends SplitPaneScreen {

    private boolean serverView = false;
    private boolean canEdit = false;

    public RootScreen(Screen parent) {
        super(parent, Component.translatable("customdrops.menu.title"));
    }

    @Override
    protected String backButtonLabel() {
        return "Done";
    }

    @Override
    protected void buildNavigation() {
        // On a dedicated server the menu shows the rules the server is using
        // (synced from the server), not the local singleplayer profile.
        serverView = ServerConfigCache.connected()
            && Minecraft.getInstance().getSingleplayerServer() == null;
        canEdit = serverView && ServerConfigCache.canEdit();

        var config = serverView ? ServerConfigCache.config() : CustomDropsMod.config();
        int total = config.mobDrops().size() + config.blockDrops().size()
            + config.chestLoot().size() + config.fishingLoot().size()
            + config.equipmentOverrides().size();

        String category = serverView ? "Server Rules" : "Drop Categories";
        navWidget.addCategory(category, total);
        navWidget.addEntry(category, "Mob Drops (" + config.mobDrops().size() + ")", () ->
            openRules(serverView
                ? new MobDropsScreen(this, ServerConfigCache::config, LootRuleScreen.Mode.REMOTE)
                : new MobDropsScreen(this)));
        navWidget.addEntry(category, "Block Drops (" + config.blockDrops().size() + ")", () ->
            openRules(serverView
                ? new BlockDropsScreen(this, ServerConfigCache::config, LootRuleScreen.Mode.REMOTE)
                : new BlockDropsScreen(this)));
        navWidget.addEntry(category, "Chest Loot (" + config.chestLoot().size() + ")", () ->
            openRules(serverView
                ? new ChestLootScreen(this, ServerConfigCache::config, LootRuleScreen.Mode.REMOTE)
                : new ChestLootScreen(this)));
        navWidget.addEntry(category, "Fishing Loot (" + config.fishingLoot().size() + ")", () ->
            openRules(serverView
                ? new FishingLootScreen(this, ServerConfigCache::config, LootRuleScreen.Mode.REMOTE)
                : new FishingLootScreen(this)));
        navWidget.addEntry(category, "Equipment (" + config.equipmentOverrides().size() + ")", () ->
            openRules(serverView
                ? new EquipmentScreen(this, ServerConfigCache::config, LootRuleScreen.Mode.REMOTE)
                : new EquipmentScreen(this)));

        if (serverView) {
            navWidget.addCategory("Status");
            navWidget.addEntry("Status", canEdit ? "You can edit (operator)" : "Read-only (not operator)",
                () -> {});
        }

        navWidget.addCategory("Tools");
        navWidget.addEntry("Tools", "Browse Loot Tables", () ->
            this.minecraft.gui.setScreen(new BrowseScreen(this)));
        navWidget.addEntry("Tools", "Browse Tags", () ->
            this.minecraft.gui.setScreen(new TagsBrowserScreen(this)));
        navWidget.addEntry("Tools", "Default Values", () ->
            this.minecraft.gui.setScreen(new DefaultValuesScreen(this)));
        navWidget.addEntry("Tools", "Codes", () ->
            this.minecraft.gui.setScreen(new ExportImportScreen(this)));
        navWidget.addEntry("Tools", "Server Config", () ->
            this.minecraft.gui.setScreen(new ServerConfigScreen(this)));

        navWidget.addCategory("Configuration");
        navWidget.addEntry("Configuration", "Configs", () ->
            this.minecraft.gui.setScreen(new ConfigsScreen(this)));
        navWidget.addEntry("Configuration", "Imports", () ->
            this.minecraft.gui.setScreen(new ImportsScreen(this)));
        navWidget.addEntry("Configuration", "Settings", () ->
            this.minecraft.gui.setScreen(new SettingsScreen(this)));

        navWidget.addCategory("Chaos");
        navWidget.addEntry("Chaos", "Generate a Lootstorm", () ->
            this.minecraft.gui.setScreen(new ChaosScreen(this)));
    }

    private void openRules(SplitPaneScreen screen) {
        if (serverView) {
            if (screen instanceof LootRuleScreen<?> lootScreen) {
                lootScreen.setReadOnly(!canEdit);
                lootScreen.setRemoteSendHandler(canEdit ? ServerConfigCache::sendToServer : null);
            } else if (screen instanceof EquipmentScreen equipmentScreen) {
                equipmentScreen.setReadOnly(!canEdit);
                equipmentScreen.setRemoteSendHandler(canEdit ? ServerConfigCache::sendToServer : null);
            }
        }
        this.minecraft.gui.setScreen(screen);
    }

    @Override
    protected void initContent() {}

    @Override
    protected void renderContent(GuiGraphicsExtractor guiGraphics, int mouseX, int mouseY, float delta) {
        guiGraphics.text(font, "Custom Drops", rightPanelX + 8, contentY + 8, 0xFFE0E0E0, false);
        if (serverView) {
            guiGraphics.text(font, "Showing the rules this server is using.", rightPanelX + 8, contentY + 28, 0xFF888888, false);
            guiGraphics.text(font,
                canEdit ? "You are an operator - edits can be sent to the server."
                    : "Read-only view - you are not an operator here.",
                rightPanelX + 8, contentY + 42, canEdit ? 0xFF888888 : 0xFFB08040, false);
        } else {
            guiGraphics.text(font, "Each category configures one kind of drop.", rightPanelX + 8, contentY + 28, 0xFF888888, false);
            guiGraphics.text(font, "Browse vanilla loot tables, see the saves,", rightPanelX + 8, contentY + 42, 0xFF888888, false);
            guiGraphics.text(font, "and move configs between worlds with codes.", rightPanelX + 8, contentY + 52, 0xFF888888, false);
        }
    }
}