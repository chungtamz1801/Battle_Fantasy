extends ActionRequest

class_name PositionActionRequest
func _init(r_target: Vector2,actor: Player, r_action_data):
	super(actor,r_action_data)
	target = r_target
