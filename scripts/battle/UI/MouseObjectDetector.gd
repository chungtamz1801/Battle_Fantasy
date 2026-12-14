class_name MouseObjectDetector extends Node2D

var hovered_player: Player = null

func _input(event):
	if event is InputEventMouseMotion:
		check_mouse_hover(event.position)
		
func check_mouse_hover(mouse_position: Vector2):
	var query := PhysicsPointQueryParameters2D.new()

	query.position = get_global_mouse_position()
	query.collision_mask = 1
	query.collide_with_areas = false
	query.collide_with_bodies = true

	var result = get_world_2d().direct_space_state.intersect_point(query)

	var new_player: Player = null

	for hit in result:
		var collider = hit.collider

		if collider is Player:
			new_player = collider
			break

	if new_player != hovered_player:
		print("detected")
		if hovered_player != null:
			hovered_player.context.player_mouse_exited.emit()

		hovered_player = new_player

		if hovered_player != null:
			print(hovered_player.player_name)
			hovered_player.context.player_mouse_hovered.emit(hovered_player)
