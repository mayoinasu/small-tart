extends Node2D

var opening: Array[Dictionary] = [
	{"text": "Did I smell a strawberry tart?", "emotion": "happy"},
	{"text": "It definitely wasn’t Mother who put it here", "emotion": "normal"},
	{"text": "it must have been from Trey and Chenya!", "emotion": "happy"},
	{"text": "I really owe Trey and Chenya for this.", "emotion": "happy"},
]

var cake1: Array[Dictionary] = [
	{"text": "This really is Trey's strawberry tart!", "emotion": "happy"},
	{"text": "It smells heavenly... ", "emotion": "happy"},
	{"text": "Hm, they just dropped it here... oh, a note?", "emotion": "normail"},
	{"text": "'Please don’t push yourself out too much. Love, Trey and Chenya'", "emotion": "normal"},
	{"text": "Aww... thank you Trey and Chenya", "emotion": "sad"},
	{"text": "Now... what should I do with this delicious tart, hm?", "emotion": "normal"},
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("fade in")
	Sound.play_bgm(preload("res://asset/audio/bgm.mp3"))
	$Timer.stop()
	$CharacterBody2D.move = false
	await $AnimationPlayer.animation_finished
	DialogManager.start_dialog(Vector2(-1920,0), opening)
	await DialogManager.dialogue_ended
	$CharacterBody2D.move = true
	$Timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	$Timer.stop()
	$cake2.visible = true
	if $CharacterBody2D.is_on_floor():
		$CharacterBody2D.move = false
	DialogManager.start_dialog(Vector2.ZERO, cake1)
	await DialogManager.dialogue_ended
	$AnimationPlayer.play("fade out")
	
	


func _on_timer_timeout() -> void:
	$AnimationPlayer.play("light")
	$AudioStreamPlayer2D.play()
	
