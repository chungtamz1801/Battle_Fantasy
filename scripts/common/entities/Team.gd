extends RefCounted

class_name Team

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
	
func get_player_by_id(id:int):
	return _players[id]
	
func get_all_player() -> Array[Player]:
	return _players
