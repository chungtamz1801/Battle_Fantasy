class_name Unmove extends Status

func _init(duration: int):
	super(duration)
	id = &"unmove"
	status_type = StatusType.ON_TURN_START

func trigger():
	target.avatar.Move_Budget = 0
	target.log_message("Move Budget of %s: %d" % [target.player_name,target.avatar.Move_Budget])
