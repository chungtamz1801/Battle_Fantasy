extends TurnState

class_name RoundStartState

func _init(r_turn_fsm: TurnStateMachine):
	super(r_turn_fsm)
	self._id = TurnStateID.ROUND_START

func enter():
	set_up_round()
	turn_fsm.context.increase_round_count()
	if turn_fsm.turn_controller.is_require_updating_turn_order:
		turn_fsm.turn_controller.update_turn_order()
	turn_fsm.change_state(TurnStateID.TURN_START)
	
func exit():
	pass
	
func set_up_round():
	CombatEngine.set_up_round_start(turn_fsm.context)

	
