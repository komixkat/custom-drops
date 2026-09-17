public record Enchantment(Component description, Enchantment.EnchantmentDefinition definition, HolderSet<Enchantment> exclusiveSet, DataComponentMap effects) {
	public static final int MAX_LEVEL = 255;
	public static final Codec<Enchantment> DIRECT_CODEC = RecordCodecBuilder.create(
	public static final Codec<Holder<Enchantment>> CODEC = RegistryCodecs.holder(Registries.ENCHANTMENT);
	public static final StreamCodec<RegistryFriendlyByteBuf, Holder<Enchantment>> STREAM_CODEC = ByteBufCodecs.holderRegistry(Registries.ENCHANTMENT);
	public static Enchantment.Cost constantCost(final int base) {
	public static Enchantment.Cost dynamicCost(final int base, final int perLevel) {
	public static Enchantment.EnchantmentDefinition definition(
	public static Enchantment.EnchantmentDefinition definition(
	public Map<EquipmentSlot, ItemStack> getSlotItems(final LivingEntity entity) {
	public HolderSet<Item> getSupportedItems() {
	public boolean matchingSlot(final EquipmentSlot slot) {
	public boolean isPrimaryItem(final ItemStack item) {
	public boolean isSupportedItem(final ItemStack item) {
	public int getWeight() {
	public int getAnvilCost() {
	public int getMinLevel() {
	public int getMaxLevel() {
	public int getMinCost(final int level) {
	public int getMaxCost(final int level) {
	public String toString() {
	public static boolean areCompatible(final Holder<Enchantment> enchantment, final Holder<Enchantment> other) {
	public static Component getFullname(final Holder<Enchantment> enchantment, final int level) {
	public boolean canEnchant(final ItemStack itemStack) {
	public <T> List<T> getEffects(final DataComponentType<List<T>> type) {
	public boolean isImmuneToDamage(final ServerLevel serverLevel, final int enchantmentLevel, final Entity victim, final DamageSource source) {
	public void modifyDamageProtection(
	public void modifyDurabilityChange(final ServerLevel serverLevel, final int enchantmentLevel, final ItemStack itemStack, final MutableFloat change) {
	public void modifyAmmoCount(final ServerLevel serverLevel, final int enchantmentLevel, final ItemStack itemStack, final MutableFloat change) {
	public void modifyPiercingCount(final ServerLevel serverLevel, final int enchantmentLevel, final ItemStack itemStack, final MutableFloat count) {
	public void modifyBlockExperience(final ServerLevel serverLevel, final int enchantmentLevel, final ItemStack itemStack, final MutableFloat count) {
	public void modifyMobExperience(
	public void modifyDurabilityToRepairFromXp(final ServerLevel serverLevel, final int enchantmentLevel, final ItemStack itemStack, final MutableFloat change) {
	public void modifyTridentReturnToOwnerAcceleration(
	public void modifyTridentSpinAttackStrength(final RandomSource random, final int enchantmentLevel, final MutableFloat strength) {
	public void modifyFishingTimeReduction(
	public void modifyFishingLuckBonus(
	public void modifyDamage(
	public void modifyFallBasedDamage(
	public void modifyKnockback(
	public void modifyArmorEffectivness(
	public void doPostAttack(
	public static void doPostAttack(
	public void doPostPiercingAttack(final ServerLevel serverLevel, final int enchantmentLevel, final EnchantedItemInUse item, final Entity user) {
	public void modifyProjectileCount(
	public void modifyProjectileSpread(
	public void modifyCrossbowChargeTime(final RandomSource random, final int enchantmentLevel, final MutableFloat time) {
	public void modifyUnfilteredValue(
	public void tick(final ServerLevel serverLevel, final int enchantmentLevel, final EnchantedItemInUse item, final Entity entity) {
	public void onProjectileSpawned(final ServerLevel serverLevel, final int enchantmentLevel, final EnchantedItemInUse weapon, final Entity projectile) {
	public void onHitBlock(
	public final void modifyItemFilteredCount(
	public final void modifyEntityFilteredValue(
	public final void modifyDamageFilteredValue(
	public static LootContext damageContext(final ServerLevel serverLevel, final int enchantmentLevel, final Entity victim, final DamageSource source) {
	public static LootContext itemContext(final ServerLevel serverLevel, final int enchantmentLevel, final ItemInstance itemStack) {
	public static LootContext locationContext(final ServerLevel serverLevel, final int enchantmentLevel, final Entity entity, final boolean active) {
	public static LootContext entityContext(final ServerLevel serverLevel, final int enchantmentLevel, final Entity entity, final Vec3 position) {
	public static LootContext blockHitContext(
	public static <T> void applyEffects(final List<ConditionalEffect<T>> effects, final LootContext filterData, final Enchantment.GenericAction<T> action) {
	public static <T> void applyEffects(
	public void runLocationChangedEffects(final ServerLevel serverLevel, final int enchantmentLevel, final EnchantedItemInUse item, final LivingEntity entity) {
	public void stopLocationBasedEffects(final int enchantmentLevel, final EnchantedItemInUse item, final LivingEntity entity) {
	public static Enchantment.Builder enchantment(final Enchantment.EnchantmentDefinition definition) {
	public static class Builder {
		public Builder(final Enchantment.EnchantmentDefinition definition) {
		public Enchantment.Builder exclusiveWith(final HolderSet<Enchantment> set) {
		public <E> Enchantment.Builder withEffect(final DataComponentType<List<ConditionalEffect<E>>> type, final E effect, final LootItemCondition.Builder condition) {
		public <E> Enchantment.Builder withEffect(final DataComponentType<List<ConditionalEffect<E>>> type, final E effect) {
		public <E> Enchantment.Builder withEffect(
		public <E> Enchantment.Builder withEffect(
		public Enchantment.Builder withEffect(final DataComponentType<List<EnchantmentAttributeEffect>> type, final EnchantmentAttributeEffect effect) {
		public <E> Enchantment.Builder withSpecialEffect(final DataComponentType<E> type, final E effect) {
		public Enchantment.Builder withEffect(final DataComponentType<Unit> type) {
		public Enchantment build(final Identifier descriptionKey) {
	public record Cost(int base, int perLevelAboveFirst) {
		public static final Codec<Enchantment.Cost> CODEC = RecordCodecBuilder.create(
		public int calculate(final int level) {
	public record EnchantmentDefinition(
		public static final MapCodec<Enchantment.EnchantmentDefinition> CODEC = RecordCodecBuilder.mapCodec(
	public interface FloatAction<T> {
		default Enchantment.GenericAction<T> asGeneric(final MutableFloat v) {
	public interface GenericAction<T> {
