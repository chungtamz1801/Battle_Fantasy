extends RefCounted

class_name CommandFactory
var command_registry: Dictionary[String,Callable] = {}

func _init():
	setup_commands()
	
func setup_commands():
	register_command(&"melee_attack",MeleeAttack)
	register_command(&"move",Move)
	
func register_command(id:String, command:Script):
	command_registry.set(id,func(request:ActionRequest): return command.new(request))
	
func create_command(request: ActionRequest) -> BattleCommand:
	if(not command_registry.has(request.action_data.id)):
		push_error("ID isn't found in action registry")
		return
	var creator = command_registry.get(request.action_data.id)
	return creator.call(request)
