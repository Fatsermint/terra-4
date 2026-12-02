extends Node


func ChangeScene(scene, time):
	await get_tree().create_timer(time).timeout
	get_tree().change_scene_to_file(scene)
	
