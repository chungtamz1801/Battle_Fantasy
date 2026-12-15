extends Button

@onready var root = get_tree().current_scene as SetupBattleFieldScreen

func _pressed() -> void:
	setup_player_positions()
	get_tree().change_scene_to_file("res://layout/battle.tscn")

func setup_player_positions():
	var temp_position := root.get_temp_player_positions()
	for index in range(0,GameManager.team_size):
		var player: Player = GameManager.main_team.get_player_by_id(index)
		player.global_position = temp_position[index] + Vector2(0,800)
