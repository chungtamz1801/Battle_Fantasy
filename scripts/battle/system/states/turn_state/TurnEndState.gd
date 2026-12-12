extends TurnState

class_name TurnEndState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.TURN_END

func enter():
	turn_fsm.turn_controller.next_turn()
	
func exit():
	pass
	
