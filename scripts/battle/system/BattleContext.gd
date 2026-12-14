extends RefCounted

class_name BattleContext

signal new_players_added(players:Array[Player])
signal player_mouse_hovered(player: Player)
signal player_mouse_exited()
signal actor_info_changed(player: Player)

var players: Array[Player] = []
#var teams: Array[Team]
var turn_controller: TurnController
var object_controller: Node
var log_controller: LogController

func _init(r_turn_controller:TurnController, r_log_controller: LogController,r_object_controller: Node):
	turn_controller = r_turn_controller
	log_controller = r_log_controller
	object_controller = r_object_controller
	turn_controller.set_turn_fsm(self)
	
func get_all_player() -> Array[Player]:
	return players
	
func add_players(r_players: Array[Player]):
	for player in r_players:
		player.set_context(self)
		players.append(player)
	new_players_added.emit(r_players)

func get_current_actor() -> Player:
	return turn_controller.turn_order.get_player(turn_controller.current_turn_index)
