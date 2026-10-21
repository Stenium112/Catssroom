extends HBoxContainer

@onready var fps_select: SpinBox = $"../Misc/FPS/FPSSelect"
@onready var language: OptionButton = $"../Misc/Language/Language"


var conf: ConfigFile = ConfigFile.new()


func set_visual(config: ConfigFile) -> void:
	fps_select.value = config.get_value("Miscellaneous", "FPS")
	match config.get_value("Miscellaneous", "Language"):
		"fr": language.select(1)
		_: language.select(0)

func set_conf(config: ConfigFile) -> void:
	config.set_value("Miscellaneous", "FPS", fps_select.value)
	
	var language_selected: String
	match language.get_selected_id():
		1: language_selected = "fr"
		_: language_selected = "en"
		
	config.set_value("Miscellaneous", "Language", language_selected)

func _on_load_pressed() -> void:
	conf = await FileManagement.load_custom_config()
	set_visual(conf)
	FileManagement.save_config(conf)
	FileManagement.apply_config(conf)
	get_tree().reload_current_scene()


func _on_reset_pressed() -> void:
	set_visual(FileManagement.get_config())

func _on_save_pressed() -> void:
	set_conf(conf)
	FileManagement.save_config(conf)
	FileManagement.apply_config(conf)
	get_tree().reload_current_scene()
