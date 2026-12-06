extends Panel

func _ready():
	set_start_up_positions()

func set_start_up_positions():
	for index in range(0,GameManager.team_size):
		var playerPositionTButton: PlayerPositionButton = PlayerPositionButton.new(index,GameManager.main_team.get_player_by_id(index).appearance.texture,Vector2(64,64),self)
		playerPositionTButton.position = Vector2(400-playerPositionTButton.size.x/2,(index+1)*160-80-playerPositionTButton.size.y/2) 
		self.add_child(playerPositionTButton)
	
