extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var floor_ray_cast: RayCast2D = $FloorRayCast


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const DASH_SPEED = 700.0
var dashing = false
var can_dash = true

const DIVE_SPEED = 500.0
var diving = false
var dive_again = true

# glisse ne fonctionne pas
var acceleration = 0.01
var slideValue = 0.01
var fullstopValue = 15

func respawn():
	
	self.global_position = Vector2(-371.0, -56.0)


func _physics_process(delta: float) -> void:
	
	if velocity.x > 1 or velocity.y < -1:
		animated_sprite_2d.animation = "run"
	elif diving:
		animated_sprite_2d.animation = "dive"
	else:
		animated_sprite_2d.animation = "idle"
	
	# gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	# dash
	if Input.is_action_just_pressed("dash") and can_dash:
		dashing = true
		$dashtime.start()
		$dashagain.start()
		
	# plonge
	if Input.is_action_just_pressed("dive") and dive_again:
		diving = true
		$Node/divetime.start()
		$Node/diveagain.start()
	
	# movement
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if dashing:
			velocity.x = direction * DASH_SPEED 
		elif diving:
			velocity.x = direction * DIVE_SPEED 
		else:
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
# glisse ne fonctionne pas
	if _is_on_ice():
		_movement_on_ice(direction)
	else:
		_normal_movement(direction)

	move_and_slide()


	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true

# dash timers
func _on_dashtime_timeout() -> void:
	dashing = false

func _on_dashagain_timeout() -> void:
	can_dash = true


# dive timers
func _on_divetime_timeout() -> void:
	diving = false

func _on_diveagain_timeout() -> void:
	dive_again = true 

# glisse ne fonctionne pas
func _is_on_ice():
	var collider = floor_ray_cast.get_collider()
	
	if not collider: return false
	
	return collider.name == "slime"
	
func _movement_on_ice(direction):
	if direction:
		velocity.x = lerp(velocity.x, direction * SPEED, acceleration)
	else:
		velocity.x = lerp(velocity.x, 0.0, slideValue)
		
		if velocity.x < fullstopValue and velocity.x > -fullstopValue:
			velocity.x = 0
	
func _normal_movement(direction):
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
