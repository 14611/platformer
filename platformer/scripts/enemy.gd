extends Node2D

var SPEED = 50

func _process(delta: float) -> void:
	position.x += SPEED * delta
	
	if $RayCast2D.is_colliding():
		SPEED *= -1
		$AnimatedSprite2D.flip_h = not $AnimatedSprite2D.flip_h
		$RayCast2D.rotate(PI)
		$RayCast2D.force_raycast_update()
		
