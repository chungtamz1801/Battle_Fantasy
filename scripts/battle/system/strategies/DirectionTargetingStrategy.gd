class_name DirectionTargetingStrategy extends TargetingStrategy

var width: float
var length: float
var end_line: Vector2
var perpendicular: Vector2

func _init(p_width: float, p_length: float, p_position: Vector2):
	super(TargetMode.POSITION)
	width = p_width
	length = p_length
	position = p_position

func update(mouse_position: Vector2):
	super.update(mouse_position)
	calculate_end_line()

func is_redraw_required()->bool:
	return true

func draw_area(canvas: Node2D):
	if targeting_temp_area.get_parent() == null:
		canvas.add_child(targeting_temp_area)
	var half_width := width/2
	var points := PackedVector2Array([
		position + perpendicular * half_width,
		position - perpendicular * half_width,
		end_line - perpendicular * half_width,
		end_line + perpendicular * half_width
	])
	
	canvas.draw_colored_polygon(
		points,
		Color.CYAN
	)
	points.append(points[0])
	canvas.draw_polyline(points,Color.BLUE,2.0,true)

#bad_structure
func _is_valid():
	return true

#bad_structure
func _set_target_result():
	target_result = end_line

#bad_structure add_to_game_engine
func calculate_end_line():
	var start := position
	var mouse := targeting_temp_area.global_position
	var direction := (mouse - start).normalized()
	perpendicular = direction.rotated(PI / 2)
	end_line = start + direction * length
	
#func _on_set_actor():
	#if not is_set_radius:
		#radius = actor.avatar.Move_Budget 
