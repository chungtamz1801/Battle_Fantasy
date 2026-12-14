@abstract
class_name Status

var id: StringName
var duration: int
var is_temp: bool
var status_type: int
var target: Player

func _init(p_duration: int):
	duration = p_duration

#func apply(r_target: Player):
	#target = r_target
	#target.add_status(self)
	#on_apply()
	
func set_target(player: Player):
	target = player

@abstract
func trigger()

func reduce_duration() -> bool:
	duration -= 1
	return _check_end_duration()
	
func _check_end_duration() -> bool:
	if duration <= 0:
		return true
	else:
		return false
 
func on_remove():
	pass
