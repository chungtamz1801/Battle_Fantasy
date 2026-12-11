extends TargetingStrategy

class_name SingleCircleTargetingStrategy
var radius: float
var is_in_range: bool 

func _init(p_radius: float, p_position: Vector2, p_target_mode: int):
	super(p_target_mode)
	radius = p_radius
	position = p_position
	
func update(mouse_position: Vector2):
	targeting_temp_area.position = mouse_position

func draw_area(canvas: Node2D):
	canvas.add_child(targeting_temp_area)
	canvas.draw_arc(
		position,
		radius,
		0.0,
		TAU,
		64,
		Color.CYAN,
		2.0
	)

#bad_structure
func _is_valid():
	if(targeting_temp_area.position.distance_squared_to(position) > pow(radius,2)):
		return false
	if target_mode == TargetMode.ALLY || target_mode == TargetMode.ENEMY:
		if targeting_object == null:
			return false
	return true

#bad_structure
func _set_target_result():
	if target_mode == TargetMode.POSITION:
		target_result = targeting_temp_area.position
	elif target_mode == TargetMode.ALLY || target_mode == TargetMode.ENEMY:
		target_result = targeting_object

#func _on_set_actor():
	#if not is_set_radius:
		#radius = actor.avatar.Move_Budget 
