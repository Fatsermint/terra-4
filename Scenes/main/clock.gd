extends Node3D

@onready var hour: Node3D = $hour
@onready var minute: Node3D = $minute
func _ready() -> void:
	update_time()
func _on_see():
	pass
func _on_click():
	pass
func update_time():
	if get_tree() == null: return
		
	await get_tree().create_timer(0.01).timeout
	minute.rotation_degrees.y -= 1
	await get_tree().create_timer(0.1).timeout
	hour.rotation_degrees.y -= 0.16666667
	update_time()
