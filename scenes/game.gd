extends Node2D

@onready var player = $Player
@onready var level_up_menu = $LevelUpMenu


func _ready():
	GameState.reset()
	player.died.connect(_on_player_died)
	player.leveled_up.connect(level_up_menu.open)


func _process(delta):
	GameState.time_survived += delta


func _on_player_died():
	# until Person B's game-over screen exists, just restart the round
	# deferred = switch after the physics step, not in the middle of it
	if ResourceLoader.exists("res://scenes/game_over.tscn"):
		get_tree().change_scene_to_file.call_deferred("res://scenes/game_over.tscn")
	else:
		get_tree().reload_current_scene.call_deferred()
