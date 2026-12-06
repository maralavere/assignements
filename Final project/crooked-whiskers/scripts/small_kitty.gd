extends CharacterBody2D

const SPEED = 120.0
const JUMP_VELOCITY = -280.0
const PUSH_FORCE = 0

@onready var small_kitty_sprite: AnimatedSprite2D = $AnimatedSprite2D


#gravity and jumping
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("small_kitty_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

#get the direction input -1, 0, 1
	var direction := Input.get_axis("small_kitty_left", "small_kitty_right")
	#flip the sprite
	if direction > 0:
		small_kitty_sprite.flip_h = false
	elif direction < 0:
		small_kitty_sprite.flip_h = true
	
	#animations
	if is_on_floor():
		if direction == 0:
			small_kitty_sprite.play("idle")
		else:
			small_kitty_sprite.play("run")
	else:
		small_kitty_sprite.play("jump")
		
	
	#apply movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
