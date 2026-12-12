class_name RangeAttack extends BattleCommand

var width: float = 10
var length: float = 140

func create_target_strategy():
	targeting_strategy = DirectionTargetingStrategy.new(width,length, actor.global_position)

func execute_action(context:BattleContext):
	pass
