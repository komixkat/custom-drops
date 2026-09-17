public class LootPool implements Validatable {
	public static final Codec<LootPool> CODEC = RecordCodecBuilder.create(
	public final List<LootPoolEntryContainer> entries;
	public void addRandomItems(final Consumer<ItemStack> result, final LootContext context) {
	public void validate(final ValidationContext output) {
	public static LootPool.Builder lootPool() {
	public static class Builder implements FunctionUserBuilder<LootPool.Builder>, ConditionUserBuilder<LootPool.Builder>, FabricLootPoolBuilder {
		public LootPool.Builder setRolls(final Holder<ContextIntProvider> rolls) {
		public LootPool.Builder unwrap() {
		public LootPool.Builder setBonusRolls(final Holder<ContextFloatProvider> bonusRolls) {
		public LootPool.Builder add(final LootPoolEntryContainer.Builder<?> entry) {
		public LootPool.Builder addAll(final List<? extends UniformContainerBase.Builder<?>> entries) {
		public LootPool.Builder when(final Holder<LootItemCondition> condition) {
		public LootPool.Builder apply(final Holder<LootItemFunction> function) {
		public LootPool build() {
