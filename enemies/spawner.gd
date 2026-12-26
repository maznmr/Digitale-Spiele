extends Node2D

const BASIC = preload("res://enemies/enemy.tscn")

@export var spawn_distance := 800.0   # just outside the screen

@onready var spawn_timer: Timer = $SpawnTimer
@onready var player = get_tree().get_first_node_in_group("player")


func _ready():
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)


func _on_spawn_timer_timeout():
	spawn(BASIC, randf() * TAU)


func spawn(scene: PackedScene, angle: float) -> Node2D:
	# a point on a circle around the player
	var enemy = scene.instantiate()
	enemy.position = player.global_position + Vector2.RIGHT.rotated(angle) * spawn_distance
	get_parent().add_child(enemy)
	return enemy
