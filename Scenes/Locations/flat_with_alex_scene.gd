extends Control

@onready var name_label = $DialogueBox/NameLabel
@onready var dialogue_text = $DialogueBox/DialogueText

@onready var choice_container = $ChoiceContainer
@onready var choice_button_template = $ChoiceContainer/ChoiceButton

@onready var right_character = $CharacterArea/RightCharacter

@onready var background = $Background

var current_line := 0

var backgrounds = {
	"bathroom_1": preload("res://Assets/BackGrounds/BathroomDoorShut.jpg"),
	"bathroom_2": preload("res://Assets/BackGrounds/BathroomNoLights.jpg"),
	"bathroom_3": preload("res://Assets/BackGrounds/BathroomLightsOn.jpg")
}

var dialogue = [
	{
		"name":"You",
		"text":"... is anyone home",
		"background":"bathroom_1"
	},
	{
		"name":"You",
		"text":"Im a little scared...."
	},
	{
		"name":"You",
		"text":"Maybe I should just... open the door..."
	},
	{
		"name":"You",
		"text":"",
		"background":"bathroom_2"
	},
	{
		"name":"You",
		"text":"Theres.... no one"
	},
	{
		"name":"You",
		"text":"here..."
	},
	{
		"name":"Alex",
		"text":"BOOO",
		"background":"bathroom_3"
	},
	{
		"name":"You",
		"text":"AHHHHHHHHHHHHHHHHHHHHRHGHGHHHHHHHHHHHHHHHHHHH",
	},
	{
		"name":"Alex",
		"text":"hehehehehehe :)",
	},
	{
		"name":"You",
		"text":"HIIIIIIIIIIIIIII BABBYYYYYYYYYYYYYY",
	},
]

func _ready():
	name_label.text = "You"
	right_character.hide()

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
			get_tree().change_scene_to_file("res://Scenes/Locations/ending_love_scene.tscn")


func show_line():
	var line = dialogue[current_line]

	name_label.text = line["name"]
	dialogue_text.text = line["text"]

	if line.has("background"):
		background.texture = backgrounds[line["background"]]
		
		if line["background"] == "bathroom_3":
			right_character.show()
