extends Panel

@onready var window: Window = $".."
@onready var container: MarginContainer = $MarginContainer

var default_size: Vector2i
var max_size: Vector2i

func _ready() -> void:
	get_window().close_requested.connect(_on_close_requested)
	get_window().connect("focus_entered", _on_window_focus_entered)



func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("Move Window"):
		get_window().start_drag()
	
	if Input.is_action_pressed("Window Size Down"):
		if Vector2i(get_window().size) >= default_size:
			get_window().size -= default_size/10
		else: get_window().size = default_size
	
	if Input.is_action_pressed("Window Size Up"):
		if Vector2i(get_window().size) <= max_size:
			get_window().size += default_size/10
	
	if Input.is_action_just_pressed("Close Window"):
		Global.quit(0, "User quitted")
	
	if Input.is_action_just_pressed("Minimize Window"):
		get_window().borderless = false
		get_window().mode = Window.MODE_MINIMIZED


#region Buttons Signals
func _on_parameters_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	add_sibling(preload("res://widget/settings.tscn").instantiate())


func _on_text_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	add_sibling(preload("res://widget/text.tscn").instantiate())


func _on_chrono_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	add_sibling(preload("res://widget/chrono.tscn").instantiate())


func _on_close_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	Global.quit(0, "Close button pressed")


func _on_hide_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	get_window().borderless = false
	get_window().mode = Window.MODE_MINIMIZED
#endregion


#region Wnidow Signals
func _on_close_requested() -> void:
	
	Global.quit(0, "Close requested")

func _on_window_focus_entered() -> void:
	get_window().set_flag(Window.FLAG_BORDERLESS, true)
#endregion


func _on_margin_container_sort_children() -> void:
	await get_tree().physics_frame
	
	size = container.size
	get_window().size = size * scale.x
	default_size = size * scale.x
	max_size = size * 10
