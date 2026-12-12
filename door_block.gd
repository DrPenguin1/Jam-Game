extends StaticBody2D

func open() -> void:
	# Disable collision so the player can walk through
	$CollisionShape2D.set_deferred("disabled", true)
	$AnimatedSprite2D.play("DoorUp")

func close() -> void:
	$CollisionShape2D.set_deferred("disabled", false)
	$Sprite2D.modulate.a = 1.0
