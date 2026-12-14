public interface LootItemCondition extends Validatable, Predicate<LootContext> {
	default @Nullable Boolean validateConstantConditions(final ValidationContext context) {
	default boolean canPass(final ValidationContext context) {
		public AlwaysFalseWarning(final ContextKeySet contextKeySet) {
		public String description() {
		public AlwaysTrueWarning(final ContextKeySet contextKeySet) {
		public String description() {
		default LootItemCondition.Builder invert() {
		default AnyOfCondition.Builder or(final LootItemCondition.Builder other) {
		default AllOfCondition.Builder and(final LootItemCondition.Builder other) {
		public static LootItemCondition.ConstantConditionEvaluationContext create(final ValidationContext validationContext) {
		public boolean push(final LootItemCondition condition) {
		public void pop(final LootItemCondition condition) {
		default @Nullable Boolean constantValue(final LootItemCondition.ConstantConditionEvaluationContext context) {
