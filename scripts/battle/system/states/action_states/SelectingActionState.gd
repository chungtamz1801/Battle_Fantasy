extends ActionState

class_name SelectingActionState

func _init(action_fsm: ActionStateMachine):
	super(action_fsm)
	self._id = ActionStateID.SELECTING_ACTION

func enter(context: BattleContext):
	var player = context.get_current_actor()
	_action_fsm.selecting_action_mode_entered.emit(player)
	if player.team.team_type == Team.TeamType.ENEMY:
		_action_fsm.ai_system.select_action()
	
func exit(context: BattleContext):
	pass
	
func update(context: BattleContext, delta):
	pass
