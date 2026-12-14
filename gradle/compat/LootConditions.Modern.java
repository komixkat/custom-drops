package com.komixkat.customdrops.compat;

import net.minecraft.util.context.ContextKey;
import net.minecraft.world.level.storage.loot.LootContextUser;
import net.minecraft.world.level.storage.loot.ValidationContext;
import net.minecraft.world.level.storage.loot.predicates.LootItemCondition;

import java.util.Set;

/**
 * Generated compatibility base for Minecraft 26.4 and newer.
 * Loot conditions must report required keys and a constant value there.
 */
public abstract class CompatLootCondition implements LootItemCondition, LootContextUser {

    protected abstract Set<ContextKey<?>> requiredParams();

    @Override
    public Set<ContextKey<?>> getRequiredParams() {
        return requiredParams();
    }

    @Override
    public Boolean constantValue(LootItemCondition.ConstantConditionEvaluationContext context) {
        return null;
    }

    @Override
    public void validate(ValidationContext context) {
        // Custom conditions have no serialized config to validate.
    }
}
