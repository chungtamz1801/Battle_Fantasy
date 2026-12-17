extends ActionState

class_name SelectingTargetState

var targeting_strategy: TargetingStrategy
var targeting_preview: TargetingPreview

func _init(r_targeting_strategy: TargetingStrategy,r_targeting_preview:TargetingPreview):
	targeting_strategy = r_targeting_strategy
	targeting_preview = r_targeting_preview

func enter(context: BattleContext):
	if targeting_strategy.target_mode == TargetMode.NONE:
		_action_fsm.targeting_done.emit()
	elif context.get_current_actor().team.team_type == Team.TeamType.ENEMY:
		targeting_strategy.ai_submit(_action_fsm.ai_system.get_target()) 
		_action_fsm.targeting_done.emit()
	else:
		targeting_preview.show_preview(targeting_strategy)
	
func exit(context: BattleContext):
	targeting_strategy.on_exit()
	targeting_preview.hide_preview()
	
func update(context: BattleContext, delta):
	targeting_preview.update_preview()
	
func handle_input(event: InputEvent, context: BattleContext, control: Node) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			while control != null:
				if control.is_in_group("menu_ui"):
					_action_fsm.change_state(SelectingActionState.new(_action_fsm))
					return
				if control.get_parent() is Control:
					control = control.get_parent()
				else:
					control = null
				
			if targeting_strategy.submit():
				_action_fsm.targeting_done.emit()
