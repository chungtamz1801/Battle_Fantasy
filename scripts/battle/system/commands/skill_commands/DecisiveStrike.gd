class_name DecisiveStrike extends BattleCommand

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(70,actor.position,TargetMode.ENEMY)
	
func execute_action(context: BattleContext):
	pass
