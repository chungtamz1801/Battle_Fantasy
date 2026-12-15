extends Control
class_name BattleUI

@onready var command_list: CommandList = %CommandList
@onready var targeting_preview: TargetingPreview = %TargetingPreview
@onready var end_turn_button: EndTurnButton = %EndTurnButton
@onready var player_info_panel: PlayerInfoPanel= %PlayerInfoPanel
@onready var log_panel: LogPanel = %LogPanel
@onready var player_tooltip: PlayerTooltip = %PlayerTooltip
@onready var battle_result: BattleResultControl = %BattleResult
