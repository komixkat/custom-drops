package com.komixkat.customdrops.compat;

import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.gui.components.AbstractWidget;
import net.minecraft.client.gui.components.EditBox;
import net.minecraft.client.gui.components.Renderable;
import net.minecraft.client.resources.sounds.SimpleSoundInstance;
import net.minecraft.core.Holder;
import net.minecraft.sounds.SoundEvent;

/** Generated GUI compatibility helpers for Minecraft 26.2 and 26.3. */
public final class CompatGui {

    private CompatGui() {}

    public static void render(Renderable renderable, GuiGraphicsExtractor graphics,
                              int mouseX, int mouseY, float delta) {
        renderable.extractRenderState(graphics, mouseX, mouseY, delta);
    }

    public static void superWidgetRenderState(EditBox box, GuiGraphicsExtractor graphics) {
        box.extractWidgetRenderState(graphics, 0, 0, 0);
    }

    public static boolean isVisible(AbstractWidget widget) {
        return widget.visible;
    }

    public static void setVisible(AbstractWidget widget, boolean visible) {
        widget.visible = visible;
    }

    public static void playUiClick(Holder<SoundEvent> sound, float pitch) {
        Minecraft.getInstance().getSoundManager()
            .play(SimpleSoundInstance.forUI(sound, pitch));
    }
}
