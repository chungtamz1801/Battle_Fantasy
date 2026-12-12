class_name MagicAttack extends BattleCommand

var width: float = 15
var length: float = 100

func create_target_strategy():
	targeting_strategy = DirectionTargetingStrategy.new(width, length ,actor.global_position)

func execute_action(context:BattleContext):
	pass
