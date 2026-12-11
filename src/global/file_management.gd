extends Node

var config_path: String = ProjectSettings.globalize_path("user://config.cfg")
var config_folder_path: String = config_path.left(config_path.length() - 10)


#region Config
func get_config() -> ConfigFile:
	var config: ConfigFile = ConfigFile.new()
	
	var error: Error = config.load(config_path)
	if error != OK:
		print("Failed to load config file with error code : " + str(error))
		print("Attempt to write and load default config")
		config = get_default_config()
		error = save_config(config)
		if error != OK:
			print("Failed to get config file, returning default config")
			return config
	
	return config


func reset_config() -> ConfigFile:
	var config: ConfigFile = ConfigFile.new()
	
	config = get_default_config()
	
	save_config(config)
	
	return config


func get_default_config() -> ConfigFile:
	var config: ConfigFile = ConfigFile.new()
	
	config.set_value("Miscellaneous", "Language", OS.get_locale_language())
	config.set_value("Display", "FPS", 60)
	config.set_value("Display", "Screen", Vector2(1920, 1080))
	
	return config


func save_config(config: ConfigFile) -> Error:
	var error: Error = config.save(config_path)
	if error != OK: print("Failed to save config file with error code : " + str(error))
	
	return error


func apply_config(config: ConfigFile) -> void:
	if config.get_value("Miscellaneous", "Language") == null or config.get_value("Display", "FPS") == null: config = FileManagement.reset_config()
	
	TranslationServer.set_locale(config.get_value("Miscellaneous", "Language"))
	
	Engine.max_fps = config.get_value("Display", "FPS")


func load_custom_config() -> ConfigFile:
	var file_chooser: FileDialog = FileDialog.new()
	
	file_chooser.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_chooser.access = FileDialog.ACCESS_FILESYSTEM
	file_chooser.add_filter("*.cfg")
	file_chooser.use_native_dialog = true
	
	add_child(file_chooser)
	
	file_chooser.visible = true
	
	var config_file: ConfigFile = ConfigFile.new()
	await file_chooser.file_selected
	var error: Error = config_file.load(file_chooser.current_path)
	if error != OK:
		print("Failed to load custom config file from : " + file_chooser.current_path + ", with error code : " + str(error))
		config_file = get_config()
	
	file_chooser.queue_free()
	return config_file
#endregion

#region var file
func save_var_file(file: Dictionary) -> void:
	var file_chooser: FileDialog = FileDialog.new()
	
	file_chooser.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	file_chooser.access = FileDialog.ACCESS_FILESYSTEM
	file_chooser.add_filter("*.cfg")
	file_chooser.use_native_dialog = true
	
	add_child(file_chooser)
	
	file_chooser.visible = true
	
	await file_chooser.file_selected
	
	var saved_file: FileAccess = FileAccess.open(file_chooser.current_path, FileAccess.WRITE)
	
	saved_file.store_string(var_to_str(file))
	
	file_chooser.queue_free()


func load_var_file() -> Dictionary:
	const DEFAULT_THEME: Theme = preload("res://src/assets/themes/style.tres")
	
	var file_chooser: FileDialog = FileDialog.new()
	
	file_chooser.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_chooser.access = FileDialog.ACCESS_FILESYSTEM
	file_chooser.add_filter("*.cfg")
	file_chooser.use_native_dialog = true
	
	add_child(file_chooser)
	
	file_chooser.visible = true
	
	await file_chooser.file_selected
	
	var file: FileAccess = FileAccess.open(file_chooser.current_path, FileAccess.READ)
	if file == null:
		print("Failed to open file with error : " + str(FileAccess.get_open_error()))
	
	var var_file = str_to_var(file.get_as_text())
	
	if var_file == null:
		print("Failed to parse file as Dictionnary")
		var_file = {
			"bg_color" = DEFAULT_THEME.get_stylebox("panel", "Panel").bg_color,
			"panel_corner" = DEFAULT_THEME.get_stylebox("panel", "Panel").corner_radius_top_left,
			"stopwatch" = {
				"hide_button" = false,
				"stop_at" = 0.0
				},
			"text" = {
			"text" = ""
				}
			}
	
	
	file_chooser.queue_free()
	return var_file
#endregion


func load_texture() -> Texture2D:
	
	var file_chooser: FileDialog = FileDialog.new()
	
	file_chooser.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_chooser.access = FileDialog.ACCESS_FILESYSTEM
	file_chooser.add_filter("*.png")
	file_chooser.add_filter("*.jpg")
	file_chooser.add_filter("*.jpeg")
	file_chooser.add_filter("*.svg")
	file_chooser.add_filter("*.webp")
	file_chooser.use_native_dialog = true
	
	add_child(file_chooser)
	
	file_chooser.visible = true
	
	await file_chooser.file_selected
	
	var texture_file: Texture2D = load(file_chooser.current_path)
	
	if texture_file == null:
		print("Failed to load file as Texture2D")
		texture_file = preload("res://src/assets/images/icon.svg")
	
	
	return texture_file
