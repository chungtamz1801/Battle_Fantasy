class_name NoneTargetginStrategy extends TargetingStrategy
	
func _init():
	super(TargetMode.NONE)	

func draw_area(canvas: Node2D):
	pass

#bad_structure
func _is_valid():
	pass

#bad_structure
func _set_target_result():
	pass

#func _on_set_actor():
	#if not is_set_radius:
		#radius = actor.avatar.Move_Budget 
