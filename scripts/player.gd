extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var floor_ray_cast: RayCast2D = $FloorRayCast


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const DASH_SPEED = 700.0
var dashing = false
var can_dash = true

func _physics_process(delta: float) -> void:
	
	if velocity.x > 1 or velocity.y < -1:
		animated_sprite_2d.animation = "run"
	else:
		animated_sprite_2d.animation = "idle"
	

	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	#dash
	if Input.is_action_just_pressed("dash") and can_dash:
		dashing = true
		$dashtime.start()
		$dashagain.start()
	
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if dashing:
			velocity.x = direction * DASH_SPEED 
		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true


func _on_dashtime_timeout() -> void:
	dashing = false


func _on_dashagain_timeout() -> void:
	can_dash = true
