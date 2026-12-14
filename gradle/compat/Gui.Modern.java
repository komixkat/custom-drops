package com.komixkat.customdrops.compat;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.gui.components.AbstractWidget;
import net.minecraft.client.gui.components.EditBox;
import net.minecraft.client.gui.components.Renderable;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.core.Holder;
import net.minecraft.sounds.SoundEvent;

/** Generated GUI compatibility helpers for Minecraft 26.4 and newer. */
public final class CompatGui {

    private CompatGui() {}

    public static void render(Renderable renderable, GuiGraphicsExtractor graphics,
                              int mouseX, int mouseY, float delta) {
        renderable.extractRenderState(graphics);
    }

    public static void superWidgetRenderState(EditBox box, GuiGraphicsExtractor graphics) {
        box.extractWidgetRenderState(graphics);
    }

    public static boolean isVisible(AbstractWidget widget) {
        return widget.isVisible();
    }

    public static void setVisible(AbstractWidget widget, boolean visible) {
        widget.setVisible(visible);
    }

    public static void playUiClick(Holder<SoundEvent> sound, float pitch) {
        Minecraft.getInstance().getSoundManager()
            .play(SimpleSoundInstance.forUI(sound, pitch, 1.0F));
    }
}
