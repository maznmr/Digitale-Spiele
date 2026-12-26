extends Area2D

@export var speed := 600.0
@export var lifetime := 1.5   # seconds until it disappears

# the weapon sets these two
var direction := Vector2.RIGHT
var damage := 10.0


func _ready():
	body_entered.connect(_on_body_entered)


func _physics_process(delta):
	position += direction * speed * delta
	lifetime -= delta
	if lifetime <= 0:
		queue_free()


func _on_body_entered(enemy):
	if is_queued_for_deletion():
		return   # already hit something, one bullet = one hit
	enemy.take_damage(damage)
	queue_free()
