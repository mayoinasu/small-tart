extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -1000.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var facing_right := false  
var in_duck := false    
var move = true   

func damage():
	var mat = $Sprite2D.material
	mat.set_shader_parameter("flash_amount", 1.0)
	var tween = create_tween()
	tween.tween_property(mat, "shader_parameter/flash_amount", 0.0, 0.2)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("space") and is_on_floor():
		if move:
			$AudioStreamPlayer2D.play()
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	
	if direction:
		var speed = SPEED if is_on_floor() else 550.0
		velocity.x = direction * speed
		facing_right = direction > 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	$Sprite2D.flip_h = facing_right

	if move :
		move_and_slide()
		update_footsteps(delta)
	update_animation()

func update_animation():
	var anim := "idle"
	if move:
		if not is_on_floor():
			anim = "jump"
		elif in_duck and velocity.x == 0:
			anim = "duck"
		elif velocity.x != 0:
			anim = "walk"
	$AnimationPlayer.play(anim)

func update_footsteps(_delta: float):
	var walk = move and is_on_floor() and velocity.x != 0
	if walk and not $walk.playing:
		$walk.play()
	elif not walk and $walk.playing:
		$walk.stop()
