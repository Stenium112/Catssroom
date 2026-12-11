extends Window

@export var widget: Panel
@export var widget_name: String = ""
@export var can_be_resize: bool = true
@export var can_move: bool = true
@export var container: Container
@export var is_inspector: bool = false
@export var property_inspector: Control

var default_size: Vector2i

func _ready() -> void:
	await get_tree().physics_frame
	
	widget.size = container.size
	
	self.title = widget_name
	self.size = widget.size * widget.scale
	
	default_size = widget.size * widget.scale
	max_size = default_size * 10
	
	widget.connect("resized", _on_widget_resized)
	container.connect("sort_children", _on_container_sort_children)


func _input(_event: InputEvent) -> void:
	if Input.is_action_pressed("Move Window") and can_move:
		start_drag()
	
	if Input.is_action_pressed("Window Size Down") and can_be_resize:
		if Vector2i(widget.size * widget.scale) >= default_size:
			widget.scale -= Vector2(0.1, 0.1)
			widget.get_window().size = widget.size * widget.scale
		else:
			widget.scale = Vector2(0.5, 0.5)
			widget.get_window().size = widget.size * widget.scale
	
	if Input.is_action_pressed("Window Size Up") and can_be_resize:
		if Vector2i(widget.size * widget.scale) <= max_size:
			widget.scale += Vector2(0.1, 0.1)
			widget.get_window().size = widget.size * widget.scale
	
	if Input.is_action_just_pressed("Close Window"):
		if is_inspector: visible = false
		elif get_parent() != null: get_parent().queue_free()
		else: self.queue_free()
	
	if Input.is_action_just_pressed("Minimize Window"):
		minimize()
	
	if Input.is_action_just_pressed("Right Click") and !is_inspector:
		property_inspector.get_child(0).visible = true


func minimize() -> void:
	set_flag(Window.FLAG_BORDERLESS, false)
	mode = Window.MODE_MINIMIZED


func _on_focus_entered() -> void:
	set_flag(Window.FLAG_BORDERLESS, true)


func _on_widget_resized() -> void:
	if Vector2i(widget.size * widget.scale) <= default_size: widget.size = Vector2(default_size)/widget.scale
	self.size = widget.size * widget.scale
	widget.get_window().size = widget.size * widget.scale
	widget.position = Vector2.ZERO


func _on_close_requested() -> void:
	self.queue_free()


func _on_container_sort_children() -> void:
	await get_tree().physics_frame
	
	widget.size = container.size
