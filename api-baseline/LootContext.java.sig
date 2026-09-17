public class LootContext {
	public boolean hasParameter(final ContextKey<?> key) {
	public <T> @Nullable T getOptional(final ContextKey<T> key) {
	public void addDynamicDrops(final Identifier location, final Consumer<ItemStack> output) {
	public boolean hasVisitedElement(final LootContext.VisitedEntry<?> element) {
	public boolean pushVisitedElement(final LootContext.VisitedEntry<?> element) {
	public void popVisitedElement(final LootContext.VisitedEntry<?> element) {
	public HolderGetter.Provider getResolver() {
	public RandomSource getRandom() {
	public float getLuck() {
	public ServerLevel getLevel() {
	public static LootContext.VisitedEntry<LootTable> createVisitedEntry(final LootTable table) {
	public static LootContext.VisitedEntry<LootItemCondition> createVisitedEntry(final LootItemCondition predicate) {
	public static LootContext.VisitedEntry<LootItemFunction> createVisitedEntry(final LootItemFunction modifier) {
	public static LootContext.VisitedEntry<SlotSource> createVisitedEntry(final SlotSource slotSource) {
	public enum BlockEntityTarget implements StringRepresentable, LootContextArg.SimpleGetter<BlockEntity> {
		public ContextKey<? extends BlockEntity> contextParam() {
		public String getSerializedName() {
	public static class Builder {
		public Builder(final LootParams params) {
		public LootContext.Builder withOptionalRandomSeed(final long seed) {
		public LootContext.Builder withOptionalRandomSource(final RandomSource randomSource) {
		public ServerLevel getLevel() {
		public LootContext create(final Optional<Identifier> randomSequenceKey) {
	public enum EntityTarget implements StringRepresentable, LootContextArg.SimpleGetter<Entity> {
		public static final StringRepresentable.EnumCodec<LootContext.EntityTarget> CODEC = StringRepresentable.fromEnum(LootContext.EntityTarget::values);
		public ContextKey<? extends Entity> contextParam() {
		public static LootContext.EntityTarget getByName(final String name) {
		public String getSerializedName() {
	public enum ItemStackTarget implements StringRepresentable, LootContextArg.SimpleGetter<ItemInstance> {
		public ContextKey<? extends ItemInstance> contextParam() {
		public String getSerializedName() {
	public record VisitedEntry<T extends Validatable>(LootDataType<T> type, T value) {
