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
	consume_resource()
	actor.context.actor_info_changed.emit(actor)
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
	
func consume_resource():
	actor.avatar.Current_AP -= cost.ap_cost
	actor.avatar.Current_MP -= cost.mp_cost
