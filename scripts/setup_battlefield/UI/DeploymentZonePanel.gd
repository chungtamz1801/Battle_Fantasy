extends Panel

@onready var root = get_tree().current_scene as SetupBattleFieldScreen

func _ready():

	set_start_up_positions()

func set_start_up_positions():
	for index in range(0,GameManager.team_size):
		var player := GameManager.main_team.get_player_by_id(index)
		var playerPositionTButton: PlayerPositionButton = PlayerPositionButton.new(index, player.player_name,player.appearance.texture,Vector2(64,64),self)
		playerPositionTButton.position = Vector2(400-playerPositionTButton.size.x/2,(index+1)*160-80-playerPositionTButton.size.y/2) 
		root.add_player_position(playerPositionTButton.position)
		playerPositionTButton.placement_released.connect(root.on_player_postion_button_change)
		self.add_child(playerPositionTButton)
	
