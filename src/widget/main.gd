extends Panel

@onready var window: Window = $".."
@onready var container: MarginContainer = $MarginContainer
@onready var property_inspector: Control = $PropertyInspector

@onready var display: MenuButton = $MarginContainer/HBoxContainer/Display
@onready var time: MenuButton = $MarginContainer/HBoxContainer/Time
@onready var other: MenuButton = $MarginContainer/HBoxContainer/Other

var default_size: Vector2i
var max_size: Vector2i

func _ready() -> void:
	get_window().close_requested.connect(_on_close_requested)
	get_window().connect("focus_entered", _on_window_focus_entered)
	get_window().set_script(preload("res://src/components/widget.gd"))
	get_window().widget = self
	get_window().widget_name = "Catssroom"
	get_window().container = container
	get_window().property_inspector = property_inspector
	
	
	
	display.get_popup().connect("index_pressed", _on_display_index_pressed)
	time.get_popup().connect("index_pressed", _on_time_index_pressed)
	other.get_popup().connect("index_pressed", _on_other_index_pressed)
	
	self.visible = false
	
	await get_tree().create_timer(2.0).timeout
	
	container.size = Vector2.ZERO
	self.position = Vector2.ZERO
	window._on_widget_resized()
	
	self.visible = true



func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("Close Window"):
		Global.quit(0, "User quitted")


#region Buttons Signals
func _on_settings_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	add_sibling(preload("res://src/widget/settings.tscn").instantiate())


func _on_close_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	Global.quit(0, "Close button pressed")


func _on_hide_button_down() -> void:
	if Input.is_action_pressed("Alt"): return
	get_window().borderless = false
	get_window().mode = Window.MODE_MINIMIZED
#endregion


#region Widget Signals
func _on_display_index_pressed(index: int) -> void:
	match index:
		0: add_child(preload("res://src/widget/display/text.tscn").instantiate())
		1: add_child(preload("res://src/widget/display/picture.tscn").instantiate())

func _on_time_index_pressed(index: int) -> void:
	match index:
		0: add_child(preload("res://src/widget/time/stopwatch.tscn").instantiate())
		1: pass #timer to make
		2: pass #clock to make

func _on_other_index_pressed(index: int) -> void:
	match index:
		0:pass #website viewer to make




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
