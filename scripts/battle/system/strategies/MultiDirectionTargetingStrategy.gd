class_name MultiDirectionTargetingStrategy extends TargetingStrategy

var width: float
var length: float
var count: int #must be odd
var angle: float

func _init(p_width: float, p_length: float, p_count: int,p_angle: float, p_position: Vector2):
	super(TargetMode.POSITION)
	width = p_width
	length = p_length
	count = p_count
	angle = p_angle
	position = p_position

func is_redraw_required()->bool:
	return true

func draw_area(canvas: Node2D):
	canvas.add_child(targeting_temp_area)
	var start := position

	var direction := (targeting_temp_area.position - start).normalized()

	var spread_angle := deg_to_rad(angle)

	for i in range(count):
		var t := float(i) / (count - 1)
		var temp_angle: float = lerp(
			-spread_angle / 2.0,
			spread_angle / 2.0,
			t
		)

		var rotated_direction := direction.rotated(temp_angle)
		var perpendicular := rotated_direction.rotated(PI / 2.0)

		var end := start + rotated_direction * length

		var points := PackedVector2Array([
			start + perpendicular * width / 2.0,
			start - perpendicular * width / 2.0,
			end - perpendicular * width / 2.0,
			end + perpendicular * width / 2.0
		])

		canvas.draw_colored_polygon(points, Color.CYAN)

		var outline := points.duplicate()
		outline.append(outline[0])
		canvas.draw_polyline(outline, Color.BLUE, 2.0, true)

#bad_structure
func _is_valid():
	return true

#bad_structure
func _set_target_result():
	target_result = targeting_temp_area.position

#func _on_set_actor():
	#if not is_set_radius:
		#radius = actor.avatar.Move_Budget 
