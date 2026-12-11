extends RefCounted

class_name TurnState

enum TurnStateID {
	ROUND_START,
	ROUND_END,
	TURN_START,
	TURN_END,
	WAITING_FOR_COUNTER,
	COUNTER_TURN
}

var id:TurnStateID:
	get: return _id

var _id: TurnStateID
var turn_fsm: TurnStateMachine

func _init(r_turn_fsm: TurnStateMachine):
	turn_fsm = r_turn_fsm

func enter():
	pass
	
func exit():
	pass
	
