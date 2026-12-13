extends Node2D

const SPEED = 60
var direction = 1 

@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var ray_cast_2d_2: RayCast2D = $RayCast2D2
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _process(delta):
	if ray_cast_2d.is_colliding():
		direction = -1
		animated_sprite.flip_h=true
		
	if ray_cast_2d_2.is_colliding():
		direction = 1
		animated_sprite.flip_h=false
	position.x +=direction*SPEED*delta
