extends RefCounted

class_name CommandFactory

var _command_registry: Dictionary[String,Callable] = {}

func _init():
	_setup_commands()
	
func _setup_commands():
	_register_command(&"melee_attack", MeleeAttack)
	_register_command(&"range_attack", RangeAttack)
	_register_command(&"magic_attack", MagicAttack)
	_register_command(&"move",Move)
	_register_command(&"astral_infusion", AstralInfusion)
	_register_command(&"decisive_strike", DecisiveStrike)
	_register_command(&"defend", Defend)
	_register_command(&"rangers_focus", RangersFocus)
	_register_command(&"realm_warp", RealmWarp)
	_register_command(&"rune_prison", RunePrison)
	_register_command(&"savagery", Savagery)
	_register_command(&"volley", Volley)
	_register_command(&"defend", Defend)
	_register_command(&"wish", Wish)
	_register_command(&"long_shot", LongShot)
	_register_command(&"dash", Dash)
	
func _register_command(id:String, command: Script):
	_command_registry.set(id, func(actor: Player, cost: Cost): return command.new(actor,cost))
	
func create_command(actor: Player, action_data: ActionData) -> BattleCommand:
	if(not _command_registry.has(action_data.id)):
		push_error("ID isn't found in action registry")
		return
	var creator = _command_registry.get(action_data.id)
	return creator.call(actor,_create_cost(action_data))

func _create_cost(action_data: ActionData):
	print("lo")
	var result: Cost = Cost.new()
	result.ap_cost = action_data.ap_cost
	if action_data.action_type == ActionData.ActionType.SKILL:
		action_data = action_data as SkillData
		result.mp_cost = action_data.mp_cost
	return result
