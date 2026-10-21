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
