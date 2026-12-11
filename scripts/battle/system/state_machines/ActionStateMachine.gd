extends RefCounted

class_name ActionStateMachine

signal targeting_done()

var context: BattleContext
var current_state: ActionState
var ai_system: AISystem

#var state_registry: Dictionary = {
	#ActionState.ActionStateID.SELECTING_ACTION: SelectingActionState,
	#ActionState.ActionStateID.SELECTING_TARGET: SelectingTargetState,
	#ActionState.ActionStateID.EXECUTING_ACTION: ExecutingActionState,
	#ActionState.ActionStateID.RESOLVING_EFFECTS: ResolvingEffectsState,
#}

func _init(initial_state: ActionState,context: BattleContext,r_ai_system: AISystem):
	self.current_state = initial_state
	self.context = context
	ai_system = r_ai_system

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
 
