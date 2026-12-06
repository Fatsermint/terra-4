extends LineEdit
var commandSegment = 0
var CommandLineTextSaved
var path = "res://commands/commads.json"
@onready var command: LineEdit = $"."

var commands:Dictionary
func _ready() -> void:
	load_data()
func _on_text_submitted(new_text: String) -> void:
	load_data()
	var tok = new_text.split(" ", false)
	for i in commands.keys():
		if i == tok[0]:
			do_command(tok)
			return
	push_error("Couldn't find command")
func do_command(tokens):
	match tokens[0]:
		"Move":
			var coords = tokens[1].split(",")
			var pos = Vector3(coords[0].to_float(), coords[1].to_float(), coords[2].to_float())
			var obj = tokens[2]
			obj = get_tree().current_scene.find_child(tokens[2])
			print(obj)
			if obj == null: 
				push_error("Couldn't find node")
				return
			obj.global_position = pos 
			
		"Scene":
			var sceneUID
			match tokens[1]:
				"1":
					sceneUID = "uid://crwdlutrmqx0l"
				"2":
					sceneUID = "uid://dx20012i7mklj"
				"3":
					sceneUID = "uid://r2apln1uwkqd"
					
				"4":
					sceneUID = "uid://dfecdga3e26gg"
					
			GlobalScript.ChangeScene(sceneUID, 0)
func load_data():
	var file = FileAccess.open(path, FileAccess.READ)
	assert(file.file_exists(path), "File doesn't exist")
	
	var json = file.get_as_text()
	var json_obj = JSON.new()
	
	json_obj.parse(json)
	commands = json_obj.data
	
	return commands
@onready var label: Label = $Label
var property = 1
func update_recommended(text):
	var expiredTextlenght = label.text.length()
	var propertyCount = command.text.length()-command.text.replace(" ", "").length()
	label.text = ""
	if " " in text and CommandLineTextSaved == null:
		var noSpacesText = text.replace(" ", "")
		if not noSpacesText in commands.keys():
			push_error("Unknow Command")
			return
		CommandLineTextSaved = noSpacesText
	if CommandLineTextSaved == null:
		for i in commands.keys():
			if str(i).begins_with(text):
				label.text += str(i) + "\n"
	else:
		
		for i in commands[CommandLineTextSaved][propertyCount -1 ]:
			print(i, "73")
			label.text += str(i)
		label.text += "\n"
func _on_text_changed(new_text: String) -> void:
	update_recommended(new_text)
