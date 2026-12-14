class_name LogPanel extends PanelContainer

@onready var log_container = $ScrollContainer/LogContainer

func add_log(message: String):
	var label := RichTextLabel.new()
	label.fit_content = true
	label.bbcode_enabled = true
	label.text = message
	log_container.add_child(label)

	await get_tree().process_frame
	$ScrollContainer.scroll_vertical = int($ScrollContainer.get_v_scroll_bar().max_value)
