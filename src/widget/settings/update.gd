extends HBoxContainer

@onready var version: Label = $Label
@onready var version_number: Label = $Label2
@onready var button: Button = $Button

@onready var http_request: HTTPRequest = $HTTPRequest

var update_link: String

func check_update() -> void:
	version.text = "Version - " + Constant.VERSION_CODE
	
	http_request.request("https://api.github.com/repos/Stenium112/Catssroom/releases")


func _on_http_request_request_completed(result: int, response_code: int, headers: PackedStringArray, body: PackedByteArray) -> void:
	if result != OK: print("Failed to check update with error code : " + str(result))
	else:
		var json: Array = JSON.parse_string(body.get_string_from_utf8())
		if json == null:
			print("Failed to parse response")
			return
		
		if json.get(0)["tag_name"] == Constant.VERSION_CODE:
			print("Up to date")
			return
		else:
			button.visible = true
			button.text = json.get(0)["tag_name"]
			update_link = "https://github.com/Stenium112/Catssroom/releases/tag/" + json.get(0)["tag_name"]


func _on_button_pressed() -> void:
	OS.shell_open(update_link)
