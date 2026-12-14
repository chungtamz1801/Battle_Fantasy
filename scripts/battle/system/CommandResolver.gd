extends RefCounted

class_name CombatResolver

signal command_created(command: BattleCommand)
signal command_added()
signal all_commands_executed()

var context: BattleContext
var command_factory: CommandFactory

var temp_command: BattleCommand
var command_list: Array[BattleCommand]

func _init(r_context: BattleContext, r_command_factory: CommandFactory):
	context = r_context
	command_factory = r_command_factory
	
	command_list = []

func create_command(action_data: ActionData):
	temp_command = command_factory.create_command(context.get_current_actor(),action_data)
	command_created.emit(temp_command)

func resolve():
	for command in command_list:
		command.execute(context)
	command_list.clear()
	all_commands_executed.emit()

func on_targeting_done():
	command_list.append(temp_command)
	command_added.emit()
