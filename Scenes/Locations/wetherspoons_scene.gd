extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

var current_line := 0

var dialogue = [
	{
		"name":"Geezer",
		"text":"Ayup darlin' sappninnnnn"
	},
	{
		"name":"You",
		"text":"Hello...."
	},
	{
		"name":"Geezer",
		"text":"Want me to plant my face in those spectacular milk cannons of yours?."
	},
	{
		"name":"You",
		"text":"Not in the slightest mate."
	},
	{
		"name":"You",
		"text":"Just looking for my BOYFRIEND."
	},
	{
		"name":"Geezer",
		"text":"Ah. Alex, is it?"
	},
	{
		"name":"You",
		"text":"YES!! how did you know??"
	},
	{
		"name":"Geezer",
		"text":"Coz he's so cool and epic, just assumed darlin."
	},
	{
		"name":"You",
		"text":"Brill, where where is he?"
	},
	{
		"name":"Geezer",
		"text":"He did come by here earlier, but you'll probs want to look down the Nothe"
	},
	{
		"name":"Geezer",
		"text":"So that's a definite no to the motorboat?"
	},
	{
		"name":"You",
		"text":"NO MOTORBOATING HERE!!!"
	},
	{
		"name":"Geezer",
		"text":"shame"
	},
]

func _ready():
	name_label.text = "You"

	choice_container.hide()
	choice_button_template.hide()

	show_line()


func _input(event):
	if choice_container.visible:
		return

	if event.is_action_pressed("ui_accept") \
	or (event is InputEventMouseButton and event.pressed):

		current_line += 1

		if current_line < dialogue.size():
			show_line()
		else:
			show_external_choices()


func show_line():
	var line = dialogue[current_line]
	
	name_label.text = line["name"]
	dialogue_text.text = line["text"]
	
func show_external_choices():
	show_choices([
		{
			"text": "Head to the Nothe",
			"scene": "res://Scenes/Locations/nothe_scene.tscn"
		}
	])


func show_choices(choices):
	choice_container.show()

	for child in choice_container.get_children():
		if child != choice_button_template:
			child.queue_free()

	for choice in choices:

		var button = choice_button_template.duplicate()

		button.visible = true
		button.text = choice["text"]

		button.pressed.connect(
			func():
				get_tree().change_scene_to_file(choice["scene"])
		)

		choice_container.add_child(button)
