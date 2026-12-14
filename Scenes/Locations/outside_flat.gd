extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

@onready var background = $Background

var current_line := 0

var backgrounds = {
	"road_1": preload("res://Assets/BackGrounds/OutsideFlat1.JPG"),
	"road_2": preload("res://Assets/BackGrounds/OutsideFlat2.JPG"),
	"road_3": preload("res://Assets/BackGrounds/OutsideFlat3.JPG")
}

var dialogue = [
	{
		"name":"You",
		"text":"",
		"background":"road_1"
	},
	{
		"name":"You",
		"text":"Bloody love Weymouth me."
	},
	{
		"name":"You",
		"text":"Better walk into town."
	},
	{
		"name":"You",
		"text":"Gonna enjoy looking at the wildlife."
	},
	{
		"name":"You",
		"text":"",
		"background":"road_2"
	},
	{
		"name":"You",
		"text":"Bit of a walk this."
	},
	{
		"name":"You",
		"text":"Hopefully somebody has seen Alex..."
	},
	{
		"name":"You",
		"text":"I'll just keep trekking :(."
	},
	{
		"name":"You",
		"text":"",
		"background":"road_3"
	},
	{
		"name":"You",
		"text":"OHHH I remember this",
	},
	{
		"name":"You",
		"text":"We went out with Alex's mum!!! and paul.",
	},
	{
		"name":"You",
		"text":"Maybe I should ask someone here if they've seen Alex.",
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

	if line.has("background"):
		background.texture = backgrounds[line["background"]]

	
func show_external_choices():
	show_choices([
		{
			"text": "Ask a spoons geezer",
			"scene": "res://Scenes/Locations/wetherspoons_scene.tscn"
		},
		{
			"text": "Ask a local furry",
			"scene": "res://Scenes/Locations/furry_scene.tscn"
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
