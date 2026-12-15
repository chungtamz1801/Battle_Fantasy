class_name SetupBattleFieldScreen extends Node

var _player_positions: Array[Vector2] = []

func _ready():
	pass 
	
func on_player_postion_button_change(id: int, position: Vector2):
	_player_positions[id] = position
	
func add_player_position(position: Vector2):
	_player_positions.append(position)

func get_temp_player_positions() -> Array[Vector2]:
	return _player_positions
