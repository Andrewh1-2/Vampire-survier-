extends Area2D

var  traveld_distance = 0 

func _physics_process(delta):
	const SPEED = 1000
	const RANGE = 1200
	
	var direction = Vector2.RIGHT.rotated(rotation)
	position+= direction * SPEED * delta 
	
	traveld_distance += SPEED * delta 
	if traveld_distance > RANGE:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("take_damage"):
		body.take_damage( )
