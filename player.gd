extends CharacterBody2D


const SPEED = 500.0
const JUMP_VELOCITY = -1000.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_key_pressed(KEY_SPACE) and is_on_floor():
		velocity.y = JUMP_VELOCITY
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := 0
	
	if Input.is_key_pressed(KEY_A):
		direction = direction - 1
	if Input.is_key_pressed(KEY_D):
		direction = direction + 1
		
	velocity.x = move_toward(velocity.x, direction * SPEED, delta * 1000)

	move_and_slide()
