class_name StatusController

var status_list: Array[Status] = []
	
func add_status(status: Status):
	if not status.is_temp:
		status_list.append(status)

func on_round_start():
	for status in status_list:
		status.on_end_round()

func on_round_end():
	for status in status_list:
		status.on_end_round()
