extends Camera2D

@export var player: CharacterBody2D
@export var lead_distance := 40.0
@export var smooth_speed := 5
@onready var pause_menu: Control = $PauseMenu
var paused = false

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		return
	var lead = clampf(player.velocity.x, -150.0, 150.0) / 150.0 * lead_distance
	var target := player.global_position + Vector2(lead, 0.0)
	global_position = global_position.lerp(target, 1.0 - exp(-smooth_speed * delta))

func _process(_delta):
	if Input.is_action_just_pressed("pause"):
		pauseMenu()
		
func pauseMenu():
	if paused:
		pause_menu.hide()
		Engine.time_scale = 1
	else:
		pause_menu.show()
		Engine.time_scale = 0
		
	paused = !paused
