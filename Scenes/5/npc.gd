extends CharacterBody3D

var speed = 2
enum STATES {IDLE, WALKING}
var  currentState:STATES = STATES.IDLE
@onready var navAgent: NavigationAgent3D = $NavigationAgent3D
@onready var animation_player: AnimationPlayer = $may_character/AnimationPlayer

func _ready() -> void:
	updateTargetLoc()

func _physics_process(delta: float) -> void:
	var player = get_tree().get_first_node_in_group("player")
	var curLoc  = global_transform.origin
	var nextLoc = navAgent.get_next_path_position()
	var newVelocity = (nextLoc-curLoc).normalized() * speed 
	velocity = newVelocity
	look_at(player.global_position)
	print(currentState, "state")
	match currentState:
		STATES.WALKING:
			animation_player.play("walk")
			print("workds")
		STATES.IDLE:
			animation_player.play("idle")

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
