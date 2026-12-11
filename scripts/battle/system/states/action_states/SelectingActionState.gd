extends ActionState

class_name SelectingActionState

func _init():
	self._id = ActionStateID.SELECTING_ACTION

func enter(context: BattleContext):
	if context.get_current_actor().team.team_type == Team.TeamType.ENEMY:
		_action_fsm.ai_system.select_action()
	
	
func exit(context: BattleContext):
	pass
	
func update(context: BattleContext, delta):
	pass
