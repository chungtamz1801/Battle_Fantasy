extends TurnState

class_name TurnStartState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	check_AI()
	self._id = TurnStateID.TURN_START

func enter():
	turn_fsm.new_turn_statred.emit()
	
func exit():
	pass
	
func check_AI():
	var actor = turn_fsm.context.get_current_actor()
	if actor.team.team_type == Team.TeamType.ENEMY:
		turn_fsm.ai_system.set_AI(actor)
	
