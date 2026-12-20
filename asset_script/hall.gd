extends Node2D

var wait = 7
var inside = false
@onready var player = $CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$background/normal.visible = true
	$Timer.start()


	# tulis kejadian yang diinginkan di sini
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("masuk")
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
		await $background/AnimationPlayer.animation_finished
		get_tree().change_scene_to_file("res://asset_scene/hall.tscn")
	
	$Timer.wait_time = wait -1
