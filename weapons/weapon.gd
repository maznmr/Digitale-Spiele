extends Node2D

const BULLET = preload("res://weapons/bullet.tscn")

@export var damage := 10.0
@export var bullet_count := 1
@export var attack_range := 550.0

@onready var shoot_timer = $ShootTimer


func _ready():
	shoot_timer.timeout.connect(shoot)


func shoot():
	var target = find_nearest_enemy()
	if target == null:
		return
	var aim = global_position.direction_to(target.global_position)
	for i in bullet_count:
		var bullet = BULLET.instantiate()
		bullet.position = global_position
		# more than one bullet: spread them like a small fan
		bullet.direction = aim.rotated((i - (bullet_count - 1) / 2.0) * 0.1)
		bullet.damage = damage
		get_tree().current_scene.add_child(bullet)


func find_nearest_enemy():
	var nearest = null
	var nearest_distance = attack_range
	for enemy in get_tree().get_nodes_in_group("enemies"):
		var distance = global_position.distance_to(enemy.global_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = enemy
	return nearest
