extends TurnState

class_name CounterTurnState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.COUNTER_TURN

func enter():
	pass
	
func exit():
	pass
	
