extends Node3D


var child
var trashCanScene = preload("uid://515ytog1mlcl")

func changeVisibility(value):
	for i in self.get_children():
		if i.name.contains("trash"):
			child = i
			i.visible = value

func changeParent() -> void: 
	if child == null:
		for i in self.get_children():
			if i.name.contains("trash"):
				child = i
				child.visible = true
				i.duplicate()
	if child == null:
		push_error("Couldn't find child current")
		return
	dublicate_trash(child)
	child.scale.y = 10
	child.scale.x = 10
	child.scale.z = 10
	var direction = (child.global_position - global_position).normalized()
	reparent(get_tree().get_first_node_in_group("trashParent"))
	child.global_position = direction
	child.apply_central_impulse(Vector3.ONE * 200000 * direction)
	child = null
func dublicate_trash(object):
	match object.name:
		"trashCan":
			var new = trashCanScene.instantiate()
			self.add_child(new)
			new.name = "trashCan"
			print(new, "38")
	#var copy = object.dublicate()
	
	#$".".add_child(copy)
	#copy.name = "trash"
