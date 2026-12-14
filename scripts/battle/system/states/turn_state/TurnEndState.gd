extends TurnState

class_name TurnEndState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.TURN_END

func enter():
	print("end")
	trigger_status()
	turn_fsm.turn_controller.next_turn()
	
func trigger_status():
	var player = turn_fsm.context.get_current_actor()
	player.process_status(StatusType.ON_TURN_START,false)
	
func exit():
	pass
	
