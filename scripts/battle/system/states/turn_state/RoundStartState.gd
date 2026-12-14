extends TurnState

class_name RoundStartState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.ROUND_START

func enter():
	set_up_round()
	trigger_status()
	if turn_fsm.turn_controller.is_require_updating_turn_order:
		turn_fsm.turn_controller.update_turn_order()
	turn_fsm.change_state(TurnStateID.TURN_START)
	
func exit():
	pass
	
func trigger_status():
	for player in turn_fsm.context.get_all_player():
		player.process_status(StatusType.ON_ROUND_START,true)
	
func set_up_round():
	CombatEngine.set_up_round_start(turn_fsm.context)

	
