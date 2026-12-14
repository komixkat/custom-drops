public record MatchTool(Optional<ItemPredicate> predicate) implements LootItemCondition.ContextUser {
	public static final MapCodec<MatchTool> MAP_CODEC = RecordCodecBuilder.mapCodec(
	public MapCodec<MatchTool> codec() {
	public Set<ContextKey<?>> requiredContextParams() {
	public void validate(final ValidationContext context) {
	public boolean test(final LootContext context) {
	public static LootItemCondition.Builder toolMatches(final ItemPredicate.Builder predicate) {
