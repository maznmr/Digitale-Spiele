extends Area2D

var value := 1
var target = null   # the player sets this when we are close
var speed := 0.0


func _physics_process(delta):
	if target == null:
		return
	# fly to the player, faster and faster
	speed += 1500 * delta
	position = position.move_toward(target.position, speed * delta)
	if position.distance_to(target.position) < 10:
		target.add_xp(value)
		queue_free()
