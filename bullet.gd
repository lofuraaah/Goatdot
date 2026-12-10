extends Node2D

var direction = Vector2.RIGHT
var speed = 400

func _process(delta):
	translate(direction.normalized() * speed * delta)


func _on_bullet_body_entered(body: Node2D) -> void:
	queue_free()


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
