extends Area2D

@onready var player_scene = preload("res://Shadow-Swap/Scenes/player.tscn")
var current_player = null
@export var speed = 100
@export var direction = -1 # -1 = left, 1 = right

@onready var ray = $RayCast2D
func _process(delta):
	modulate = Color(0, 0, 0.5)
	position.x += direction * speed * delta

	# Turn around if no ground or hitting wall

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body is CharacterBody2D:
		print("Player touched enemy and died.")
		body.queue_free()  # remove player

		# Spawn new player in main scene — NOT inside this enemy node
		current_player = player_scene.instantiate()
		current_player.global_position = Vector2(-59, -25)

		# Add to main scene root (your level)
		get_tree().current_scene.add_child(current_player)
	if body is StaticBody2D:
		direction *= -1
		scale.x = -scale.x
#
