extends Node3D
@onready var player: CharacterBody3D = $Player
@onready var label: Label = $Label

@onready var copyPad: CSGBox3D = $CSGCombiner3D/CSGBox3D
var Y = -0.05
var X = 0
var Z = 0
signal input
func _input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo():
		input.emit()
func _ready() -> void:
	
	for i in 100:
		if i%10 ==0:
			X = 0
			Z += 5
		var copied = copyPad.duplicate()
		$CSGCombiner3D.add_child(copied)
		copied.visible = true
		X+=5
		copyPad.global_position = Vector3(X, Y, Z)
	
	player.global_position = Vector3(25,20,25)
	player.set_meta("SelfControl", false)
	label.visible = true
	var tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1,1)
	$Label2.visible = true
	await input
	$Label.visible = false
	$Label2.visible = false
	
	player.set_meta("SelfControl", true)
	
func _process(delta: float) -> void:
	if player.global_position.y < -15:
		get_tree().reload_current_scene()
	if $CSGCombiner3D.get_child_count() < 5:
		player.get_meta("SelfControl", false)
