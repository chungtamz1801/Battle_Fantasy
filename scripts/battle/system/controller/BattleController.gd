extends Node

class_name BattleController

#UI
@onready var battle_UI: BattleUI = %BattleUI

#System
var battle_fsm: BattleStateMachine
var turn_controller: TurnController
var context: BattleContext
var action_fsm: ActionStateMachine
var combat_resolver: CombatResolver
var command_factory: CommandFactory
var ai_system: AISystem

func _ready() -> void:
	initialize_battle()
	battle_UI.ready.connect(set_up_signals)
	battle_UI.ready.connect(set_up_data)
	
func _process(delta: float) -> void:
	action_fsm.update(delta)
	
func _input(event: InputEvent):
	action_fsm.current_state.handle_input(event, context)

func initialize_battle() -> void:	
	turn_controller = TurnController.new()
	context = BattleContext.new(turn_controller)
	ai_system = AISystem.new(context)
	turn_controller.set_up_turn_fsm(context)
	battle_fsm = BattleStateMachine.new(context)
	action_fsm = ActionStateMachine.new(SelectingActionState.new(),context, ai_system)
	command_factory = CommandFactory.new()
	combat_resolver = CombatResolver.new(context,command_factory)
	
	
func set_up_signals():
	#System-System
	action_fsm.targeting_done.connect(
		func(): combat_resolver.on_targeting_done())
	combat_resolver.all_commands_executed.connect(
		func(): action_fsm.change_state(SelectingActionState.new()))
	combat_resolver.command_added.connect(
		func(): action_fsm.change_state(ExecutingActionState.new(combat_resolver)))
	combat_resolver.command_created.connect(
		func(command: BattleCommand): action_fsm.change_state(SelectingTargetState.new(command.targeting_strategy, battle_UI.targeting_preview)))
	turn_controller.turn_fsm.new_turn_statred.connect(
		func(): action_fsm.change_state(SelectingActionState.new()))
	turn_controller.player_changed.connect(
		func(previous_player: Player, current_player: Player): action_fsm.change_state(SelectingActionState.new()))
	context.new_players_added.connect(turn_controller.on_new_player_added)

	#System - UI
	turn_controller.player_changed.connect(
		func(previous_player: Player, current_player: Player): battle_UI.player_info_panel.update_player_info(current_player))
	
	#UI - System
	battle_UI.end_turn_button.end_turn_selected.connect(
		func(): turn_controller.next_turn())
	battle_UI.end_turn_button.end_turn_selected.connect(
		func(): turn_controller.turn_fsm.change_state(TurnState.TurnStateID.TURN_END))
	battle_UI.command_list.action_selected.connect(
		func(action_data: ActionData): combat_resolver.create_command(action_data))

func set_up_data():
	context.add_players(GameManager.main_team._players)
	context.add_players(GameManager.other_teams[0]._players)
	#bad_structure
	turn_controller.update_turn_order()
	CombatEngine.set_up_round_start(context)
	battle_UI.player_info_panel.update_player_info(context.get_current_actor())
