class_name AstralInfusion extends BattleCommand

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(400,actor.position,TargetMode.ALLY)
	
func execute_action(context: BattleContext):
	var target := targeting_strategy.convert_target_into_player()
	target.set_current_HP(CombatEngine.calculate_healing_health(30.0,actor,target))
	print("Current HP of %s: %d" % [target.player_name,target.avatar.Current_HP])
