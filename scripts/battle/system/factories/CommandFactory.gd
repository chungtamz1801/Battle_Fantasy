extends RefCounted

class_name CommandFactory
var command_registry: Dictionary[String,Callable] = {}

func _init():
	setup_commands()
	
func setup_commands():
	register_command(&"melee_attack", MeleeAttack)
	register_command(&"range_attack", RangeAttack)
	register_command(&"magic_attack", MagicAttack)
	register_command(&"move",Move)
	register_command(&"astral_infusion", AstralInfusion)
	register_command(&"decisive_strike", DecisiveStrike)
	register_command(&"defend", Defend)
	register_command(&"rangers_focus", RangersFocus)
	register_command(&"realm_warp", RealmWarp)
	register_command(&"rune_prison", RunePrison)
	register_command(&"savagery", Savagery)
	register_command(&"volley", Volley)
	register_command(&"defend", Defend)
	register_command(&"wish", Wish)
	
func register_command(id:String, command: Script):
	command_registry.set(id, func(actor: Player, cost: Cost): return command.new(actor,cost))
	
func create_command(actor: Player, action_data: ActionData) -> BattleCommand:
	if(not command_registry.has(action_data.id)):
		push_error("ID isn't found in action registry")
		return
	var creator = command_registry.get(action_data.id)
	return creator.call(actor,_create_cost(action_data))

func _create_cost(action_data: ActionData):
	var result: Cost = Cost.new()
	result.ap_cost = action_data.ap_cost
	if action_data.action_type == ActionData.ActionType.SKILL:
		action_data = action_data as SkillData
		result.mp_cost = action_data.mp_cost
	return result
