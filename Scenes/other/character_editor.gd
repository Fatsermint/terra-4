extends Node3D
@onready var color_picker: ColorPicker = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Control/ColorPicker
const PANTS = preload("uid://dtfsx1fkpofe4")
const SHIRT = preload("uid://ckj7dg7dlmkt4")
const SHOES = preload("uid://bah610546vcb")
const SKIN = preload("uid://c4inojudb15wk")
@onready var animation_player: AnimationPlayer = $Control2/BoxContainer/HBoxContainer/SubViewportContainer/SubViewport/may_character/AnimationPlayer2

@onready var control_color: Control = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Control
@onready var shoe: HBoxContainer = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Shoe
@export_enum("Shoe", "Body", "Shirt", "Pants") var currentColorChanger
#region things
func _ready() -> void:
	control_color.hide()
	animation_player.play("idle")
func _on_color_rect_gui_input_pants(event: InputEvent) -> void:
	if "pressed" in event:
		control_color.show()
		currentColorChanger = "Pants"
		color_picker.color = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Pants/Control/ColorRect.color
	


func _on_color_rect_gui_input_shirt(event: InputEvent) -> void:
	if "pressed" in event:
		control_color.show()
		currentColorChanger = "Shirt"
		color_picker.color = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Shirt/Control/ColorRect.color
	


func _on_color_rect_gui_input_skin(event: InputEvent) -> void:
	if "pressed" in event:
		control_color.show()
		currentColorChanger = "Body"
		color_picker.color = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Body/Control/ColorRect.color
	


func _on_color_rect_gui_input_shoe(event: InputEvent) -> void:
	if "pressed" in event:
		control_color.show()
		currentColorChanger = "Shoe"
		color_picker.color = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Shoe/Control/ColorRect.color
		
#endregion
#region ColorPickerUpdate
@onready var v_box_container: VBoxContainer = $Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer

func _on_color_picker_color_changed(color: Color) -> void:
	match currentColorChanger:
		"Body":
			$Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Body/Control/ColorRect.color = color
			SKIN.set_albedo(color)
		"Shoe":
			$Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Shoe/Control/ColorRect.color = color
			SHOES.set_albedo(color)
			
		"Shirt":
			$Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Shirt/Control/ColorRect.color = color
			SHIRT.set_albedo(color)
			
		"Pants":
			$Control2/BoxContainer/HBoxContainer2/MarginContainer/VBoxContainer/Pants/Control/ColorRect.color = color
			PANTS.set_albedo(color)
			
