extends CharacterBody2D

@export var speed = 125
@export var gravity = 900
@export var jump_force = -250
@onready var shadow_time = $ShadowTime
@onready var refresh = $Refresh


var is_shadow = false
var power = true
func _physics_process(delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		if Input.is_action_just_pressed("ui_up"):
			velocity.y = jump_force

	move_and_slide()

	if Input.is_action_just_pressed("ui_down"):
		toggle_shadow()
func toggle_shadow():
	is_shadow = !is_shadow
	if is_shadow and power:
		modulate = Color(0, 0, 0, 0.5) # semi-transparent black
		collision_layer = 2 # turn off collisions
		collision_mask = 2
		shadow_time.start() # start countdown
	else:
		modulate = Color(1, 1, 1) # normal
		collision_layer = 1
		collision_mask = 1
func _on_shadow_time_timeout():
	if is_shadow:
		toggle_shadow() # automatically revert after 3 seconds
		power = false
	refresh.start()
func _on_refresh_timeout():
	power = true
