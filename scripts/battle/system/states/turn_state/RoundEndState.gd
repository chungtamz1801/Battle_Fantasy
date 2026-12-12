extends TurnState

class_name RoundEndState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.ROUND_END

func enter():
	turn_fsm.round_ended.emit()
	turn_fsm.change_state(TurnStateID.ROUND_START)
	
func exit():
	pass
	
