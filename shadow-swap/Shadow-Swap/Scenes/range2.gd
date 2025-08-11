extends Area2D

var is_far = true

func _on_body_entered(body):
	is_far = false
	print("close")

func _on_body_exited(body):
	is_far = true
	print("far")
