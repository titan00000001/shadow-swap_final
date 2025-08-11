extends Area2D

var is_far = true
# Called when the node enters the scene tree for the first time.
func _on_body_entered(body):
	is_far = true
	print("far")
func _on_body_exited(body):
	is_far = false
	print("close")
