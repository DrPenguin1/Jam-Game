extends CharacterBody2D

const SPEED = 400
const JUMP_VELOCITY = -550.0
const ACCELERATION = 600.0
const DECELERATION = 800.0
var MAX_AIR_JUMPS = 1
var GRAV_SWITCHES = 1

@export var level_index: int = 1
@onready var sfx_jump: AudioStreamPlayer = $sfx_jump



var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var jump_gravity = JUMP_VELOCITY

var coyote_timer = 0.0
const COYOTE_TIME_THRESHOLD = 0.25

var jump_buffer_timer = 0.0
const JUMP_BUFFER_TIME_THRESHOLD = 0.1
var available_air_jumps = MAX_AIR_JUMPS
var available_gravity_switches = GRAV_SWITCHES

func _ready() -> void:
	var level = get_tree().current_scene
	var file = level.scene_file_path         
	var fname = file.get_file().get_basename()
	var index := int(fname.replace("Level", ""))
	print("file = ", file, "  idx = ", index)

	match index:
		1:
			MAX_AIR_JUMPS = 1
			GRAV_SWITCHES = 1
		2:
			MAX_AIR_JUMPS = 1
			GRAV_SWITCHES = 0
			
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
		if is_on_floor():
			sfx_jump.play()
		
	if jump_buffer_timer > 0:
		if is_on_floor() or coyote_timer > 0:
			velocity.y = jump_gravity
			jump_buffer_timer = 0
			coyote_timer = 0
		elif available_air_jumps > 0: 
			velocity.y = jump_gravity
			available_air_jumps -= 1
			
	# replenishes jumps and gravity switches when touching floor
	if is_on_floor():
		available_air_jumps = MAX_AIR_JUMPS
		available_gravity_switches = GRAV_SWITCHES
		
	# horizontal input
	var direction = Input.get_axis("move_left", "move_right")
	# acceleration/deceleration
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, ACCELERATION * 2.0 * delta)
		if $Sprite2D:
			$Sprite2D.flip_h = (direction < 0)
	else:
		velocity.x = move_toward(velocity.x, 0, DECELERATION * 2.0 * delta)
			
	move_and_slide()
	
	# Level detector and power and stuff
	
		
	# Gravity Changer
	if Input.is_action_just_pressed("flip_gravity") and available_gravity_switches > 0:
		#if gravity is 1500 (default)
		if gravity > 0:
			gravity *= -1
			jump_gravity *= -1
			up_direction = Vector2.DOWN
			velocity.y += gravity * delta
			await get_tree().create_timer(0.05).timeout
			available_gravity_switches -= 1
		# if gravity is -1500
		else:
			gravity *= -1
			jump_gravity *= -1
			up_direction = Vector2.UP
			velocity.y += gravity * delta
			await get_tree().create_timer(0.05).timeout
			available_gravity_switches -= 1
			
