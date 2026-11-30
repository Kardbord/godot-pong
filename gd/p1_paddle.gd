class_name Player1Paddle
extends CharacterBody2D

@export_range(50.0, 1000.0, 10.0) var speed: float = 400.0


func _physics_process(_delta: float) -> void:
	var axis: float = Input.get_axis("p1_up", "p1_down")
	velocity = Vector2(0, axis * speed)
	move_and_slide()
