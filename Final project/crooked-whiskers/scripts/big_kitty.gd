extends CharacterBody2D

const SPEED = 120.0
const JUMP_VELOCITY = -200.0
const PUSH_FORCE = 1100

@onready var big_kitty_sprite: AnimatedSprite2D = $AnimatedSprite2D


#gravity and jumping
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("big_kitty_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY


#get the direction input -1, 0, 1
	var direction := Input.get_axis("big_kitty_left", "big_kitty_right")
	#flip the sprite
	if direction > 0:
		big_kitty_sprite.flip_h = false
	elif direction < 0:
		big_kitty_sprite.flip_h = true
	
	#animations
	if is_on_floor():
		if direction == 0:
			big_kitty_sprite.play("idle")
		else:
			big_kitty_sprite.play("run")
	else:
		big_kitty_sprite.play("jump")
		
	
	#apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	for i in get_slide_collision_count():
		var c = get_slide_collision(i)
		if c.get_collider() is RigidBody2D:
			c.get_collider().apply_central_force(-c.get_normal() * PUSH_FORCE)
