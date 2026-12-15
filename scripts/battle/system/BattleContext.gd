extends RefCounted

class_name BattleContext

signal new_players_added(players:Array[Player])
signal player_mouse_hovered(player: Player)
signal player_mouse_exited()
signal actor_info_changed(player: Player)
signal battle_ended(win_team: Team, team_index: int, round_count: int)

var players: Array[Player] = []
var _teams: Array[Team] =[]
#var teams: Array[Team]
var turn_controller: TurnController
var object_controller: Node
var log_controller: LogController
var _round_count: int = 0

func _init(r_turn_controller:TurnController, r_log_controller: LogController,r_object_controller: Node):
	turn_controller = r_turn_controller
	log_controller = r_log_controller
	object_controller = r_object_controller
	turn_controller.set_turn_fsm(self)
	
func get_all_player() -> Array[Player]:
	return players
	
func add_team(team: Team):
	_teams.append(team)
	var player_list = team.get_all_player()
	for player in player_list:
		player.set_context(self)
		players.append(player)
	new_players_added.emit(player_list)

func get_current_actor() -> Player:
	return turn_controller.turn_order.get_player(turn_controller.current_turn_index)

func increase_round_count():
	_round_count += 1

func check_battle_end() -> void:
	var win_team: Team = null
	var winning_index: int = -1

	for i in range(_teams.size()):
		var team: Team = _teams[i]

		if team.is_defeated:
			continue

		if win_team != null:
			return

		win_team = team
		winning_index = i

	battle_ended.emit(win_team, winning_index + 1, _round_count)
