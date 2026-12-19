extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -1000.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var facing_right := false   # arah hadap
var in_duck := false        # diubah oleh zona

func damage():
	var mat = $Sprite2D.material
	mat.set_shader_parameter("flash_amount", 1.0)
	var tween = create_tween()
	tween.tween_property(mat, "shader_parameter/flash_amount", 0.0, 0.2)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		var speed = SPEED if is_on_floor() else 550.0
		velocity.x = direction * speed
		facing_right = direction > 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Sprite aslimu menghadap kiri, jadi flip_h = true saat menghadap kanan
	$Sprite2D.flip_h = facing_right

	move_and_slide()
	update_animation()

func update_animation():
	var anim := "idle"
	if not is_on_floor():
		anim = "jump"
	elif in_duck and velocity.x == 0:
		anim = "duck"
	elif velocity.x != 0:
		anim = "walk"
	$AnimationPlayer.play(anim)
