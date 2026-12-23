extends Control

@onready var label = $Label
@onready var timer = $Timer

var letter_index = 0

var letter_time = 0.3
var space_time = 0.06
var punctuation_time = 0.2

var typing_time: float

signal finished_displaying()

func set_emotion(emotion):
	$expression/sad.visible = false
	$expression/happy.visible = false
	$expression/caution.visible = false
	$expression/normal.visible = false
	
	if emotion == "happy":
		$expression/happy.visible = true
	elif emotion == "sad":
		$expression/sad.visible = true
	elif emotion == "caution":
		$expression/caution.visible = true
	else:
		$expression/normal.visible = true

func display_text(text_to_display: String):
	print("display_text: " + text_to_display)
	label.text = text_to_display
	label.visible_ratio = 0
	
	typing_time = 0
	var ratio = 0
	while label.visible_ratio < 1.0:
		typing_time += get_process_delta_time()
		if not get_tree().paused:
			ratio += 0.02
			label.visible_ratio = ratio
		await get_tree().process_frame
		
	finished_displaying.emit()

func play_audio():
	$AudioStreamPlayer2D.play()
