extends Node2D

var wait = 9
var inside = false
@onready var player = $CharacterBody2D
var show = 0

var opening: Array[Dictionary] = [
	{"text": "It is a piano tune... Who could’ve played at his hour?", "emotion": "caution"},
	{"text": "... To be honest, I’m most afraid of walking through this hall", "emotion": "normal"},
	{"text": "All the photos of my mom hanging on the walls feel like they’re watching my every move.", "emotion": "caution"},
	{"text": "It feels like I have to hide so those photos won’t notice me.", "emotion": "caution"},
	{"text": "I guess I really have to be careful here", "emotion": "normal"},
	{"text": "One wrong step and Im done.", "emotion": "normal"},
	
]

var mid: Array[Dictionary] = [
	{"text": "Whop- Not now...", "emotion": "caution"},
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Sound.fade_in()
	$AnimationPlayer.play("fade in")
	$background/normal.visible = true
	$CharacterBody2D.move = false
	DialogManager.start_dialog(Vector2(-1920, 0), opening)
	await DialogManager.dialogue_ended
	$CharacterBody2D.move = true
	$Timer.start()


	# tulis kejadian yang diinginkan di sini
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player.in_duck = true
		inside = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player.in_duck = false
		inside = false


func _on_timer_timeout() -> void:
	show += 1
	$AudioStreamPlayer2D.play()
	Sound.fade_out()
	await get_tree().create_timer(3.0).timeout
	$background/AnimationPlayer.play("move")
	if not inside:
		$CharacterBody2D.move = false
		await get_tree().create_timer(1).timeout
		fade_out()
		$CharacterBody2D/CanvasLayer/Control.decrease()
		if $CharacterBody2D/CanvasLayer/Control.health == 0:
			get_tree().change_scene_to_file("res://asset_scene/room.tscn")
		else:
			$CharacterBody2D.position = Vector2(-1767.0,748.0)
			$AnimationPlayer.play("fade in")
			$CharacterBody2D.move = true
			
			$Timer.wait_time = 9
	#if show == 1 and $CharacterBody2D.global_position.x >= 0:
		#DialogManager.start_dialog(Vector2($CharacterBody2D.global_position.x - 1000, 0), mid)
	#elif show == 1 and not inside:
		#DialogManager.start_dialog(Vector2(-1920, 0), mid)
	#elif show == 1:
		#DialogManager.start_dialog(Vector2($CharacterBody2D.global_position.x - 850, 0), mid)
	
	await DialogManager.dialogue_ended
	await $background/AnimationPlayer.animation_finished
	Sound.play_bgm(preload("res://asset/audio/bgm.mp3"))
	$Timer.wait_time = wait -1

func fade_out():
	$fade.visible = true
	$AnimationPlayer.play("fade out")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout

func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	$background/AnimationPlayer.stop()
	$Timer.stop()
	$AudioStreamPlayer2D.stop()
	fade_out()
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://asset_scene/kitchen.tscn")
	
