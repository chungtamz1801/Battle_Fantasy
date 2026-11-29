extends Panel
class_name PlayerInfoPanel

@onready var player_name: Label = %PlayerName
@onready var player_ap: Label = %PlayerAP
@onready var player_health: Label = %PlayerHealth
@onready var player_mp: Label = %PlayerMP

func update_player_info(player: Player):
	if player.team.team_type == Team.TeamType.MAIN:
		player_name.text = player.player_name
		player_ap.text = "AP: %d/%d" % [player.avatar.Current_AP, player.avatar.AP]
		player_health.text = "Health: %d/%d" % [player.avatar.Current_HP, player.avatar.HP]
		player_mp.text = "MP: %d/%d" % [player.avatar.Current_MP, player.avatar.MP]
