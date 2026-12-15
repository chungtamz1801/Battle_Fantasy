class_name BattleResultControl extends Control

@onready var battle_result_label:Label = $PanelContainer/VBoxContainer/Control2/PanelContainer/BattleResultLabel
@onready var winning_team_label: Label = $PanelContainer/VBoxContainer/Control2/Control/GridContainer/WinningTeamLabel
@onready var remaining_players_label: Label = $PanelContainer/VBoxContainer/Control2/Control/GridContainer/RemainPlayersLabel
@onready var round_result_label: Label = $PanelContainer/VBoxContainer/Control2/Control/GridContainer/RoundResultLabel
@onready var panel: PanelContainer = $PanelContainer

var tween: Tween

func show_battle_result(win_team: Team, team_index: int, round_count:int):
	visible = true
	set_battle_result(win_team)
	winning_team_label.text = "Team %d" % (team_index+1)
	remaining_players_label.text = str(win_team.get_remain_players_count()) 
	round_result_label.text = str(round_count)
	
	play_show_animation()
	
func set_battle_result(team: Team):
	if team.team_type == Team.TeamType.MAIN:
		battle_result_label.text = "VICTORY"
		battle_result_label.add_theme_color_override("font_color", Color.GOLD)
	else:
		battle_result_label.text = "DEFEATED"
		battle_result_label.add_theme_color_override("font_color", Color.RED)

func play_show_animation() -> void:
	if tween and tween.is_running():
		tween.kill()

	panel.scale = Vector2(0.9, 0.9)
	panel.modulate.a = 0.0

	tween = create_tween()
	tween.set_parallel(true)

	tween.tween_property(
		panel,
		"modulate:a",
		1.0,
		0.3
	).set_ease(Tween.EASE_OUT)

	tween.tween_property(
		panel,
		"scale",
		Vector2.ONE,
		0.3
	).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
