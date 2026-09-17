public class LootTable implements Validatable {
	public static final Codec<ResourceKey<LootTable>> KEY_CODEC = ResourceKey.codec(Registries.LOOT_TABLE);
	public static final ContextKeySet DEFAULT_PARAM_SET = LootContextParamSets.ALL_PARAMS;
	public static final long RANDOMIZE_SEED = 0L;
	public static final Codec<LootTable> DIRECT_CODEC = Codec.lazyInitialized(
	public static final Codec<Holder<LootTable>> CODEC = RegistryCodecs.holder(Registries.LOOT_TABLE, DIRECT_CODEC);
	public static final Codec<HolderSet<LootTable>> LIST_CODEC = RegistryCodecs.holderSet(Registries.LOOT_TABLE, DIRECT_CODEC);
	public static final LootTable EMPTY = new LootTable(LootContextParamSets.EMPTY, Optional.empty(), List.of(), Optional.empty());
	public static Consumer<ItemStack> createStackSplitter(final ServerLevel level, final Consumer<ItemStack> output) {
	public void getRandomItemsRaw(final LootParams params, final Consumer<ItemStack> output) {
	public void getRandomItemsRaw(final LootContext context, final Consumer<ItemStack> output) {
	public void getRandomItems(final LootParams params, final long optionalLootTableSeed, final Consumer<ItemStack> output) {
	public void getRandomItems(final LootParams params, final Consumer<ItemStack> output) {
	public void getRandomItems(final LootContext context, final Consumer<ItemStack> output) {
	public ObjectArrayList<ItemStack> getRandomItems(final LootParams params, final RandomSource randomSource) {
	public ObjectArrayList<ItemStack> getRandomItems(final LootParams params, final long optionalLootTableSeed) {
	public ObjectArrayList<ItemStack> getRandomItems(final LootParams params) {
	public ContextKeySet getParamSet() {
	public void validate(final ValidationContext context) {
	public void fill(final Container container, final LootParams params, final long optionalRandomSeed) {
	public static LootTable.Builder lootTable() {
	public static class Builder implements FunctionUserBuilder<LootTable.Builder>, FabricLootTableBuilder {
		public LootTable.Builder withPool(final LootPool.Builder pool) {
		public LootTable.Builder setParamSet(final ContextKeySet paramSet) {
		public LootTable.Builder setRandomSequence(final Identifier key) {
		public LootTable.Builder apply(final Holder<LootItemFunction> function) {
		public LootTable.Builder unwrap() {
		public LootTable build() {
