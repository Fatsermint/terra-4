extends Node


func ChangeScene(scene, time, spawnLocation):
	await get_tree().create_timer(time).timeout
	get_tree().change_scene_to_file(scene)
	if not spawnLocation == null:
		var player = get_tree().get_first_node_in_group("player")
		player.global_position = spawnLocation
	
