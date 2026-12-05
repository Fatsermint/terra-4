extends Control
@onready var sub_viewport: SubViewport = $".."
@onready var line_edit: LineEdit = $HomeScreen/LineEdit

@onready var home_screen: HBoxContainer = $HomeScreen
@onready var desktop: GridContainer = $Desktop

var password = "terra"
func _ready() -> void:
	lock()

func lock():
	home_screen.visible = true
func focus(focus):
	if focus == true:

		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		sub_viewport.notify_mouse_entered()
		var event = InputEventMouseMotion.new()
		event.position = line_edit.get_rect().get_center()
		sub_viewport.push_input(event, true)
		line_edit.grab_focus()
	elif focus == false:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _on_button_pressed() -> void:
	print("Ahaa")
	if line_edit.text == password:
		home_screen.visible = false
		desktop.visible = true
		home_screen.mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		line_edit.text = ""
func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouse:
		var localPos = $"../..".to_local(event_position)
		var size = $"../..".get_item_rect().size * $"../..".pixel_size
		var a = Vector2((localPos.x / size.x )+0.5, (-localPos.y/size.y) +0.5)
		var newEvent = event.duplicate()
		newEvent.position = a * Vector2(sub_viewport.size)
		sub_viewport.push_input(newEvent)
func _on_button_lock_pressed() -> void:
	desktop.visible = false
	home_screen.visible = true

func _on_button_settings_pressed() -> void:
	print("settings")


func _on_button_car_game_pressed() -> void:
	print("joo")
	GlobalScript.ChangeScene("uid://dfecdga3e26gg", 0.5)
