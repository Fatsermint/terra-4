extends Node3D
@onready var cube_001: MeshInstance3D = $Cube_001
@onready var cube: MeshInstance3D = $Cube
var red = preload("res://Assets/Levels/4/red.tres")
var blue = preload("res://Assets/Levels/4/blue.tres")
var yellow = preload("res://Assets/Levels/4/yellow.tres")
var colors = [red, blue, yellow]
func _ready() -> void:
	var random = colors.pick_random()
	cube.set_surface_override_material(0, random)
	cube_001.set_surface_override_material(0, random)
	
func _process(delta: float) -> void:
	if self.get_meta("Driving") == true:
		self.global_position.z -= self.get_meta("Speed") *delta
