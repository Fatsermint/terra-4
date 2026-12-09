extends Node3D


@onready var player: CharacterBody3D = $CharacterBody3D
@onready var enemies: Node3D = $enemies
@onready var navigation_region_3d: NavigationRegion3D = $NavigationRegion3D


func get_random_point():
	var regionRid = navigation_region_3d.get_rid()
	var navLayers = 1
	var uniformly = false
	return NavigationServer3D.region_get_random_point(regionRid, navLayers, uniformly)
