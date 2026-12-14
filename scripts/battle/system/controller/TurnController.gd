extends RefCounted
class_name TurnController

signal player_changed(previous_player: Player, current_player: Player)
signal turn_order_updated(new_turn_order: Array[Player])

var turn_order: TurnOrder = TurnOrder.new()
var current_turn_index: int = 0
var turn_fsm: TurnStateMachine
var is_require_updating_turn_order: bool = true

func set_turn_fsm(context: BattleContext):
	turn_fsm = TurnStateMachine.new(self, context)

func next_turn() -> void:
	var player_quantity = turn_order.players.size()
	var previous_player := turn_order.get_player(current_turn_index)

	while true:
		current_turn_index+=1
		if not turn_order.get_player(current_turn_index % player_quantity).is_fainted:
			break
		
	if current_turn_index >= player_quantity: 
		current_turn_index = 0
		turn_fsm.change_state(TurnState.TurnStateID.ROUND_END)
	else:
		turn_fsm.change_state(TurnState.TurnStateID.TURN_START)

	player_changed.emit(previous_player, turn_order.get_player(current_turn_index))

func end_turn():
	turn_fsm.change_state(TurnState.TurnStateID.TURN_END)

func on_new_player_added(players: Array[Player]):
	for player in players:
		turn_order.add_player(player)
	is_require_updating_turn_order = true
	if turn_fsm.current_state is RoundStartState:
		turn_fsm.current_state.enter()
		
func update_turn_order():
	turn_order.sort_by_speed()
	is_require_updating_turn_order = false
	turn_order_updated.emit(turn_order.players)
	
