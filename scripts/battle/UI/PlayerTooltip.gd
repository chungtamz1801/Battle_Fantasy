class_name PlayerTooltip extends PanelContainer

@onready var name_label = $VBoxContainer/NameLabel
@onready var hp_label = $VBoxContainer/HPLabel
@onready var mp_label = $VBoxContainer/MPLabel

func show_info(player: Player):
	global_position = player.global_position + Vector2(36 ,-36)
	visible = true
	var avatar = player.avatar

	name_label.text = player.player_name
	hp_label.text = "HP: %d/%d" % [avatar.Current_HP, avatar.HP]
	mp_label.text = "MP: %d/%d" % [avatar.Current_MP, avatar.MP]

func hide_tooltip():
	visible = false
