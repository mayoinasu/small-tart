extends Node2D

var wait = 7
var inside = false
@onready var player = $CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("fade in")
	$background/normal.visible = true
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
	$AudioStreamPlayer2D.play()
	await get_tree().create_timer(3.0).timeout
	$background/AnimationPlayer.play("move")
	if not inside:
		$CharacterBody2D.move = false
		await get_tree().create_timer(1).timeout
		fade_out()
		$CharacterBody2D/CanvasLayer/Control.decrease()
		await $background/AnimationPlayer.animation_finished
		if $CharacterBody2D/CanvasLayer/Control.health == 0:
			get_tree().change_scene_to_file("res://asset_scene/room.tscn")
		else:
			$CharacterBody2D.position = Vector2(-1767.0,748.0)
			$AnimationPlayer.play("fade in")
			$CharacterBody2D.move = true
			
			$Timer.wait_time = 9
			
	
	$Timer.wait_time = wait -1

func fade_out():
	$fade.visible = true
	$AnimationPlayer.play("fade out")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout

func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	fade_out()
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
