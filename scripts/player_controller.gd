extends CharacterBody3D

## Lightweight placeholder controller for the first playable test.
## Keyboard movement is for editor testing; touch controls are the next task.

@export var move_speed: float = 4.0
@export var acceleration: float = 14.0
@export var gravity: float = 9.8

func _ready() -> void:
	_add_key_action("move_forward", KEY_W, KEY_UP)
	_add_key_action("move_back", KEY_S, KEY_DOWN)
	_add_key_action("move_left", KEY_A, KEY_LEFT)
	_add_key_action("move_right", KEY_D, KEY_RIGHT)

func _add_key_action(action_name: String, primary: Key, secondary: Key) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name)
	var event_primary := InputEventKey.new()
	event_primary.physical_keycode = primary
	if not InputMap.action_has_event(action_name, event_primary):
		InputMap.action_add_event(action_name, event_primary)
	var event_secondary := InputEventKey.new()
	event_secondary.physical_keycode = secondary
	if not InputMap.action_has_event(action_name, event_secondary):
		InputMap.action_add_event(action_name, event_secondary)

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
