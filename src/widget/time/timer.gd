extends Control


@onready var timer: Timer = $MarginContainer/Timer

@onready var time_text: LineEdit = $MarginContainer/VBoxContainer/LineEdit

@onready var buttons: CenterContainer = $MarginContainer/VBoxContainer/Buttons

@onready var pause: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Pause
@onready var start: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Start
@onready var reset: Button = $MarginContainer/VBoxContainer/Buttons/Buttons/Reset

@onready var audio_stream_player: AudioStreamPlayer = $"../../AudioStreamPlayer"
@onready var line_edit: LineEdit = $MarginContainer/VBoxContainer/LineEdit

@export var stop_at: float = 0.0
@export var play_icon: CompressedTexture2D
@export var pause_icon: CompressedTexture2D

@export var play_sound: bool = false

var timer_time: int = 1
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
	set_timer()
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
	
	line_edit.text = Global.seconds_to_semi_colon(timer_time)



func _process(delta: float) -> void:
	if timer.is_stopped(): return
	
	time = timer.time_left
	
	time_text.text = Global.seconds_to_semi_colon(time)
	
	if audio_stream_player.playing == true and Input.is_action_just_pressed("Click"):
		audio_stream_player.stop()

func _on_timer_timeout() -> void:
	_on_reset_pressed()
	
	if play_sound: 
		audio_stream_player.play()

func _on_audio_stream_player_finished() -> void:
	audio_stream_player.stop()


func set_timer() -> void:
	var new_text: String = line_edit.text
	
	timer_time = 1
	timer.wait_time = timer_time
	
	if !new_text.remove_chars(":").is_valid_float():
		return
	
	if !new_text.contains(":"):
		timer_time = new_text.to_int()
	else:
		var seconds: int = 1
		var minutes: int = 0
		var hours: int = 0
		
		match new_text.count(":"):
			1:
				minutes = new_text.get_slice(":", 0).to_int()
				if minutes == null: minutes = 0
				seconds= new_text.get_slice(":", 1).to_int()
				if seconds == null: seconds = 0
			2:
				hours = new_text.get_slice(":", 0).to_int()
				if hours == 0 or hours == null: return
				minutes = new_text.get_slice(":", 1).to_int()
				if minutes == null: minutes = 0
				seconds = new_text.get_slice(":", 2).to_int()
				if seconds == null: seconds = 0
			
			_:
				seconds = 1
				print("Timer invalid time")
		
		
		timer_time = seconds + minutes * 60 + hours * 3600
	
	
	timer.wait_time = timer_time
