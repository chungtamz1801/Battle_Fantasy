class_name MagicAttack extends BattleCommand

var width: float = 100
var length: float = 300

func create_target_strategy():
	targeting_strategy = DirectionTargetingStrategy.new(width, length ,actor.global_position)

func execute_action(context:BattleContext):
	var cast := Cast.new()
	context.object_controller.add_child(cast)
	cast.setup(actor, targeting_strategy.convert_target_into_position(), width)
	var targets := cast.shot()
	for target in targets:
		target.set_current_HP(CombatEngine.calculate_health_after_taking_pdamage(80.0,actor,target))
	cast.destroy()
