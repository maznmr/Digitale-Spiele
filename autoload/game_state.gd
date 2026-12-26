extends Node

# stats of the current round, every scene can read them
var time_survived := 0.0
var kills := 0
var level := 1
var won := false


func reset():
	time_survived = 0.0
	kills = 0
	level = 1
	won = false


# turns 125.3 seconds into "02:05"
func get_time_text() -> String:
	var seconds := int(time_survived)
	return "%02d:%02d" % [floori(seconds / 60.0), seconds % 60]
