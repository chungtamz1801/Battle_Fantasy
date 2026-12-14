class_name Dash extends BattleCommand

var width: float = 15
var length: float = 250

func create_target_strategy():
	targeting_strategy = DirectionTargetingStrategy.new(width,length, actor.global_position)
	
func execute_action(context: BattleContext):
	var target := targeting_strategy.convert_target_into_position()
	actor.global_position = target
