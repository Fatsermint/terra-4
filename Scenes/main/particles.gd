extends Node3D

@onready var particles: Node3D = $"."

func _ready() -> void:
	updatelocation()


func _process(delta: float) -> void:
	pass


func updatelocation():
	var player = get_tree().get_first_node_in_group("player")

	particles.global_position = player.global_position
	particles.global_rotation.y = player.global_rotation.y
