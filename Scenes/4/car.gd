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
	if self.global_position.z < -50:
		self.queue_free()
	if self.get_meta("Driving") == true:
		self.global_position.z -= self.get_meta("Speed") *delta


func _on_crash_body_entered(body: Node3D) -> void:
	if body.get_parent().get_parent().has_meta("Speed"):
		var bodySpeed = body.get_parent().get_parent().get_meta("Speed") - self.get_meta("Speed")
		body.get_parent().get_parent().brake(bodySpeed)

func brake(value):
	if value <= 0:
		return
	var startSpeed = self.get_meta("Speed")
	var tween = create_tween()
	tween.tween_property(self, "metadata/Speed", 0 ,1)
	await get_tree().create_timer(2)
	tween.tween_property(self, "metadata/Speed", startSpeed - value,1)
	
	
