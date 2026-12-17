extends Node

class_name BattleController

#UI
@onready var battle_UI: BattleUI = %BattleUI

#System
@onready var object_controller = %ObjectController
var battle_fsm: BattleStateMachine
var turn_controller: TurnController
var context: BattleContext
var action_fsm: ActionStateMachine
var combat_resolver: CombatResolver
var command_factory: CommandFactory
var ai_system: AISystem
var log_controller: LogController

func _ready() -> void:
	initialize_battle()
	battle_UI.ready.connect(set_up_signals)
	
func _process(delta: float) -> void:
	action_fsm.update(delta)
	
func _input(event: InputEvent):
	action_fsm.current_state.handle_input(event, context, get_viewport().gui_get_hovered_control())

func initialize_battle() -> void:	
	turn_controller = TurnController.new()
	log_controller = LogController.new()
	context = BattleContext.new(turn_controller, log_controller, object_controller)
	command_factory = CommandFactory.new()
	combat_resolver = CombatResolver.new(context,command_factory)
	battle_fsm = BattleStateMachine.new(context)
	action_fsm = ActionStateMachine.new(context)
	ai_system = AISystem.new(context,combat_resolver,turn_controller.turn_fsm,action_fsm)
	
func set_up_signals():
	setup_system_signals()
	setup_input_signals()
	setup_ouput_signals()
	start_battle()
	
func setup_system_signals():
	action_fsm.targeting_done.connect(
		func(): combat_resolver.on_targeting_done())
	combat_resolver.all_commands_executed.connect(
		func(): action_fsm.change_state(SelectingActionState.new(action_fsm)))
	combat_resolver.command_added.connect(
		func(): action_fsm.change_state(ExecutingActionState.new(combat_resolver)))
	combat_resolver.command_created.connect(
		func(command: BattleCommand): action_fsm.change_state(SelectingTargetState.new(command.targeting_strategy, battle_UI.targeting_preview)))
	turn_controller.turn_fsm.new_turn_statred.connect(
		func(): action_fsm.change_state(SelectingActionState.new(action_fsm)))
	#turn_controller.player_changed.connect(
		#func(previous_player: Player, current_player: Player): action_fsm.change_state(SelectingActionState.new()))
	context.new_players_added.connect(turn_controller.on_new_player_added)
	
func setup_input_signals():
	battle_UI.end_turn_button.end_turn_selected.connect(
		func(): turn_controller.end_turn())
	battle_UI.command_list.action_selected.connect(
		func(action_data: ActionData): combat_resolver.create_command(action_data))
	
func setup_ouput_signals():
	action_fsm.selecting_action_mode_entered.connect(battle_UI.on_action_selection_mode_entered)
	#turn_controller.player_changed.connect(
		#func(previous_player: Player, current_player: Player): battle_UI.player_info_panel.update_player_info(current_player))
	context.log_controller.log_added.connect(battle_UI.log_panel.add_log)
	context.player_mouse_hovered.connect(battle_UI.player_tooltip.show_info)
	context.player_mouse_exited.connect(battle_UI.player_tooltip.hide_tooltip)
	context.actor_info_changed.connect(battle_UI.player_info_panel.update_player_info)
	context.battle_ended.connect(battle_UI.battle_result.show_battle_result)
	
func start_battle():
	context.add_team(GameManager.main_team)
	context.add_team(GameManager.other_teams[0])
	#active fsm
	turn_controller.turn_fsm.active()
	action_fsm.active()
	
	#bad_structure
	turn_controller.update_turn_order()
	#CombatEngine.set_up_round_start(context)
	battle_UI.player_info_panel.update_player_info(context.get_current_actor())
