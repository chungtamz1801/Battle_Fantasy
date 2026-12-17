extends RefCounted

class_name ActionStateMachine

signal targeting_done()
signal selecting_action_mode_entered(actor: Player)

var context: BattleContext
var current_state: ActionState
var ai_system: AISystem

#var state_registry: Dictionary = {
	#ActionState.ActionStateID.SELECTING_ACTION: SelectingActionState,
	#ActionState.ActionStateID.SELECTING_TARGET: SelectingTargetState,
	#ActionState.ActionStateID.EXECUTING_ACTION: ExecutingActionState,
	#ActionState.ActionStateID.RESOLVING_EFFECTS: ResolvingEffectsState,
#}

func _init(context: BattleContext):
	self.context = context
	
func active():
	self.current_state = SelectingActionState.new(self)
	current_state.enter(context)

func set_ai_system(r_ai_systen: AISystem):
	ai_system = r_ai_systen

func change_state(state: ActionState):
	if current_state != null:
		current_state.exit(context)

	current_state = state
	current_state.set_fsm(self)
	current_state.enter(context)

func update(delta):
	if current_state == null:
		return
	current_state.update(context, delta)
	
#func reset_state():
	#current_state = SelectingActionState.new()
 
