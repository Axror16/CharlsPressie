extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

@onready var left_character = $LeftCharacter

var current_line := 0

var dialogue = [
	{
		"name":"Furry",
		"text":"Haiiiiiiiiiiiii :3"
	},
	{
		"name":"You",
		"text":"Jesus fucking christ."
	},
	{
		"name":"You",
		"text":"In public??"
	},
	{
		"name":"Furry",
		"text":"Yepppp :P mewwww ^.^"
	},
	{
		"name":"You",
		"text":"I'm looking for my boyfriend... can you help??"
	},
	{
		"name":"Furry",
		"text":"Sure can!! :D Lemme sniff him out!!"
	},
	{
		"name":"Furry",
		"text":"Do you have anything that smells like him?"
	},
	{
		"name":"You",
		"text":"I do..."
	},
	{
		"name":"You",
		"text":"He's called Marshall... please dont do anything weird..."
	},
	{
		"name":"Furry",
		"text":"He IS really hot... but ill just sniff him, nya~~!"
	},
	{
		"name":"Marshall",
		"text":"FUCKING SAVE ME!!!!!!!!!!!!!!!"
	},
	{
		"name":"Furry",
		"text":"Shut up you ;)"
	},
	{
		"name":"Furry",
		"text":"He's down the Nothe, I can smell it clear as day Rawrrrr XD"
	},
	{
		"name":"You",
		"text":"KYS fat neek."
	}
]

func _ready():
	name_label.text = "You"
	left_character.hide()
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
	
	if line["text"].contains("Marshall"):
		left_character.show()
	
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
