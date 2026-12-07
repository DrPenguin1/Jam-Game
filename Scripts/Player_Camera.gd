extends Camera2D

@export var player: CharacterBody2D
@export var lead_distance := 40.0
@export var smooth_speed := 5

func _physics_process(delta: float) -> void:
	if not is_instance_valid(player):
		return
	var lead = clampf(player.velocity.x, -150.0, 150.0) / 150.0 * lead_distance
	var target := player.global_position + Vector2(lead, 0.0)
	global_position = global_position.lerp(target, 1.0 - exp(-smooth_speed * delta))
