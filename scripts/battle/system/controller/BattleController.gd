extends Node

class_name BattleController

#UI
@onready var battle_UI: BattleUI = %BattleUI

#System
var battle_fsm: BattleStateMachine
var turn_controller: TurnController
var context: BattleContext
var targeting_strategy_factory: TargetingStrategyFactory
var action_fsm: ActionStateMachine

var combat_engine: CombatEngine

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
	combat_engine = CombatEngine.new(context)
	targeting_strategy_factory = TargetingStrategyFactory.new(self)
	battle_fsm = BattleStateMachine.new(context)
	action_fsm = ActionStateMachine.new(SelectingActionState.new(),context)
	
func set_up_signals():
	#System-System
	action_fsm.targeting_done.connect(combat_engine.on_get_action_request)
	combat_engine.command_added.connect(
		func(): action_fsm.change_state(ExecutingActionState.new(combat_engine)))
	combat_engine.all_commands_executed.connect(
		func(): action_fsm.change_state(SelectingActionState.new()))
	context.new_players_added.connect(turn_controller.on_new_player_added)
	
	#UI - System
	turn_controller.player_changed.connect(
		func(previous_player: Player, current_player: Player): battle_UI.player_info_panel.update_player_info(current_player))
	
	#System - UI
	battle_UI.end_turn_button.end_turn_selected.connect(
		func(): turn_controller.next_turn())
	battle_UI.end_turn_button.end_turn_selected.connect(
		func(): action_fsm.reset_state())
	battle_UI.command_list.action_selected.connect(
		func(action_data: ActionData): action_fsm.change_state(SelectingTargetState.new(action_data,targeting_strategy_factory,battle_UI.targeting_preview)))

func set_up_data():
	context.add_players(GameManager.main_team._players)
	context.add_players(GameManager.other_teams[0]._players)
	targeting_strategy_factory.current_player = context.get_current_actor()
	battle_UI.player_info_panel.update_player_info(context.get_current_actor())
