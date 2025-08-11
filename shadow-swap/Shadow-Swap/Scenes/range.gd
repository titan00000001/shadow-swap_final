extends Area2D

var range = true

func _on_body_entered(body):
	range = false
	print("close")
func _on_body_exited(body):
	range = true
	print("far")
