extends TextureButton

class_name PlayerPositionButton

signal placement_released(id: int, position: Vector2)

var texture_rect: TextureRect
var id: int
var is_dragging := false
var drag_offset := Vector2.ZERO
var deployment_zone: Panel

func _init(p_id: int, p_label: String, p_texture: Texture2D,p_size: Vector2,r_deployment_zone: Panel):
	id = p_id
	size = p_size
	deployment_zone = r_deployment_zone
	stretch_mode = TextureButton.STRETCH_KEEP_ASPECT
	texture_rect = TextureRect.new()
	texture_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	texture_rect.stretch_mode = TextureRect.STRETCH_SCALE
	texture_rect.texture = p_texture
	texture_rect.size = p_size * 1.5
	texture_rect.position = Vector2((p_size.x-texture_rect.size.x)/2,(p_size.y-texture_rect.size.y)/2)
	self.add_child(texture_rect)
	var player_name_label: Label = Label.new()
	player_name_label.text = p_label
	player_name_label.position = Vector2(0,-25)
	self.add_child(player_name_label)
		
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				is_dragging = true
				drag_offset = get_global_mouse_position() - global_position
				accept_event()
			elif is_dragging:
				is_dragging = false
				placement_released.emit(id, position)
				accept_event()

	elif event is InputEventMouseMotion and is_dragging:
		global_position = _clamp_position(get_global_mouse_position() - drag_offset)
		accept_event()
	
func _clamp_position(pos: Vector2) -> Vector2:
	var zone_rect := deployment_zone.get_global_rect()

	var min_pos := zone_rect.position
	var max_pos := zone_rect.end - size

	return Vector2(
		clampf(pos.x, min_pos.x, max_pos.x),
		clampf(pos.y, min_pos.y, max_pos.y)
	)

func _draw() -> void:
	draw_rect(
		Rect2(Vector2.ZERO, size),
		Color.RED,
		false,
		2.0
	)
