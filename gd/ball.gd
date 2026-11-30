class_name Ball

extends CharacterBody2D

@export_range(50.0, 1000.0, 10.0) var speed: float = 400.0


# Serve the ball
func serve(spawn_position: Vector2, to_right: bool) -> void:
	position = spawn_position
	velocity = Vector2(speed if to_right else -speed, randf_range(-150.0, 150.0))


func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
