extends Area2D



func _on_body_entered(body: Node2D) -> void:
	
	if body.name == "player":
		body.respawn()

# la zone de la killzone ne fonctionne pas
