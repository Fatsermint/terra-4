extends Control


@onready var label: Label = $Label
var textsShown = 0
var properties
var scene
func _ready() -> void:
	showNextText()

func showNextText():
	properties = GlobalScript.getSceneProperties()
	scene = properties[0]
	if textsShown+1> texts[scene].size():
		keepGoing()
		return
	
	var tween = create_tween()
	await tween.tween_property(label, "visible_ratio", 0, 0.5).finished
	print(texts[scene][textsShown])
	label.text = str(texts[scene][textsShown])
	label.visible_ratio = 1

	await get_tree().create_timer(5).timeout
	textsShown += 1
	showNextText()

func keepGoing():
	get_tree().change_scene_to_file(scene)

#region texts
var texts = {
	"uid://r2apln1uwkqd":["Ice hmm... thin ice..."],
	"uid://dfecdga3e26gg": ["Car... No driving.."],
	"uid://dx20012i7mklj": ["BANANA!", "Me.. Jump.. Banana.."]
}
#endregion
