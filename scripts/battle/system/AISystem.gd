class_name AISystem extends RefCounted

var context: BattleContext

func _init(r_context: BattleContext):
	context = r_context

func select_action():
	#bad_structure
	context.turn_controller.next_turn()
