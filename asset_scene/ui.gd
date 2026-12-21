extends Control

var health = 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func decrease():
	health -= 1
	
	if health <= 2:
		$gray3. visible = true
	if health <= 1:
		$gray2. visible = true
	if health == 0:
		$gray1. visible = true
		


func _on_pause_pressed() -> void:
	get_tree().paused = not get_tree().paused
	$Sprite2D.visible = true
	


func _on_resume_pressed() -> void:
	get_tree().paused = false
	$Sprite2D.visible = false


func _on_retry_pressed() -> void:
	get_tree().paused = not get_tree().paused
	$Sprite2D2.visible = true
	


func _on_yes_pressed() -> void:
	$Sprite2D2/AnimationPlayer.play("fade out")
	get_tree().paused = false
	await $Sprite2D2/AnimationPlayer.animation_finished
	get_tree().change_scene_to_file("res://asset_scene/room.tscn")


func _on_no_pressed() -> void:
	get_tree().paused = false
	$Sprite2D2.visible = false
