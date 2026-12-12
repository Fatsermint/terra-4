extends Node3D

@onready var particles: Node3D = $"."

func _ready() -> void:
	updatelocation()


func _process(delta: float) -> void:
	pass


func updatelocation():
	var player = get_tree().get_first_node_in_group("player")
	if player and player.has_meta("Sitting"):
		while true:
			await get_tree().create_timer(0.5).timeout
			particles.global_position = player.global_position
			particles.global_position.y += 20
