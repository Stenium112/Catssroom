extends Node

var main: Panel

## Should be used when you want to interact with global variable with the _ready function
signal global_ready_finished

func _ready() -> void:
	main = get_parent().get_node("/root/Main")
	
	emit_signal("global_ready_finished")

func quit(code: int, text: String):
	print(text)
	get_tree().quit(code)

func seconds_to_semi_colon(time: float) -> String:
	var text: String = ""
	
	var time_milli: int = int(str(time).pad_decimals(1).right(1).to_int())
	var time_sec: int = int(time) % 60
	var time_min: int = int(time / 60) % 60
	var time_hour: int = int(time / 3600)
	
	if time_hour > 0:
		text = str(time_hour) + ":" + str(time_min).pad_zeros(2) + ":" + str(time_sec).pad_zeros(2)+"."+str(time_milli)

	elif time_min > 0:
		text = str(time_min) + ":" + str(time_sec).pad_zeros(2)+"."+str(time_milli)

	else: text = str(time_sec)+"."+str(time_milli)
	
	return text
