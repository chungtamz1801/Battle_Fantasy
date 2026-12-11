extends TurnState

class_name TurnStartState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.TURN_START

func enter():
	turn_fsm.new_turn_statred.emit()
	
func exit():
	pass
	
