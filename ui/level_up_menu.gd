extends CanvasLayer

# id for the code : text on the button
const UPGRADES = {
	"damage": "+25% damage",
	"fire_rate": "Shoot 20% faster",
	"multishot": "+1 bullet",
	"speed": "+10% move speed",
	"max_health": "+20 max health",
	"heal": "Heal to full",
	"magnet": "+30% pickup range",
}

var choices := []

@onready var buttons := [$Center/Box/Option1, $Center/Box/Option2, $Center/Box/Option3]


func _ready():
	hide()
	for i in 3:
		buttons[i].pressed.connect(_on_option_pressed.bind(i))


func open(_new_level):
	# shuffle all upgrades, the first 3 go on the buttons
	choices = UPGRADES.keys()
	choices.shuffle()
	for i in 3:
		buttons[i].text = UPGRADES[choices[i]]
	show()
	get_tree().paused = true
	buttons[0].grab_focus()   # so keyboard and controller work too


func _on_option_pressed(i):
	get_tree().get_first_node_in_group("player").apply_upgrade(choices[i])
	hide()
	get_tree().paused = false
