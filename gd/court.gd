extends Node2D

@export var ball: Ball
@export var ball_spawn: Marker2D
@export var p1_goal: Area2D
@export var p2_goal: Area2D


func _ready() -> void:
	ball.serve(ball_spawn.position, randf() < 0.5)
	p1_goal.body_entered.connect(_on_p2_goal)
	p2_goal.body_entered.connect(_on_p1_goal)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("esc"):
		get_tree().change_scene_to_file("res://scenes/menu.tscn")


func _on_p2_goal(_body: Node2D) -> void:
	ball.serve(ball_spawn.position, false)


func _on_p1_goal(_body: Node2D) -> void:
	ball.serve(ball_spawn.position, true)
