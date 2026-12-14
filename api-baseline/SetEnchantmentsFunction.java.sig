public class SetEnchantmentsFunction extends LootItemConditionalFunction {
	public static final MapCodec<SetEnchantmentsFunction> MAP_CODEC = RecordCodecBuilder.mapCodec(
	public MapCodec<SetEnchantmentsFunction> codec() {
	public void validateCustom(final ValidationContext context) {
	public ItemStack run(ItemStack itemStack, final LootContext context) {
	public static class Builder extends LootItemConditionalFunction.Builder<SetEnchantmentsFunction.Builder> {
		public Builder() {
		public Builder(final boolean add) {
		protected SetEnchantmentsFunction.Builder getThis() {
		public SetEnchantmentsFunction.Builder withEnchantment(final Holder<Enchantment> enchantment, final Holder<ContextIntProvider> levelProvider) {
		public LootItemFunction build() {
