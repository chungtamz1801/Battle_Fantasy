class_name AISystem extends RefCounted

var context: BattleContext
var combat_resolver: CombatResolver

var player: Player
var enemies: Array[Player]
#var enemy_in_range: Array[Player]
var target: Variant
var enemy_squared_distances: Array[EnemySquaredDistance]

var data_attack: Dictionary[String, int]

func _init(r_context: BattleContext,r_combat_resolver: CombatResolver, turn_fsm: TurnStateMachine, action_fsm: ActionStateMachine):
	context = r_context
	combat_resolver = r_combat_resolver
	enemy_squared_distances = []
	enemies = []
	turn_fsm.set_ai_system(self)
	action_fsm.set_ai_system(self)
	set_up_data()

func set_up_data():
	data_attack.set(&"melee_attack", 70)
	data_attack.set(&"decisive_strike", 70)

func set_AI(r_player: Player):
	player = r_player
	set_enemy()
	calculate_enemy_squared_distances()

func select_action():
	if get_enemy_in_range().size() == 0:
		move(get_closest_enemy().global_position)
	else:
		attack(get_closest_enemy())
	
#func set_enemy_in_range() -> Player:
	#var result: Player = null
	#var min = 9223372036854775807
	#for enemy in enemies:
		#var temp_distance = player.global_position.distance_squared_to(enemy.global_position)
		#if is_in_range_attack(temp_distance):
			#enemy_in_range.append(enemy)
		#if enemy_in_range.size() == 0:
			#if temp_distance < min:
				#min = temp_distance
				#result = enemy
	#return result
	
func get_enemy_in_range() -> Array[Player]:
	var result: Array[Player] = []
	for enemy_squared_distance in enemy_squared_distances:
		if is_in_range_attack(enemy_squared_distance.squared_distance):
			result.append(enemy_squared_distance.enemy)
	return result
	
func get_closest_enemy() -> Player:
	var index = 0
	for i in range(1, enemy_squared_distances.size()):
		if enemy_squared_distances[i].squared_distance < enemy_squared_distances[index].squared_distance:
			index = i
	return enemy_squared_distances[index].enemy
	
func set_enemy():
	enemies.clear()
	for p in context.get_all_player():
		if p.team.team_type == Team.TeamType.MAIN && not p.is_fainted:
			enemies.append(p)
			
func is_in_range_attack(distance: float) -> bool:
	for key in data_attack:
		if distance <= pow(data_attack[key],2):
			return true
	return false
	
func attack(enemy: Player):
	if player.avatar.Current_AP == 0:
		end_turn()
		return
	target = enemy
	combat_resolver.create_command(player.avatar.get_action_by_id(&"melee_attack"))
	
func move(desired_position: Vector2):
	if player.avatar.Move_Budget <= 0:
		end_turn()
		return
	var direction := (desired_position-player.global_position).normalized()
	target = player.global_position + direction * player.avatar.Move_Budget
	combat_resolver.create_command(player.avatar.get_action_by_id(&"move"))
	calculate_enemy_squared_distances()

func get_target():
	return target
	
func end_turn():
	context.turn_controller.end_turn()
	
func calculate_enemy_squared_distances():
	enemy_squared_distances.clear()
	for enemy in enemies:
		var squared_distance = EnemySquaredDistance.new()
		squared_distance.enemy = enemy
		squared_distance.squared_distance = player.global_position.distance_squared_to(enemy.global_position)
		enemy_squared_distances.append(squared_distance)

class EnemySquaredDistance:
	var enemy: Player
	var squared_distance: float
