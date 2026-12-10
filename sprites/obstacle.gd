extends Node2D

var bullet_scene = preload("res://sprites/bullet.tscn")

func fire():
	var bullet = bullet_scene.instantiate()
	bullet.direction = ($Node2D/Marker2D.global_position - global_position).normalized()
	bullet.global_position = $Node2D/Marker2D.global_position
	get_tree().get_root().add_child(bullet)

func _ready():
	$Timer.start(1)

func _on_timer_timeout():
	fire()
	$Timer.start(0.1)
