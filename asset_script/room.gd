extends Node2D

var opening: Array[Dictionary] = [
	{"text": "Oh Great Seven... I'm hungry after studying late into the night.", "emotion": "sad"},
	{"text": " I think I'll grab something to eat in the kitchen.", "emotion": "sad"},
	{"text": "But what if Mother finds out? She'll be really mad", "emotion": "caution"},
	{"text": "Well- at least mother can’t know... I’ll be very quiet", "emotion": "normal"},
	{"text": "Oh well! Of to the kitchen we go~", "emotion": "happy"},
]

var closing: Array[Dictionary] = [
	{"text": "Hm...?", "emotion": "caution"},
	{"text": "Did I just hear a piano sounds?", "emotion": "caution"},
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Sound.play_bgm(preload("res://asset/audio/bgm.mp3"))
	$AnimationPlayer.play("fade_in")
	await $AnimationPlayer.animation_finished
	$CharacterBody2D.move = false
	DialogManager.start_dialog(Vector2(-1920,0), opening)
	await DialogManager.dialogue_ended
	$CharacterBody2D.move = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_static_body_2d_body_entered(body: CharacterBody2D) -> void:
	$CharacterBody2D.damage()
	print("kena")
	$CharacterBody2D/CanvasLayer/Control.decrease()
	
	if GlobalScript.health == 0:
		await get_tree().create_timer(1).timeout
		fade_out()
		get_tree().change_scene_to_file("res://asset_scene/room.tscn")
	
func fade_out():
	$"fade in out".visible = true
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	


func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	$CharacterBody2D.move = false
	DialogManager.start_dialog(Vector2.ZERO, closing)
	await DialogManager.dialogue_ended
	fade_out()
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://asset_scene/hall.tscn")
	
