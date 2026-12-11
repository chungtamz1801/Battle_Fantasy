@abstract
class_name BattleCommand extends RefCounted

var targeting_strategy: TargetingStrategy
var actor: Player
var cost: Cost

func _init(p_actor: Player, p_cost: Cost):
	actor = p_actor
	cost = p_cost
	create_target_strategy() 

func execute(context: BattleContext) -> void:
	if not can_execute():
		return
	execute_action(context)

@abstract
func create_target_strategy()

func can_execute() -> bool:
	# Kiểm tra actor còn sống, đủ điều kiện thực hiện...
	return true

@abstract
func execute_action(context: BattleContext)
	
func get_target() -> TargetingStrategy:
	return targeting_strategy
