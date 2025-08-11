extends Area2D

@onready var player_scene = preload("res://Shadow-Swap/Scenes/player.tscn")
var current_player = null
@export var speed = 100
@export var direction = 1 # -1 = left, 1 = right

@onready var ray = $RayCast2D
func _process(delta):
	# Move enemy left/right
	position.x += direction * speed * delta

	# Turn around if no ground or hitting wall
	if not ray.is_colliding():
		direction *= -1
		scale.x = -scale.x  # flip sprite horizontally

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body is CharacterBody2D:
		if body.is_shadow:
			print("Enemy defeated by shadow!")
			$CollisionShape2D.call_deferred("set_disabled", true)
			call_deferred("queue_free")  # enemy dies
		else:
			print("Player touched enemy and died.")
			body.queue_free()  # remove player

			# Spawn new player in main scene — NOT inside this enemy node
			current_player = player_scene.instantiate()
			current_player.global_position = Vector2(-59, -25)

			# Add to main scene root (your level)
			get_tree().current_scene.add_child(current_player)
