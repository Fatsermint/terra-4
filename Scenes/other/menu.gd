extends Node3D

@onready var animation_player: AnimationPlayer = $Control/SubViewport/Map/Camera3D/AnimationPlayer
@onready var animation_player_npc: AnimationPlayer = $Control/SubViewport/may_character/AnimationPlayer

func _ready() -> void:
	playAnimation()

func _on_button_readme_pressed() -> void:
	OS.shell_open("https://github.com/Fatsermint/terra-4")


func _on_button_star_pressed() -> void:
	GlobalScript.ChangeScene("uid://crwdlutrmqx0l", 0)

func playAnimation():
	animation_player_npc.play("idle")
	animation_player.play("idle")


func _on_button_skin_editor_pressed() -> void:
	GlobalScript.ChangeScene("uid://bo5qyjm4g3ngu", 0)
