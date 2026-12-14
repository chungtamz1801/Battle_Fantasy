class_name LogController

signal log_added(message: String)
signal log_cleared()

func add_log(message: String, log_type: int = LogType.NORMAL):
	match log_type:
		LogType.NORMAL:
			message = "[color=blue][Battle][/color] %s" % message
		LogType.SYSTEM:
			message = "[color=orange][System][/color] %s" % message
	log_added.emit(message)
	
func clear_log():
	log_cleared.emit()
