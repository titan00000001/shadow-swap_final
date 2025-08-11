extends StaticBody2D


@onready var player_scene = preload("res://Shadow-Swap/Scenes/player.tscn")
var current_player = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _on_body_entered(body):
	if body is CharacterBody2D:
		body.queue_free()  # remove player

			# Spawn new player in main scene — NOT inside this enemy node
		current_player = player_scene.instantiate()
		current_player.global_position = Vector2(-59, -25)

			# Add to main scene root (your level)
		get_tree().current_scene.add_child(current_player)
	if body is StaticBody2D:
		body.queue_free()
