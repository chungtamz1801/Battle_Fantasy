extends RefCounted

class_name UIUtil

static func load_box_horizontal_UI(node: Node, data: Array[String], minimum_width: float):
	for child in node.get_children():
		child.queue_free()

	for index in data.size():
		var box = Button.new()
		box.text = data[index]
		box.name = "Box %d" % index
		box.size_flags_vertical = Control.SIZE_EXPAND_FILL
		box.custom_minimum_size.x = minimum_width
		node.add_child(box)
		
static func create_command_button(actor: Player,action: ActionData, width: float,method: Callable) -> Button:
	var new_button = Button.new()
	var margin_containter := MarginContainer.new()
	var hbox_container := HBoxContainer.new()
	var action_name_label := Label.new()
	var space_control := Control.new()
	var mp_cost_label := Label.new()
	var ap_cost_label := Label.new()
	
	hbox_container.mouse_filter = Control.MOUSE_FILTER_IGNORE

	action_name_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mp_cost_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ap_cost_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	space_control.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin_containter.mouse_filter = Control.MOUSE_FILTER_IGNORE
	
	if not action.action_type == ActionData.ActionType.SKILL:
		mp_cost_label.visible = false
	else:
		action = action as SkillData
		mp_cost_label.text = str(action.mp_cost)
		mp_cost_label.add_theme_color_override(&"font_color",Color.BLUE)
		if actor.avatar.Current_MP < action.mp_cost:
			new_button.disabled = true
	
	ap_cost_label.text = str(action.ap_cost)
	ap_cost_label.add_theme_color_override(&"font_color",Color.YELLOW)
	if actor.avatar.Current_AP < action.ap_cost:
		new_button.disabled = true
		
	
	action_name_label.text = action.display_name

	hbox_container.add_child(action_name_label)
	hbox_container.add_child(space_control)
	hbox_container.add_child(mp_cost_label)
	hbox_container.add_child(ap_cost_label)
	hbox_container.add_theme_constant_override("separation", 15)
	
	space_control.size_flags_horizontal = Control.SIZE_EXPAND_FILL

	margin_containter.add_child(hbox_container)
	margin_containter.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	margin_containter.add_theme_constant_override("margin_left", 12)
	margin_containter.add_theme_constant_override("margin_right", 12)
	margin_containter.add_theme_constant_override("margin_top", 4)
	margin_containter.add_theme_constant_override("margin_bottom", 4)
	
	new_button.custom_minimum_size.x = width
	new_button.custom_minimum_size.y = 31
	new_button.clip_contents = true
	new_button.pressed.connect(method)
	
	new_button.add_child(margin_containter)
	
	return new_button
