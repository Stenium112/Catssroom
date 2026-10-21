extends Control

const DEFAULT_THEME: Theme = preload("res://assets/themes/style.tres")

@onready var exports: Control = $"../.."

@onready var window: Window = $Widget

@onready var color_picker_button: ColorPickerButton = $MarginContainer/VBoxContainer/Color/ColorPickerButton

@onready var spin_box_corner: SpinBox = $MarginContainer/VBoxContainer/Corner/SpinBox

@onready var stopwatch: VBoxContainer = $MarginContainer/VBoxContainer/Stopwatch
@onready var check_button_hide: CheckButton = $MarginContainer/VBoxContainer/Stopwatch/HideButtons/CheckButton
@onready var hour: SpinBox = $MarginContainer/VBoxContainer/Stopwatch/StopAt/Hour
@onready var minu: SpinBox = $MarginContainer/VBoxContainer/Stopwatch/StopAt/Minu
@onready var sec: SpinBox = $MarginContainer/VBoxContainer/Stopwatch/StopAt/Sec

@onready var text_edit: TextEdit = $MarginContainer/VBoxContainer/TextEditor/TextEdit
@onready var text_editor: VBoxContainer = $MarginContainer/VBoxContainer/TextEditor

@onready var texture_button: TextureButton = $MarginContainer/VBoxContainer/Picture/CenterContainer/TextureButton
@onready var spin_box_size_texture: SpinBox = $MarginContainer/VBoxContainer/Picture/Size


var property: Dictionary = {
	"bg_color" = DEFAULT_THEME.get_stylebox("panel", "Panel").bg_color,
	"panel_corner" = DEFAULT_THEME.get_stylebox("panel", "Panel").corner_radius_top_left,
	"stopwatch" = {
		"hide_buttons" = false,
		"stop_at" = 0.0
	},
	"text" = {
		"text" = "Right Click"
	},
	"picture" = {
		"picture" = preload("res://assets/images/icon.svg"),
		"size" = 100.0
	}
}

var loaded_property: Dictionary = property

var widget: Panel
var is_stopwatch: bool
var is_text: bool
var is_picture: bool


func _ready() -> void:
	widget = exports.widget
	is_stopwatch = exports.is_stopwatch
	is_text = exports.is_text
	is_picture = exports.is_picture
	
	property["bg_color"] = widget.get_theme_stylebox("panel", "Panel").bg_color
	
	reset()


func reset() -> void:
	color_picker_button.color = property["bg_color"]
	
	spin_box_corner.value = property["panel_corner"]
	
	if is_stopwatch:
		stopwatch.visible = true
		check_button_hide.button_pressed = property["stopwatch"]["hide_buttons"]
		hour.value = int(property["stopwatch"]["stop_at"] / 3600)
		minu.value = int(property["stopwatch"]["stop_at"] / 60) % 60
		sec.velue = int(property["stopwatch"]["stop_at"]) % 60 + str(property["stopwatch"]["stop_at"]).pad_decimals(1).right(1).to_int()
	
	if is_text:
		text_editor.visible = true
		text_edit.text = property["text"]["text"]
	
	if is_picture:
		texture_button.texture_normal = property["picture"]["picture"]
		spin_box_size_texture.value = property["picture"]["size"]


func apply() -> void:
	var style_box: StyleBoxFlat = DEFAULT_THEME.get_stylebox("panel", "Panel").duplicate()
	
	style_box.set_border_width_all(0)
	style_box.draw_center = true
	style_box.corner_detail = 8
	
	style_box.bg_color = property["bg_color"]
	style_box.set_corner_radius_all(property["panel_corner"])
	widget.add_theme_stylebox_override("panel", style_box)
	
	
	if is_stopwatch:
		widget.stop_at = property["stopwatch"]["stop_at"]
		widget.hide_buttons(property["stopwatch"]["hide_buttons"])
	
	if is_text:
		widget.rich_text_label.text = property["text"]["text"]
	
	if is_picture:
		widget.texture_rect.texture = property["picture"]["picture"]
		widget.texture_rect.custom_minimum_size = property["picture"]["size"] / 100.0 * widget.texture_rect.texture.get_size()


#region Config
func _on_save_pressed() -> void:
	FileManagement.save_var_file(property)


func _on_reset_pressed() -> void:
	property = loaded_property
	reset()
	apply()


func _on_load_pressed() -> void:
	loaded_property = await FileManagement.load_var_file()
	property = loaded_property
	reset()
	apply()
#endregion


#region Stopwatch
func _on_hide_check_button_pressed() -> void:
	property["stopwatch"]["hide_buttons"] = check_button_hide.button_pressed
	apply()


func _on_reset_stopwatch_pressed() -> void:
	widget._on_reset_pressed()


func _on_pause_stopwatch_pressed() -> void:
	widget._on_pause_pressed()


func _on_start_stopwatch_pressed() -> void:
	widget._on_start_pressed()


func _on_stop_at_value_changed(value: float) -> void:
	property["stopwatch"]["stop_at"] = hour.value * 3600 + minu.value * 60 + sec.value
	apply()
#endregion


#region Corner
func _on_spin_box_corner_value_changed(value: float) -> void:
	property["panel_corner"] = value
	apply()
#endregion


#region Bg Color
func _on_bg_color_picker_button_color_changed(color: Color) -> void:
	property["bg_color"] = color_picker_button.color
	apply()
#endregion


#region Text Editor


func _on_text_edit_text_changed() -> void:
	if widget.rich_text_label != null and text_edit.text != widget.rich_text_label.text:
		property["text"]["text"] = text_edit.text
		print("text")
		apply()


#endregion


#region Picture
func _on_texture_button_pressed() -> void:
	property["picture"]["picture"] = await FileManagement.load_texture()
	texture_button.texture_normal = property["picture"]["picture"]
	apply()


func _on_size_value_changed(value: float) -> void:
	property["picture"]["size"] = value
	apply()

#endregion
