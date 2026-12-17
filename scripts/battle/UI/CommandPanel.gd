class_name CommandPanel extends VBoxContainer

@onready var action_button: Button = $Action
@onready var skill_button: Button = $Skill
@onready var end_turn_button: Button = $EndTurnButton

func disabe_buttons(disable : bool):
	action_button.disabled = disable
	skill_button.disabled = disable
	end_turn_button.disabled = disable
