extends RefCounted

class_name CombatEngine

signal command_added()
signal all_commands_executed()

var context: BattleContext
var commands: Array[BattleCommand] = []
var damage_calculator: DamageCalculator
var resource_cost_calculator: ResourceCostCalculator
var command_factory: CommandFactory

func _init(context: BattleContext):
	self.context = context
	command_factory = CommandFactory.new()
	_init_calculators()

#scaling_warning
func _init_calculators():
	damage_calculator = DamageCalculator.new()
	resource_cost_calculator = ResourceCostCalculator.new()

func execute_commands():
	print(commands.size())
	for i in range(commands.size() - 1, -1, -1):
		commands[i].execute(context, self)
		commands.remove_at(i)
	all_commands_executed.emit()

func on_get_action_request(action_request: ActionRequest):
	commands.append(command_factory.create_command(action_request))
	command_added.emit()
