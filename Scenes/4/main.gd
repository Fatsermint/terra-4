extends Node3D

@onready var car: Node3D = $cars/car
@onready var cars: Node3D = $cars
var dead = false
func _ready() -> void:
	var player = get_tree().get_first_node_in_group("player")
	player.set_meta("SelfControl", true)
	make_cars()
func make_cars():
	while true:
		await get_tree().create_timer(0.25).timeout
		var dub = car.duplicate()
		cars.add_child(dub)
		var pos = snappedi(randi_range(-18,18), 3)
		dub.global_position = Vector3(pos,0.675,50)
		dub.set_meta("Speed", randi_range(10,15)+ pos*0.2)
		dub.set_meta("Driving", true)
		dub.visible = true

func die():
	dead = true
	var player = get_tree().get_first_node_in_group("player")
	player.set_meta("SelfControl", false)
	$CanvasLayer/blood.show()
	GlobalScript.ChangeScene("uid://crwdlutrmqx0l", 5,null,false)
func get_status():
	return dead
