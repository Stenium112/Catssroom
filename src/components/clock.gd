extends Control

@onready var seconds: TextureRect = $Seconds
@onready var minutes: TextureRect = $Minutes
@onready var hours: TextureRect = $Hours

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	seconds.position = Vector2(200, 200)
	minutes.position = Vector2(200, 200)
	hours.position = Vector2(200, 200)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
