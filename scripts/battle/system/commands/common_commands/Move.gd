extends BattleCommand

class_name Move

var process_request: PositionActionRequest

func _init(p_request: ActionRequest):
	process_request = p_request as PositionActionRequest

func execute_action(context:BattleContext,engine:CombatEngine):
	process_request.actor.global_position = process_request.target
