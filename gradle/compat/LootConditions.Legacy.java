package com.komixkat.customdrops.compat;

import net.minecraft.util.context.ContextKey;
import net.minecraft.world.level.storage.loot.predicates.LootItemCondition;

import java.util.Set;

/**
 * Generated compatibility base for Minecraft 26.2 and 26.3.
 * Loot conditions only need to report their referenced context keys there.
 */
public abstract class CompatLootCondition implements LootItemCondition {

    protected abstract Set<ContextKey<?>> requiredParams();

    @Override
    public Set<ContextKey<?>> getReferencedContextParams() {
        return requiredParams();
    }
}
