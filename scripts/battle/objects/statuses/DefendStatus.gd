class_name DefendStatus extends Status

var value: float = 1.5

func _init(duration: int):
	super(duration)
	id = &"defend_status"
	status_type = StatusType.ON_APPLY

func trigger():
	target.avatar.DEF *= value
	target.log_message("DEF of %s: %d" % [target.player_name, target.avatar.DEF])
	
func on_remove():
	target.avatar.DEF /= value
	target.log_message("DEF of %s: %d" % [target.player_name, target.avatar.DEF])
