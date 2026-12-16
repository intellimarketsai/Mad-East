extends CharacterBody3D

## Lightweight placeholder controller for the first playable test.
## Keyboard input is available in the editor; touch controls will be added next.

@export var move_speed: float = 4.0
@export var acceleration: float = 14.0
@export var gravity: float = 9.8

@onready var camera: Camera3D = $Camera3D

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := Vector3(input_dir.x, 0.0, input_dir.y)
	if direction.length_squared() > 1.0:
		direction = direction.normalized()

	var desired_velocity := direction * move_speed
	velocity.x = move_toward(velocity.x, desired_velocity.x, acceleration * delta)
	velocity.z = move_toward(velocity.z, desired_velocity.z, acceleration * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	if direction.length_squared() > 0.001:
		rotation.y = lerp_angle(rotation.y, atan2(-direction.x, -direction.z), 10.0 * delta)

	move_and_slide()
