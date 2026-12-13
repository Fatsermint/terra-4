extends Node3D


@onready var player: CharacterBody3D = $CharacterBody3D
@onready var npc_locations: Node3D = $npcLocations

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D

@onready var trash: Node3D = $trash
var anger = 0
var messages = ["", "Remember to clean", "Just Clean", "We are not paying for you tu just sit.","If you don't clean faster you are fired","Last warning", "You are fired"]
func get_random_point():
	var randomLoc = $npcLocations.get_children().pick_random().global_position
	return randomLoc

func _process(delta: float) -> void:
	if trash.get_child_count() > 12 + anger * 4:
		angryMessage()
	
func angryMessage():
	anger += 1
	var voices = DisplayServer.tts_get_voices_for_language("en")
	var voice_id = voices[0]

	DisplayServer.tts_speak(messages[anger], voice_id)
