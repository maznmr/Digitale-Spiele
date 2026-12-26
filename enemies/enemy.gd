class_name Enemy
extends CharacterBody2D

const GEM = preload("res://pickups/xp_gem.tscn")

@export var speed := 90.0
@export var max_health := 10.0
@export var damage := 10.0   # per second while touching the player
@export var xp_value := 1

@onready var health := max_health
@onready var player = get_tree().get_first_node_in_group("player")


func _physics_process(_delta):
	# walk straight to the player
	velocity = global_position.direction_to(player.global_position) * speed
	move_and_slide()


func take_damage(amount):
	if health <= 0:
		return   # already dead
	health -= amount
	if health <= 0:
		die()
		return
	# short blink so you see the hit
	modulate.a = 0.3
	create_tween().tween_property(self, "modulate:a", 1.0, 0.15)


func die():
	GameState.kills += 1
	# drop a gem where we died
	var gem = GEM.instantiate()
	gem.position = position
	gem.value = xp_value
	# deferred = a moment later, Godot doesn't allow it during a collision
	get_parent().add_child.call_deferred(gem)
	queue_free()
