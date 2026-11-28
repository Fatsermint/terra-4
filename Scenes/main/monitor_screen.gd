extends Control
@onready var sub_viewport: SubViewport = $".."
@onready var line_edit: LineEdit = $HomeScreen/LineEdit

@onready var home_screen: HBoxContainer = $HomeScreen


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
		self.grab_focus()
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		
	
