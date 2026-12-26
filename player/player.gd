extends CharacterBody2D

signal health_changed(current, maximum)
signal xp_changed(current, needed)
signal leveled_up(new_level)
signal died

@export var speed := 200.0
@export var max_health := 100.0
@export var arena_size := 2500.0

var level := 1
var xp := 0
var xp_needed := 5

@onready var health := max_health
@onready var weapon = $Weapon
@onready var hurt_box = $HurtBox
@onready var pickup_area = $PickupArea


func _ready():
	pickup_area.area_entered.connect(_on_gem_nearby)


func _physics_process(delta):
	# works for WASD, arrow keys and controller
	velocity = Input.get_vector("move_left", "move_right", "move_up", "move_down") * speed
	move_and_slide()
	# stay inside the arena
	position = position.clampf(-arena_size, arena_size)

	# every enemy that touches us hurts a bit each frame
	for enemy in hurt_box.get_overlapping_bodies():
		take_damage(enemy.damage * delta)


func take_damage(amount):
	if health <= 0:
		return   # already dead
	health -= amount
	health_changed.emit(health, max_health)
	if health <= 0:
		died.emit()


func add_xp(amount):
	if health <= 0:
		return   # no level up after dying
	xp += amount
	if xp >= xp_needed:
		xp -= xp_needed
		level += 1
		xp_needed = level * 5
		GameState.level = level
		leveled_up.emit(level)
	xp_changed.emit(xp, xp_needed)


func _on_gem_nearby(gem):
	gem.target = self   # the gem flies to us now


func apply_upgrade(id):
	match id:
		"damage":
			weapon.damage *= 1.25
		"fire_rate":
			weapon.shoot_timer.wait_time *= 0.8
		"multishot":
			weapon.bullet_count += 1
		"speed":
			speed *= 1.1
		"max_health":
			max_health += 20
			health += 20
		"heal":
			health = max_health
		"magnet":
			pickup_area.scale *= 1.3
	health_changed.emit(health, max_health)
