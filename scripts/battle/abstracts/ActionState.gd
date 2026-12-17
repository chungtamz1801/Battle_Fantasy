extends RefCounted

class_name ActionState

enum ActionStateID {
	SELECTING_ACTION,
	SELECTING_TARGET,
	EXECUTING_ACTION,
	RESOLVING_EFFECTS,
}

var id:ActionStateID:
	get: return _id

var _id: ActionStateID
var _action_fsm: ActionStateMachine

func _init(action_fsm: ActionStateMachine):
	_action_fsm = action_fsm

func enter(context: BattleContext):
	pass
	
func exit(context: BattleContext):
	pass
	
func update(context: BattleContext, delta):
	pass
	
func handle_input(event: InputEvent, context: BattleContext, control: Node):
	pass
	
func set_fsm(r_fsm:ActionStateMachine):
	_action_fsm = r_fsm
