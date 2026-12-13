extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

var current_line := 0

var dialogue = [
	{
		"name":"Luke",
		"text":"What's up tart."
	},
	{
		"name":"You",
		"text":"FFS hi Luke."
	},
	{
		"name":"Luke",
		"text":"Hiiii."
	},
	{
		"name":"You",
		"text":"Wheres my lovely darling boyfriend"
	},
	{
		"name":"Luke",
		"text":"Gay."
	},
	{
		"name":"Luke",
		"text":"I saw him when I got up."
	},
	{
		"name":"Luke",
		"text":"Have u tried opening your eyes."
	},
	{
		"name":"You",
		"text":"Yep cheers mate kys."
	},
	{
		"name":"You",
		"text":"Guess I'll just go look for him then."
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
		elif !StoryManager.bedroom_visited_internal:
			show_internal_choices()
		else:
			show_external_choices()


func show_line():
	var line = dialogue[current_line]
	
	name_label.text = line["name"]
	dialogue_text.text = line["text"]
	


func show_internal_choices():
	show_choices([
		{
			"text": "Check the Bathroom",
			"scene": "res://Scenes/Locations/bathroom_scene.tscn"
		}
	])
	StoryManager.bedroom_visited_internal = true
	
func show_external_choices():
	show_choices([
		{
			"text": "better check outside",
			"scene": "res://Scenes/Locations/outside_scene.tscn"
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
