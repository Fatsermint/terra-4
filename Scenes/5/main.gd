extends Node3D


@onready var player: CharacterBody3D = $CharacterBody3D
@onready var npc_locations: Node3D = $npcLocations

@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D


func get_random_point():
	var randomLoc = $npcLocations.get_children().pick_random().global_position
	return randomLoc
