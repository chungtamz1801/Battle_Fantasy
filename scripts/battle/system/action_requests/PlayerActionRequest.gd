extends ActionRequest

class_name PlayerActionRequest

func _init(r_target: Player,actor: Player, r_action_data):
	super(actor,r_action_data)
	target = r_target
