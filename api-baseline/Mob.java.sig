public abstract class Mob extends LivingEntity implements Targeting, EquipmentUser, Leashable {
	protected static final int PICKUP_REACH = 1;
	public static final float MAX_WEARING_ARMOR_CHANCE = 0.15F;
	public static final float WEARING_ARMOR_UPGRADE_MATERIAL_CHANCE = 0.1087F;
	public static final float WEARING_ARMOR_UPGRADE_MATERIAL_ATTEMPTS = 3.0F;
	public static final float MAX_PICKUP_LOOT_CHANCE = 0.55F;
	public static final float MAX_ENCHANTED_ARMOR_CHANCE = 0.5F;
	public static final float MAX_ENCHANTED_WEAPON_CHANCE = 0.25F;
	public static final int UPDATE_GOAL_SELECTOR_EVERY_N_TICKS = 2;
	protected static final Identifier RANDOM_SPAWN_BONUS_ID = Identifier.withDefaultNamespace("random_spawn_bonus");
	public static final String TAG_DROP_CHANCES = "drop_chances";
	public static final String TAG_LEFT_HANDED = "LeftHanded";
	public static final String TAG_CAN_PICK_UP_LOOT = "CanPickUpLoot";
	public static final String TAG_NO_AI = "NoAI";
	public static final String TAG_PERSISTENCE_REQUIRED = "PersistenceRequired";
	public int ambientSoundTime;
	protected int xpReward;
	protected boolean overrideLookControl;
	protected LookControl lookControl;
	protected MoveControl moveControl;
	protected JumpControl jumpControl;
	protected PathNavigation navigation;
	protected final GoalSelector goalSelector;
	protected final GoalSelector targetSelector;
	protected Mob(final EntityType<? extends Mob> type, final Level level) {
	protected void registerGoals() {
	public static AttributeSupplier.Builder createMobAttributes() {
	protected PathNavigation createNavigation(final Level level) {
	protected boolean shouldPassengersInheritMalus() {
	public float getPathfindingMalus(final PathType pathType) {
	public void setPathfindingMalus(final PathType pathType, final float cost) {
	public void onPathfindingStart() {
	public void onPathfindingDone() {
	protected BodyRotationControl createBodyControl() {
	public LookControl getLookControl() {
	public MoveControl getMoveControl() {
	public JumpControl getJumpControl() {
	public PathNavigation getNavigation() {
	public void disableLookControlThisTick() {
	public boolean isLookControlActive() {
	public void forceSetRotation(final float yRot, final boolean relativeY, final float xRot, final boolean relativeX) {
	public @Nullable LivingEntity getControllingPassenger() {
	public Sensing getSensing() {
	public @Nullable LivingEntity getTarget() {
	public @Nullable LivingEntity getTargetUnchecked() {
	protected @Nullable LivingEntity asValidTarget(final @Nullable LivingEntity target) {
	protected final @Nullable LivingEntity getTargetFromBrain() {
	public void setTarget(final @Nullable LivingEntity target) {
	public boolean canAttack(final LivingEntity target) {
	public boolean canUseNonMeleeWeapon(final ItemStack item) {
	public void ate() {
	protected void defineSynchedData(final SynchedEntityData.Builder entityData) {
	public int getAmbientSoundInterval() {
	public void playAmbientSound() {
	public void baseTick() {
	protected void playHurtSound(final DamageSource source) {
	protected int getBaseExperienceReward(final ServerLevel level) {
	public void spawnAnim() {
	public void handleEntityEvent(final @EntityEvent.Value byte id) {
	public void tick() {
	protected void updateControlFlags() {
	protected void tickHeadTurn(final float yBodyRotT) {
	protected @Nullable SoundEvent getAmbientSound() {
	protected void addAdditionalSaveData(final ValueOutput output) {
	protected void readAdditionalSaveData(final ValueInput input) {
	protected void dropFromLootTable(final ServerLevel level, final DamageSource source, final boolean playerKilled) {
	public final Optional<ResourceKey<LootTable>> getLootTable() {
	public long getLootTableSeed() {
	public void setZza(final float zza) {
	public void setYya(final float yya) {
	public void setXxa(final float xxa) {
	public void setSpeed(final float speed) {
	public void stopInPlace() {
	public void aiStep() {
	protected EquipmentSlot sunProtectionSlot() {
	protected Vec3i getPickupReach() {
	protected void pickUpItem(final ServerLevel level, final ItemEntity entity) {
	public ItemStack equipItemIfPossible(final ServerLevel level, final ItemStack itemStack) {
	protected void setItemSlotAndDropWhenKilled(final EquipmentSlot slot, final ItemStack itemStack) {
	protected boolean canShearEquipment(final Player player) {
	protected boolean attemptToShearEquipment(final Player player, final InteractionHand hand, final ItemStack heldItem) {
	protected void shearItem(final Player player, final InteractionHand hand, final ItemStack heldItem, final EquipmentSlot slot, final ItemStack itemStackToShear) {
	public void setGuaranteedDrop(final EquipmentSlot slot) {
	protected boolean canReplaceCurrentItem(final ItemStack newItemStack, final ItemStack currentItemStack, final EquipmentSlot slot) {
	public boolean canReplaceEqualItem(final ItemStack newItemStack, final ItemStack currentItemStack) {
	public boolean canHoldItem(final ItemStack itemStack) {
	public boolean wantsToPickUp(final ServerLevel level, final ItemStack itemStack) {
	public @Nullable TagKey<Item> getPreferredWeaponType() {
	public boolean removeWhenFarAway(final double distSqr) {
	public boolean requiresCustomPersistence() {
	public void checkDespawn() {
	protected final void serverAiStep() {
	protected void customServerAiStep(final ServerLevel level) {
	public int getMaxHeadXRot() {
	public int getMaxHeadYRot() {
	public void clampHeadRotationToBody() {
	public int getHeadRotSpeed() {
	public void lookAt(final Entity entity, final float yMax, final float xMax) {
	public static boolean checkMobSpawnRules(
	public boolean checkSpawnRules(final LevelAccessor level, final EntitySpawnReason spawnReason) {
	public boolean checkSpawnObstruction(final LevelReader level) {
	public int getMaxSpawnClusterSize() {
	public boolean isMaxGroupSizeReached(final int groupSize) {
	public int getMaxFallDistance() {
	public ItemStack getBodyArmorItem() {
	public boolean isSaddled() {
	public boolean isWearingBodyArmor() {
	public Container createEquipmentSlotContainer(final EquipmentSlot slot) {
			public ItemStack getTheItem() {
			public void setTheItem(final ItemStack itemStack) {
			public void setChanged() {
			public boolean stillValid(final Player player) {
	protected void dropCustomDeathLoot(final ServerLevel level, final DamageSource source, final boolean killedByPlayer) {
	public DropChances getDropChances() {
	public void dropPreservedEquipment(final ServerLevel level) {
	public Set<EquipmentSlot> dropPreservedEquipment(final ServerLevel level, final Predicate<ItemStack> shouldDrop) {
	public void equip(final EquipmentTable equipment) {
	public void equip(final ResourceKey<LootTable> lootTable, final Map<EquipmentSlot, Float> dropChances) {
	protected void populateDefaultEquipmentSlots(final RandomSource random, final DifficultyInstance difficulty) {
	public static @Nullable Item getEquipmentForSlot(final EquipmentSlot slot, final int type) {
	protected void populateDefaultEquipmentEnchantments(final ServerLevelAccessor level, final RandomSource random, final DifficultyInstance localDifficulty) {
	protected void enchantSpawnedWeapon(final ServerLevelAccessor level, final RandomSource random, final DifficultyInstance difficulty) {
	protected void enchantSpawnedArmor(final ServerLevelAccessor level, final RandomSource random, final EquipmentSlot slot, final DifficultyInstance difficulty) {
	public @Nullable SpawnGroupData finalizeSpawn(
	public void setPersistenceRequired() {
	public void setDropChance(final EquipmentSlot slot, final float percent) {
	public boolean canPickUpLoot() {
	public void setCanPickUpLoot(final boolean canPickUpLoot) {
	protected boolean canDispenserEquipIntoSlot(final EquipmentSlot slot) {
	public boolean isPersistenceRequired() {
	public InteractionResult interact(final Player player, final InteractionHand hand, final Vec3 location) {
	protected void onOffspringSpawnedFromEgg(final Player spawner, final Mob offspring) {
	protected InteractionResult mobInteract(final Player player, final InteractionHand hand) {
	protected void usePlayerItem(final Player player, final InteractionHand hand, final ItemStack itemStack) {
	public boolean isWithinHome() {
	public boolean isWithinHome(final BlockPos pos) {
	public boolean isWithinHome(final Vec3 pos) {
	public void setHomeTo(final BlockPos newCenter, final int radius) {
	public BlockPos getHomePosition() {
	public int getHomeRadius() {
	public void clearHome() {
	public boolean hasHome() {
	public <T extends Mob> @Nullable T convertTo(
	public <T extends Mob> @Nullable T convertTo(
	public Leashable.@Nullable LeashData getLeashData() {
	public void setLeashData(final Leashable.@Nullable LeashData leashData) {
	public void onLeashRemoved() {
	public void leashTooFarBehaviour() {
	public boolean canBeLeashed() {
	public boolean startRiding(final Entity entity, final boolean force, final boolean sendEventAndTriggers) {
	public boolean isEffectiveAi() {
	public void setNoAi(final boolean flag) {
	public void setLeftHanded(final boolean flag) {
	public void setAggressive(final boolean flag) {
	public boolean isNoAi() {
	public boolean isLeftHanded() {
	public boolean isAggressive() {
	public void setBaby(final boolean baby) {
	public HumanoidArm getMainArm() {
	public boolean isWithinMeleeAttackRange(final LivingEntity target) {
	protected AABB getAttackBoundingBox(final double horizontalExpansion) {
	public boolean doHurtTarget(final ServerLevel level, final Entity target) {
	protected void jumpInLiquid(final List<Holder<Fluid>> fluidTypes) {
	public void removeFreeWill() {
	public GoalSelector getGoalSelector() {
	public void removeAllGoals(final Predicate<Goal> predicate) {
	protected void removeAfterChangingDimensions() {
	public @Nullable ItemStack getPickResult() {
	protected void onAttributeUpdated(final Holder<Attribute> attribute) {
	public void registerDebugValues(final ServerLevel level, final DebugValueSource.Registration registration) {
	public float chargeSpeedModifier() {
	public void swingForAttack(final InteractionHand hand) {
	public void swing(final InteractionHand hand, final SwingAnimation animation) {
