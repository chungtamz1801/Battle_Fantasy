extends Control
class_name BattleUI

@onready var command_list: CommandList = %CommandList
@onready var targeting_preview: TargetingPreview = %TargetingPreview
@onready var end_turn_button: EndTurnButton = %EndTurnButton
@onready var player_info_panel: PlayerInfoPanel= %PlayerInfoPanel
@onready var log_panel: LogPanel = %LogPanel
@onready var player_tooltip: PlayerTooltip = %PlayerTooltip
@onready var battle_result: BattleResultControl = %BattleResult
@onready var command_panel: CommandPanel = %CommandPanel

func on_action_selection_mode_entered(player: Player):
	player_info_panel.update_player_info(player)
	command_list.clear_commands()
	if player.team.team_type == Team.TeamType.ENEMY:
		command_panel.disabe_buttons(true)
	else:
		command_panel.disabe_buttons(false)
