extends CharacterBody3D
var beforeSittingLoc
var jumps = 1
var SPEED = 3
var JUMP_VELOCITY = 3.5
var SENSITIVITY = 0.0025
@onready var camera: Camera3D = $head/Camera3D
@onready var head: Node3D = $head
@onready var animationPlayer: AnimationPlayer = $Node3D/AnimationPlayer
@onready var eye_colorRect: ColorRect = $head/Camera3D/Eyes/ColorRect


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	beforeSittingLoc = self.global_position
	if GlobalScript.sceneProperties == []:
		
		self.global_position = self.get_meta("StartPos")
	else:
		self.global_position = GlobalScript.sceneProperties[2]

func _unhandled_input(event: InputEvent) -> void:
	if self.get_meta("RotateHead"):
		if event is InputEventMouseMotion:
			self.rotate_y(-event.relative.x * SENSITIVITY)
			camera.rotate_x(-event.relative.y * SENSITIVITY)
			camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-70), deg_to_rad(60))
func _physics_process(delta: float) -> void:
	
	SPEED = self.get_meta("Speed")
	JUMP_VELOCITY = self.get_meta("JumpVelocity")
	SENSITIVITY = self.get_meta("Sensitivity")
	
	if Input.is_action_just_pressed("command"):
		if $Command.visible:
			$Command.visible = false
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			self.set_meta("RotateHead", true)
			self.set_meta("SelfControl", false)
		else:
			$Command.visible = true
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			self.set_meta("RotateHead", false)
			self.set_meta("SelfControl", true)
			
		
	
	if Input.is_action_just_pressed("escape") and self.get_meta("Sitting", true) == true:
			var tween = create_tween()
			tween.tween_property(self, "position", beforeSittingLoc, 0.4)
			self.set_meta("SelfControl", true)
			self.set_meta("RotateHead", true)
			self.set_meta("Sitting", false)
			self.set_meta("Screen", false)
			
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			
	
	if self.get_meta("SelfControl", true) == true:
		
		
		# Add the gravity.
		if not is_on_floor():
			velocity += get_gravity() * delta
	
		# Handle jump.
		if Input.is_action_just_pressed("jump") and jumps >= 1:
			velocity.y = JUMP_VELOCITY
			jumps -=1
		if is_on_floor():
			jumps = self.get_meta("Jumps")
			
		
		var input_dir := Input.get_vector("left", "right", "up", "down")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if is_on_floor():
			if direction:
				velocity.x = direction.x * SPEED
				velocity.z = direction.z * SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED)
				velocity.z = move_toward(velocity.z, 0, SPEED)
				
		else:
			if direction:
				velocity.x = direction.x * SPEED *0.3
				velocity.z = direction.z * SPEED * 0.3
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED *0.3)
				velocity.z = move_toward(velocity.z, 0, SPEED *0.3)
			
		
		move_and_slide()


func banana_slip():
	self.set_meta("SelfControl", false)
	animationPlayer.play("banana_slip")
	await animationPlayer.animation_finished

	eye_colorRect.visible = true
	GlobalScript.ChangeScene("uid://dx20012i7mklj", 1.5, Vector3(-2.5, 2.6, 3.1), true)
func sit(pos, upValue):
	if not upValue == null:
		beforeSittingLoc = upValue
	else:
		beforeSittingLoc = self.global_position
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "position", pos, 0.5)
	self.set_meta("SelfControl", false)
	self.set_meta("RotateHead", true)
	self.set_meta("Sitting", true)
func eyes(value):
	if value == true:
		camera.current = true
	elif value == false:
		camera.current = false
func lay_on_ground(speed):
	self.set_meta("SelfControl", false)
	
	var multiplier = animationPlayer.get_animation("lay_down").length * speed
	animationPlayer.play("lay_down")
	animationPlayer.speed_scale = multiplier
	await animationPlayer.animation_finished

	self.global_position.y += -0.9
