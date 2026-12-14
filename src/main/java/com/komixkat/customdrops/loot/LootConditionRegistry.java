package com.komixkat.customdrops.loot;

import com.komixkat.customdrops.compat.Compat;
import com.komixkat.customdrops.compat.CompatLootCondition;
import com.komixkat.customdrops.config.schema.LootConditionEntry;
import com.mojang.serialization.MapCodec;
import net.minecraft.core.Holder;
import net.minecraft.core.component.DataComponents;
import net.minecraft.core.registries.Registries;
import net.minecraft.resources.ResourceKey;
import net.minecraft.util.context.ContextKey;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.item.ItemInstance;
import net.minecraft.world.item.enchantment.Enchantment;
import net.minecraft.world.item.enchantment.EnchantmentHelper;
import net.minecraft.world.item.enchantment.Enchantments;
import net.minecraft.world.item.enchantment.ItemEnchantments;
import net.minecraft.world.level.storage.loot.LootContext;
import net.minecraft.world.level.storage.loot.parameters.LootContextParams;
import net.minecraft.world.level.storage.loot.predicates.LootItemCondition;
import net.minecraft.world.level.storage.loot.predicates.LootItemKilledByPlayerCondition;
import net.minecraft.world.level.storage.loot.predicates.LootItemRandomChanceCondition;
import net.minecraft.world.level.storage.loot.predicates.MatchTool;

import java.util.Optional;
import java.util.Set;

public final class LootConditionRegistry {

    private LootConditionRegistry() {}

    public static Optional<LootItemCondition.Builder> resolve(LootConditionEntry entry) {
        return switch (entry.type()) {
            case KILLED_BY_PLAYER -> Optional.of(LootItemKilledByPlayerCondition.killedByPlayer());
            case RANDOM_CHANCE -> Optional.of(LootItemRandomChanceCondition.randomChance(
                Float.parseFloat(entry.params().getOrDefault("chance", "1.0"))));
            case SILK_TOUCH -> Optional.of(SilkTouchCondition.builder(false));
            case NO_SILK_TOUCH -> Optional.of(SilkTouchCondition.builder(true));
            case FORTUNE_LEVEL_AT_LEAST -> Optional.of(FortuneCondition.builder(
                Integer.parseInt(entry.params().getOrDefault("level", "1"))));
            case ON_FIRE -> Optional.of(OnFireCondition.builder());
            case ENTITY_ON_FIRE -> Optional.of(EntityOnFireCondition.builder());
            case LOOTING_LEVEL_AT_LEAST -> Optional.of(LootingLevelAtLeastCondition.builder(
                Integer.parseInt(entry.params().getOrDefault("level", "1"))));
            default -> Optional.empty();
        };
    }

    private static final class SilkTouchCondition extends CompatLootCondition {
        private final boolean inverted;

        private SilkTouchCondition(boolean inverted) {
            this.inverted = inverted;
        }

        static LootItemCondition.Builder builder(boolean inverted) {
            return () -> new SilkTouchCondition(inverted);
        }

        @Override
        public MapCodec<? extends LootItemCondition> codec() {
            return MatchTool.MAP_CODEC;
        }

        @Override
        protected Set<ContextKey<?>> requiredParams() {
            return Set.of(LootContextParams.TOOL);
        }

        @Override
        public boolean test(LootContext context) {
            ItemInstance tool = Compat.getOptionalParam(context, LootContextParams.TOOL);
            return inverted != (tool != null && hasSilkTouch(context, tool));
        }

        private boolean hasSilkTouch(LootContext context, ItemInstance tool) {
            return enchantmentLevel(context, tool, Enchantments.SILK_TOUCH) >= 1;
        }

        private int enchantmentLevel(LootContext context, ItemInstance tool,
                                     ResourceKey<Enchantment> key) {
            if (tool == null) return 0;
            ItemEnchantments enchantments = tool.getOrDefault(DataComponents.ENCHANTMENTS, ItemEnchantments.EMPTY);
            Optional<Holder.Reference<Enchantment>> holder = context.getLevel()
                .registryAccess()
                .lookupOrThrow(Registries.ENCHANTMENT)
                .get(key);
            if (holder.isEmpty()) return 0;
            Holder.Reference<Enchantment> ref = holder.get();
            return enchantments.getLevel(ref);
        }
    }

    private static final class FortuneCondition extends CompatLootCondition {
        private final int level;

        private FortuneCondition(int level) {
            this.level = level;
        }

        static LootItemCondition.Builder builder(int level) {
            return () -> new FortuneCondition(level);
        }

        @Override
        public MapCodec<? extends LootItemCondition> codec() {
            return MatchTool.MAP_CODEC;
        }

        @Override
        protected Set<ContextKey<?>> requiredParams() {
            return Set.of(LootContextParams.TOOL);
        }

        @Override
        public boolean test(LootContext context) {
            ItemInstance tool = Compat.getOptionalParam(context, LootContextParams.TOOL);
            if (tool == null) return false;
            ItemEnchantments enchantments = tool.getOrDefault(DataComponents.ENCHANTMENTS, ItemEnchantments.EMPTY);
            Optional<Holder.Reference<Enchantment>> fortune = context.getLevel()
                .registryAccess()
                .lookupOrThrow(Registries.ENCHANTMENT)
                .get(Enchantments.FORTUNE);
            return fortune.map(holder -> enchantments.getLevel(holder) >= level).orElse(false);
        }
    }

    /**
     * Passes when the looted target (the {@code this_entity} of the loot context)
     * is on fire. For mob drops the target is the mob itself; for block drops the
     * target is the entity that broke the block.
     */
    private static final class OnFireCondition extends CompatLootCondition {

        static LootItemCondition.Builder builder() {
            return OnFireCondition::new;
        }

        @Override
        public MapCodec<? extends LootItemCondition> codec() {
            return MatchTool.MAP_CODEC;
        }

        @Override
        protected Set<ContextKey<?>> requiredParams() {
            return Set.of(LootContextParams.THIS_ENTITY);
        }

        @Override
        public boolean test(LootContext context) {
            Entity entity = Compat.getOptionalParam(context, LootContextParams.THIS_ENTITY);
            return entity != null && entity.isOnFire();
        }
    }

    /**
     * Passes when the attacking entity (the {@code attacking_entity} of the loot
     * context, i.e. the killer for mob drops) is on fire.
     */
    private static final class EntityOnFireCondition extends CompatLootCondition {

        static LootItemCondition.Builder builder() {
            return EntityOnFireCondition::new;
        }

        @Override
        public MapCodec<? extends LootItemCondition> codec() {
            return MatchTool.MAP_CODEC;
        }

        @Override
        protected Set<ContextKey<?>> requiredParams() {
            return Set.of(LootContextParams.ATTACKING_ENTITY);
        }

        @Override
        public boolean test(LootContext context) {
            Entity entity = Compat.getOptionalParam(context, LootContextParams.ATTACKING_ENTITY);
            return entity != null && entity.isOnFire();
        }
    }

    /**
     * Passes when the entity that killed the looted target (the
     * {@code attacking_entity} of the loot context) carries a Looting enchantment
     * of at least the configured level. This mirrors vanilla's own looting logic
     * in {@code EnchantedCountIncreaseFunction}, which reads the killer's
     * enchantments directly: mob drop contexts do not carry a {@code tool} param.
     */
    private static final class LootingLevelAtLeastCondition extends CompatLootCondition {
        private final int level;

        private LootingLevelAtLeastCondition(int level) {
            this.level = level;
        }

        static LootItemCondition.Builder builder(int level) {
            return () -> new LootingLevelAtLeastCondition(level);
        }

        @Override
        public MapCodec<? extends LootItemCondition> codec() {
            return MatchTool.MAP_CODEC;
        }

        @Override
        protected Set<ContextKey<?>> requiredParams() {
            return Set.of(LootContextParams.ATTACKING_ENTITY);
        }

        @Override
        public boolean test(LootContext context) {
            Entity killer = Compat.getOptionalParam(context, LootContextParams.ATTACKING_ENTITY);
            if (!(killer instanceof LivingEntity living)) return false;
            Optional<Holder.Reference<Enchantment>> looting = context.getLevel()
                .registryAccess()
                .lookupOrThrow(Registries.ENCHANTMENT)
                .get(Enchantments.LOOTING);
            return looting.map(holder -> EnchantmentHelper.getEnchantmentLevel(holder, living) >= level).orElse(false);
        }
    }
}
