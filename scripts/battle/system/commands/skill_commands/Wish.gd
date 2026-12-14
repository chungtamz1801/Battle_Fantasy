class_name Wish extends BattleCommand

func create_target_strategy():
	targeting_strategy = NoneTargetginStrategy.new()
	
func execute_action(context: BattleContext):
	for target in actor.team.get_all_player():
		target.set_current_HP(CombatEngine.calculate_healing_health(25,actor,target))
		print("Current HP of %s: %d" % [target.player_name,target.avatar.Current_HP])
