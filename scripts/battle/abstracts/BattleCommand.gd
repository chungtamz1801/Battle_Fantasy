extends RefCounted

class_name BattleCommand

var request: ActionRequest

func _init(p_request: ActionRequest) -> void:
	request = p_request

func execute(context: BattleContext, engine: CombatEngine) -> void:
	if not can_execute():
		return
	execute_action(context,engine)


func can_execute() -> bool:
	# Kiểm tra actor còn sống, đủ điều kiện thực hiện...
	return true

func execute_action(context: BattleContext, engine: CombatEngine) -> void:
	push_error("execute_action() must be implemented by subclass")
