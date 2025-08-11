extends Area2D

@onready var player_scene = preload("res://Shadow-Swap/Scenes/player.tscn")
var current_player = null

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body is CharacterBody2D:
		print("Player left boundary — respawning...")

		# Remove old player
		body.queue_free()

		# Create and position new player
		current_player = player_scene.instantiate()
		current_player.global_position = Vector2(-59, -25)

		# Add to main scene, not as a child of this boundary
		get_tree().current_scene.add_child(current_player)
