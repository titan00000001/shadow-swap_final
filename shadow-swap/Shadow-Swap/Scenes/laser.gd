extends Area2D

@onready var timer = $AttackTimer
@onready var zone = $TriggerZone
@onready var ranged_scene = preload("res://Shadow-Swap/Scenes/Laser_light.tscn")
@onready var melee = preload("res://Shadow-Swap/Scenes/light_sword.tscn")
var attack = null

func _on_body_entered(body):
	timer.start()
	print("canon fire")

func _on_attack_timer_timeout():
	if zone.is_far:
		attack = ranged_scene.instantiate()
		attack.global_position = Vector2(-59, -25)

			# Add to main scene root (your level)
		get_tree().current_scene.add_child(attack)
	else:
		attack = melee.instantiate()
		attack.global_position = Vector2(-59, -25)

			# Add to main scene root (your level)
		get_tree().current_scene.add_child(attack)
		
