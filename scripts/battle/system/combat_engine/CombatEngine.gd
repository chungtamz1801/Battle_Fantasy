class_name CombatEngine

static var damage_calculator: DamageCalculator = DamageCalculator.new()
#static var resource_cost_csalculator: ResourceCostCalculator = ResourceCostCalculator.new()

static func calculate_move_budget_cost(actor:Player, desired_position: Vector2) -> int:
	return ceili(actor.position.distance_to(desired_position))
	
static func set_up_round_start(context: BattleContext):
	for player in context.get_all_player():
		player.avatar.Move_Budget = calculate_move_budget(player)
		
static func calculate_move_budget(player: Player):
	return player.avatar.SPD * 10
	
static func calculate_health_after_taking_pdamage(value: float, actor: Player, target: Player):
	var result = target.avatar.Current_HP - damage_calculator.calculate_physical_damage(value,actor,target)
	if result < 0:
		result = 0
	return result
	
static func calculate_health_after_taking_mdamage(value: float, actor: Player, target: Player):
	var result = target.avatar.Current_HP - damage_calculator.calculate_magic_damage(value,actor,target)
	if result < 0:
		result = 0
	return result
	
static func calculate_healing_health(value: float, actor: Player, target: Player):
	var result = target.avatar.Current_HP + actor.avatar.MAG * value
	if result > target.avatar.HP:
		result = target.avatar.HP
	return result
	
