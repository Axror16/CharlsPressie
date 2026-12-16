extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

var current_line := 0

var dialogue = [
	{
		"name": "You",
		"text": "God its bright for christmas... almost like its not a picture taken in winter..."
	},
	{
		"name": "You",
		"text": "Theres some lovely birds out tho!! (the winged kind)"
	},
	{
		"name": "You",
		"text": "Really do wonder where he couldve gotten too..."
	},
	{
		"name": "You",
		"text": "I think I'll shout his name"
	},
	{
		"name": "You",
		"text": "babbyyy"
	},
	{
		"name": "The Wind",
		"text": "..."
	},
	{
		"name": "You",
		"text": "BABBBBBBBBBBBBBBBBBBBBYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY"
	},
	{
		"name": "The Wind",
		"text": "*The wind whistles past, Alex isn't here...*"
	},
	{
		"name": "You",
		"text": "Well... that was fucking useless."
	},
	{
		"name": "The Wind",
		"text": "*Perhaps you should check the time...*"
	},
	{
		"name": "You",
		"text": "Its 4pm, what would that mean"
	},
	{
		"name": "You",
		"text": "Its 4pm, what would that mean"
	},
	{
		"name": "The Wind",
		"text": "*Maybe he's just finishing work....*"
	},
	{
		"name": "You",
		"text": "OHHHHHHHHHHHH (Welshly)"
	},
	{
		"name": "You",
		"text": "Maybe he's back home!!!"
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
			"text": "Head back to the flat :D",
			"scene": "res://Scenes/Locations/flat_with_alex_scene.tscn"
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
