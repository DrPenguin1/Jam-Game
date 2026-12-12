extends Area2D

signal button_pressed

@export var stay_pressed: bool = true
var is_pressed: bool = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not is_pressed:
		is_pressed = true
		$AnimatedSprite2D.play("Pressed")
		button_pressed.emit()
