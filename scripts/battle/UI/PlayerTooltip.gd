class_name PlayerTooltip extends PanelContainer

#@onready var name_label = $VBoxContainer/NameLabel
@onready var hp_label = $VBoxContainer/HPLabel
@onready var mp_label = $VBoxContainer/MPLabel

func show_info(player: Player):
	var player_in_canvas = player.get_global_transform_with_canvas() * Vector2.ZERO
	global_position = player_in_canvas + Vector2(36,-36)
	visible = true
	var avatar = player.avatar

	#name_label.text = player.player_name
	hp_label.text = "HP: %d/%d" % [avatar.Current_HP, avatar.HP]
	mp_label.text = "MP: %d/%d" % [avatar.Current_MP, avatar.MP]

func hide_tooltip():
	visible = false
