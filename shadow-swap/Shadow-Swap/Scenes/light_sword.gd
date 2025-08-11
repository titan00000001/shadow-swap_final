extends Area2D

@export var speed = 200
var direction = Vector2.ZERO

func _process(delta):
	position += direction * speed * delta

func _on_body_entered(body):
	if body.name == "Player":
		body.emit_signal("died")
		queue_free()
