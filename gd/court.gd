extends Node2D

@export var ball: Ball
@export var ball_spawn: Marker2D


func _ready() -> void:
	ball.serve(ball_spawn.position, randf() < 0.5)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
