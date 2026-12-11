extends Panel

@onready var settings: Control = $"../.."
@onready var update: HBoxContainer = $MarginContainer/Settings/Update
@onready var config: HBoxContainer = $MarginContainer/Settings/Config

func _ready() -> void:
	
	config._on_reset_pressed()
	update.check_update()
	
	await update.http_request.request_completed
	
