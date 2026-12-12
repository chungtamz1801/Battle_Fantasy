class_name AstralInfusion extends BattleCommand

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(100,actor.position,TargetMode.ALLY)
	
func execute_action(context: BattleContext):
	pass
