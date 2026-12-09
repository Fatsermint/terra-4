extends CharacterBody3D

var speed = 5
enum STATES {IDLE, WALKING}
var  currentState:STATES = STATES.IDLE
@onready var navAgent: NavigationAgent3D = $NavigationAgent3D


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

	


func _on_navigation_agent_3d_navigation_finished() -> void:
	currentState = STATES.IDLE
	print(STATES)
