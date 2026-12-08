extends CharacterBody2D

const SPEED = 500
const JUMP_VELOCITY = -600.0
const ACCELERATION = 600.0
const DECELERATION = 800.0
const MAX_AIR_JUMPS = 1

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var coyote_timer = 0.0
const COYOTE_TIME_THRESHOLD = 0.25

var jump_buffer_timer = 0.0
const JUMP_BUFFER_TIME_THRESHOLD = 0.1

var available_air_jumps = MAX_AIR_JUMPS

func _physics_process(delta: float) -> void:
	# gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		coyote_timer = COYOTE_TIME_THRESHOLD
	# timer updates
	if coyote_timer > 0:
		coyote_timer -= delta
	if jump_buffer_timer > 0:
		jump_buffer_timer -= delta
	# jump input
	if Input.is_action_just_pressed("jump"):
		jump_buffer_timer = JUMP_BUFFER_TIME_THRESHOLD
		
	if jump_buffer_timer > 0:
		if is_on_floor() or coyote_timer > 0:
			velocity.y = JUMP_VELOCITY
			jump_buffer_timer = 0
			coyote_timer = 0
		elif available_air_jumps > 0: 
			velocity.y = JUMP_VELOCITY
			available_air_jumps -= 1
			
	# replenishes jumps when touching floor
	if is_on_floor():
		available_air_jumps = MAX_AIR_JUMPS
		
	# horizontal input
	var direction = Input.get_axis("move_left", "move_right")
	# acceleration/deceleration
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * 2.0 * delta)
		if $AnimatedSprite2D:
			$AnimatedSprite2D.flip_h = (direction > 0)
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERATION * 2.0 * delta)
			
	move_and_slide()
	

@onready var _animated_sprite = $AnimatedSprite2D

func _process(_delta):
	if Input.is_action_pressed("move_right"):
		_animated_sprite.play("run")
	elif Input.is_action_pressed("move_left"):
		_animated_sprite.play("run")
	else:
		_animated_sprite.stop()
		
	if not is_on_floor():
		_animated_sprite.play("jump_animation")
