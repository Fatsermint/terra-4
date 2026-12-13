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
	child.gravity_scale = 1
	child.scale = Vector3(1,1,1)
	var startPos = child.global_position
	var direction = (startPos - global_position).normalized()
	child.reparent(get_tree().get_first_node_in_group("trashParent"), true)
	dublicate_trash(child)
	child.add_to_group("IntrestingObj")
	child.dropped = true
	child.freeze = false
	child.global_position = startPos
	child.apply_central_impulse(200 * direction)
	child = null

func dublicate_trash(object):
	var new = trashCanScene.instantiate()
	self.add_child(new)
	new.name = "trashCan"
	
