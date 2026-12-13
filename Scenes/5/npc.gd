extends CharacterBody3D

@onready var trash: Node3D = $may_character/Armature/Skeleton3D/BoneAttachment3D/trash
@onready var humanoid: MeshInstance3D = $may_character/Armature/Skeleton3D/humanoid

var trashTime = [5, 10]
var speed = 2
enum STATES {IDLE, WALKING, TRASH}
var  currentState:STATES = STATES.IDLE
@onready var navAgent: NavigationAgent3D = $NavigationAgent3D
@onready var animation_player: AnimationPlayer = $may_character/AnimationPlayer
@onready var timer: Timer = $Timer

var shirtColor = [Color(0.0, 0.643, 0.0, 1.0), Color(0.0, 0.0, 0.651, 1.0)]
var shoecolor = [Color(0.737, 0.737, 0.737, 1.0), Color(0.169, 0.169, 0.169, 1.0)]
var bodyColor = [Color(0.617, 0.362, 0.0, 1.0), Color(1.0, 0.683, 0.0, 1.0)]
var pantsColor = [Color(0.0, 0.095, 0.22, 1.0), Color(0.227, 1.0, 0.2, 1.0)]



func _ready() -> void:
	
	updateTargetLoc()
	makeRandomCharacter()
func makeRandomCharacter():
	humanoid.set_blend_shape_value(humanoid.find_blend_shape_by_name("Weight"), randf_range(-0.1, 1))
	humanoid.set_blend_shape_value(humanoid.find_blend_shape_by_name("Head_Size"), randf_range(0, 0.2))
	var matBody := humanoid.get_active_material(0).duplicate() as StandardMaterial3D
	matBody.albedo_color = bodyColor.pick_random()
	humanoid.set_surface_override_material(0,matBody)
	var matShirt := humanoid.get_active_material(1).duplicate() as StandardMaterial3D
	matShirt.albedo_color = shirtColor.pick_random()
	humanoid.set_surface_override_material(1,matShirt)
	var matPants := humanoid.get_active_material(2).duplicate() as StandardMaterial3D
	matPants.albedo_color = pantsColor.pick_random()
	humanoid.set_surface_override_material(2,matPants)
	var matShoes := humanoid.get_active_material(3).duplicate() as StandardMaterial3D
	matShoes.albedo_color = shoecolor.pick_random()
	humanoid.set_surface_override_material(3,matShoes)
func _physics_process(delta: float) -> void:
	if currentState == STATES.IDLE or currentState == STATES.TRASH: return
	var curLoc  = global_transform.origin
	var nextLoc = navAgent.get_next_path_position()
	var newVelocity = (nextLoc-curLoc).normalized() * speed 
	velocity = newVelocity
	
	match currentState:
		STATES.WALKING:
			animation_player.play("walk")
			look_at(nextLoc)
		STATES.IDLE:
			animation_player.play("idle")
			look_at(curLoc)
			
	move_and_slide()
	
func updateTargetLoc():
	
	if currentState == STATES.WALKING: return
	
	if currentState == STATES.IDLE:
		var randomLoc = self.owner.get_random_point()
		navAgent.set_target_position(randomLoc)
		currentState = STATES.WALKING

func start_idle(minTime, maxTime):
	currentState = STATES.IDLE
	await get_tree().create_timer(randf_range(minTime, maxTime)).timeout
	updateTargetLoc()
func _on_navigation_agent_3d_navigation_finished() -> void:
	currentState = STATES.IDLE
	start_idle(2,5)


func _on_timer_trash_timeout() -> void:
	currentState = STATES.TRASH
	trash.changeVisibility(true)
	animation_player.play("godot/throw")
	timer.wait_time = randf_range(trashTime[0], trashTime[1])
	

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	print(anim_name)
	if anim_name == "godot/throw":
		start_idle(0, 2)
		
func lift_object():
	trash.changeParent()
