extends Button
class_name EndTurnButton

signal end_turn_selected()

func _ready():
	self.pressed.connect(func(): end_turn_selected.emit())
