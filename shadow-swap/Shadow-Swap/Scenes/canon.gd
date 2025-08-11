extends Area2D

var ball = preload("res://Shadow-Swap/Scenes/cannonball.tscn")


# Called when the node enters the scene tree for the first time.
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_summon_timeout():
	var fire = ball.instantiate()
	fire.global_position = self.global_position
	get_tree().current_scene.add_child(fire)
#
