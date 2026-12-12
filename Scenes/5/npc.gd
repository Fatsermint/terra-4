extends CharacterBody3D


var trashTime = [5, 10]
var speed = 2
enum STATES {IDLE, WALKING, TRASH}
var  currentState:STATES = STATES.IDLE
@onready var navAgent: NavigationAgent3D = $NavigationAgent3D
@onready var animation_player: AnimationPlayer = $may_character/AnimationPlayer
@onready var timer: Timer = $Timer

func _ready() -> void:
	
	updateTargetLoc()

func _physics_process(delta: float) -> void:
	if currentState == STATES.IDLE or currentState == STATES.TRASH: return
	var player = get_tree().get_first_node_in_group("player")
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
	print("works")
	currentState = STATES.TRASH
	animation_player.play("godot/throw")
	timer.wait_time = randf_range(trashTime[0], trashTime[1])
	

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "godot/throw":
		currentState = STATES.IDLE
