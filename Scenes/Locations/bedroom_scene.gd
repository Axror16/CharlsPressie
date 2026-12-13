extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

var current_line := 0

var dialogue = [
	"Ugh... I didnt sleep at all last night",
	"",
	"Why is it so bright?",
	"",
	"...",
	"WHERES ALEX????!!!!!!!!!!",
	"SHIT!!!!!!!!!!!!",
	"He didnt even make the bed????",
	"I'll have to go looking for him...",
	"But where to look?"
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
	dialogue_text.text = dialogue[current_line]


func show_internal_choices():
	show_choices([
		{
			"text": "Check the Kitchen",
			"scene": "res://Scenes/Locations/kitchen_scene.tscn"
		},
		{
			"text": "Check the Bathroom",
			"scene": "res://Scenes/Locations/bathroom_scene.tscn"
		}
	])
	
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
