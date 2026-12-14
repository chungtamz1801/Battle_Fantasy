class_name LongShot extends BattleCommand

var width: float = 15
var length: float = 1000

func create_target_strategy():
	targeting_strategy = DirectionTargetingStrategy.new(width,length, actor.global_position)
	
func execute_action(context: BattleContext):
	var cast := Cast.new()
	context.object_controller.add_child(cast)
	cast.setup(actor, targeting_strategy.convert_target_into_position(), width)
	var targets := cast.shot()
	if targets.size() > 0:
		var target := targets[0]
		target.set_current_HP(CombatEngine.calculate_health_after_taking_pdamage(120.0,actor,target))
		print("Current HP of %s: %d" % [target.player_name,target.avatar.Current_HP])
	cast.destroy()
