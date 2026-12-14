extends BattleCommand

class_name Move

func create_target_strategy():
	targeting_strategy = SingleCircleTargetingStrategy.new(actor.avatar.Move_Budget,actor.global_position, TargetMode.POSITION)

func execute_action(context:BattleContext):
	var target := targeting_strategy.convert_target_into_position()
	actor.avatar.Move_Budget -= CombatEngine.calculate_move_budget_cost(actor,target) 
	print(actor.avatar.Move_Budget)
	if actor.avatar.Move_Budget < 0:
		actor.avatar.Move_Budget = 0
	actor.global_position = target
