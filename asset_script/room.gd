extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimationPlayer.play("fade_in")
	await $AnimationPlayer.animation_finished


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_static_body_2d_body_entered(body: CharacterBody2D) -> void:
	$CharacterBody2D.damage()
	print("kena")
	$CharacterBody2D/CanvasLayer/Control.decrease()
	
	if $CharacterBody2D/CanvasLayer/Control.health == 0:
		await get_tree().create_timer(1).timeout
		fade_out()
		get_tree().change_scene_to_file("res://asset_scene/room.tscn")
	
func fade_out():
	$"fade in out".visible = true
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	


func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	fade_out()
	await $AnimationPlayer.animation_finished
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://asset_scene/hall.tscn")
	
