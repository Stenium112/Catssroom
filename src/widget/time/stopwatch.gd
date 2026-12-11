extends Control


@onready var timer: Timer = $MarginContainer/Timer

@onready var time_text: Label = $MarginContainer/VBoxContainer/Time

@onready var buttons: CenterContainer = $MarginContainer/VBoxContainer/Buttons

@onready var pause: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Pause
@onready var start: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Start
@onready var reset: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Reset



@export var stop_at: float = 0.0
@export var play_icon: CompressedTexture2D
@export var pause_icon: CompressedTexture2D

var time: float = 0.0
var time_milli: int
var time_sec: int
var time_min: int
var time_hour: int



func hide_buttons(visible: bool) -> void:
	buttons.visible = visible


func _on_pause_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	timer.paused = !timer.paused
	if timer.paused: pause.icon = play_icon
	else: pause.icon = pause_icon


func _on_start_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	timer.start()
	start.visible = false
	pause.visible = true
	reset.disabled = false


func _on_reset_pressed() -> void:
	if Input.is_action_pressed("Alt"): return
	timer.paused = false
	timer.stop()
	time = 0.0
	start.visible = true
	pause.visible = false
	reset.disabled = true


func _on_timer_timeout() -> void:
	time += timer.wait_time
	if stop_at != 0.0 and time >= stop_at:
		_on_reset_pressed()
	
	time_milli = int(str(time).pad_decimals(1).right(1).to_int())
	time_sec = int(time) % 60
	time_min = int(time / 60) % 60
	time_hour = int(time / 3600)
	
	if time_hour > 0:
		time_text.text = str(time_hour) + ":" + str(time_min).pad_zeros(2) + ":" + str(time_sec).pad_zeros(2)+"."+str(time_milli)
	
	elif time_min > 0:
		time_text.text = str(time_min) + ":" + str(time_sec)+"."+str(time_milli)
	
	else: time_text.text = str(time_sec)+"."+str(time_milli)
