extends RefCounted

class_name Team

var is_defeated: bool = false

enum TeamType{
	MAIN,
	ENEMY
}

var team_type: TeamType
var _players: Array[Player]

func _init(p_team_type: TeamType):
	team_type = p_team_type
	
func add_player(player: Player):
	_players.append(player)
	player.team = self
	
func get_player_by_id(id:int) -> Player:
	return _players[id]
	
func get_all_player() -> Array[Player]:
	return _players
	
func get_remain_players_count() -> int:
	return _players.filter(func(player): return not player.is_fainted).size()

func check_defeated():
	for player in _players:
		if not player.is_fainted:
			is_defeated = false
			return false
	is_defeated = true
	return true
