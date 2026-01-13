extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $Animated_Sprite2D

const SPEED = 130.0
const JUMP_VELOCITY = -300.0
const DASH_SPEED = 290.0
var dashing = false
var can_dash = true


var gravity = ProjectSettings.get_setting('physics/2d/default_gravity')

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	#gets input direction: 1, -1. 0
	var direction := Input.get_axis("move_left", "move_right")
	
	# dash
	if Input.is_action_just_pressed('dash') and is_on_floor() and can_dash:
		dashing = true
		can_dash = false
		$dash_timer.start()
		$can_dash_timer.start()

	#Flips the sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
	
	# applies movement
	if direction:
		if dashing:
			velocity.x = direction * DASH_SPEED
		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Play Animation
	if is_on_floor():
		if direction == 0:
			animated_sprite.play('idle')
		else:
			animated_sprite.play('run')
	else:
		animated_sprite.play('jump')
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	dashing = false

func _on_can_dash_timer_timeout() -> void:
	can_dash = true
