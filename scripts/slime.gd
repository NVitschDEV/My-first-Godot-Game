extends Node2D

@onready var ray_cast_2_dright: RayCast2D = $RayCast2Dright
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var ray_cast_2_dleft: RayCast2D = $RayCast2Dleft

const SPEED = 60

var direction = 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if ray_cast_2_dright.is_colliding():
		direction = -1
		animated_sprite_2d.flip_h = true
	if ray_cast_2_dleft.is_colliding():
		direction = 1
		animated_sprite_2d.flip_h = false
	position.x += direction * SPEED * delta
