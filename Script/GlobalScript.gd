extends Node

var sceneProperties=[]

func ChangeScene(scene, time, spawnLocation, between):
	sceneProperties = []
	await get_tree().create_timer(time).timeout
	sceneProperties.append(scene)
	sceneProperties.append(time)
	sceneProperties.append(spawnLocation)
	sceneProperties.append(between)
	
	
	match between:
		true:
			get_tree().change_scene_to_file("res://Scenes/other/between.tscn")
			
		false:
			get_tree().change_scene_to_file(scene)
			if not spawnLocation == null:
				var player = get_tree().get_first_node_in_group("player")
				print(player, spawnLocation, "9")
				if player:
					player.global_position = spawnLocation

func FinishChanging(path, spawnLocation):
	get_tree().change_scene_to_file(path)
	if not spawnLocation == null:
		var player = get_tree().get_first_node_in_group("player")
		print(player, spawnLocation, "9")
		if player:
			player.global_position = spawnLocation

func getSceneProperties():
	return sceneProperties
