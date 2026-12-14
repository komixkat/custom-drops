public class SetItemCountFunction extends LootItemConditionalFunction {
	public static final MapCodec<SetItemCountFunction> MAP_CODEC = RecordCodecBuilder.mapCodec(
	public MapCodec<SetItemCountFunction> codec() {
	public void validateCustom(final ValidationContext context) {
	public ItemStack run(final ItemStack itemStack, final LootContext context) {
	public static LootItemConditionalFunction.Builder<?> setCount(final Holder<ContextIntProvider> count) {
	public static LootItemConditionalFunction.Builder<?> setCount(final Holder<ContextIntProvider> count, final boolean add) {
