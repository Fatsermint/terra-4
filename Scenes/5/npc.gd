extends CharacterBody3D

var speed = 10
enum STATES {IDLE, WALKING}
var  currentState:STATES = STATES.IDLE
@onready var navAgent: NavigationAgent3D = $NavigationAgent3D

func _ready() -> void:
	updateTargetLoc()

func _physics_process(delta: float) -> void:
	var curLoc  = global_transform.origin
	var nextLoc = navAgent.get_next_path_position()
	var newVelocity = (nextLoc-curLoc).normalized() * speed 
	velocity = newVelocity
	
	move_and_slide()
	
func updateTargetLoc():
	
	if currentState == STATES.WALKING: return
	
	if currentState == STATES.IDLE:
		var randomLoc = self.owner.get_random_point()
		navAgent.set_target_position(randomLoc)
		print(randomLoc, "27")
	

func start_idle(minTime, maxTime):
	print(randf_range(minTime, maxTime))
	await get_tree().create_timer(randf_range(minTime, maxTime)).timeout
	updateTargetLoc()
func _on_navigation_agent_3d_navigation_finished() -> void:
	currentState = STATES.IDLE
	print(STATES)
	print("1")
	start_idle(2,5)
