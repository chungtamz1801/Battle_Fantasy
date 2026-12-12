class_name DoubleCircleTargetingStrategy extends TargetingStrategy

var radius_1: float
var radius_2: float
var is_in_range: bool 

func _init(p_radius_1: float, p_radius_2: float,p_position: Vector2):
	super(TargetMode.POSITION)
	radius_1 = p_radius_1
	radius_2 = p_radius_2
	position = p_position
	
func is_redraw_required()->bool:
	return true

func draw_area(canvas: Node2D):
	canvas.add_child(targeting_temp_area)
	canvas.draw_circle(
		position,
		radius_1,
		Color.BLUE,
		false,
		2.0,
		true
	)
	canvas.draw_circle(
		targeting_temp_area.global_position,
		radius_2,
		Color.CYAN,
		false,
		2.0,
		true
	)

#bad_structure
func _is_valid():
	if(targeting_temp_area.position.distance_squared_to(position) > pow(radius_1,2)):
		return false
	return true

#bad_structure
func _set_target_result():
	target_result = targeting_temp_area.position

#func _on_set_actor():
	#if not is_set_radius:
		#radius = actor.avatar.Move_Budget 
