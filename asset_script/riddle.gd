extends CharacterBody2D


const SPEED = 400.0
const JUMP_VELOCITY = -1000.0
var last

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func damage():
	var mat = $Sprite2D.material
	mat.set_shader_parameter("flash_amount", 1.0)
	var tween = create_tween()
	tween.tween_property(mat, "shader_parameter/flash_amount", 0.0, 0.2)
	return
	
func duck():
	$AnimationPlayer.play("duck")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
		if last == "l":
			$Sprite2D.flip_h = true
		$AnimationPlayer.play("jump")
		
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if direction > 0:
			$Sprite2D.flip_h = true
			last = "r"
		else:
			$Sprite2D.flip_h = false
			last = "l"
			
		if not is_on_floor():
			velocity.x = direction * 550
			$AnimationPlayer.play("jump")
		else:
			$AnimationPlayer.play("walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if last == "r":
			$Sprite2D.flip_h = true
		else:
			$Sprite2D.flip_h = false
		if is_on_floor():
			$AnimationPlayer.play("idle")
		
	move_and_slide()
