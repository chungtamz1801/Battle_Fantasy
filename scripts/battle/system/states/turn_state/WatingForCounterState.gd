extends TurnState

class_name WaitingForCounterState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.WAITING_FOR_COUNTER

func enter():
	pass
	
func exit():
	pass
	
