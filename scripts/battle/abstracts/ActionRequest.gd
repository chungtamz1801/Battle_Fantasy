extends RefCounted
class_name ActionRequest

var actor: Player
var target: Variant
var action_data: ActionData

func _init(p_player: Player,r_action_data: ActionData):
	actor = p_player
	action_data = r_action_data
