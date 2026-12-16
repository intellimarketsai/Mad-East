extends CanvasLayer

## Simple landscape touch controls for the first Android prototype.
## Buttons press the same InputMap actions used by the keyboard controller.

const BUTTON_SIZE := Vector2(76, 76)
const MARGIN := 24.0
const GAP := 10.0

func _ready() -> void:
	_build_controls()
	get_viewport().size_changed.connect(_layout_controls)

func _build_controls() -> void:
	_add_button("▲", "move_forward", "forward")
	_add_button("▼", "move_back", "back")
	_add_button("◀", "move_left", "left")
	_add_button("▶", "move_right", "right")
	_layout_controls()

func _add_button(label_text: String, action_name: String, direction: String) -> void:
	var button := Button.new()
	button.name = direction.capitalize() + "Button"
	button.text = label_text
	button.custom_minimum_size = BUTTON_SIZE
	button.focus_mode = Control.FOCUS_NONE
	button.modulate = Color(1, 1, 1, 0.82)
	button.add_theme_font_size_override("font_size", 30)
	button.button_down.connect(_press_action.bind(action_name))
	button.button_up.connect(_release_action.bind(action_name))
	add_child(button)
	button.set_meta("direction", direction)

func _press_action(action_name: String) -> void:
	Input.action_press(action_name)

func _release_action(action_name: String) -> void:
	Input.action_release(action_name)

func _layout_controls() -> void:
	var viewport_size := get_viewport().get_visible_rect().size
	var left := MARGIN
	var bottom := viewport_size.y - MARGIN - BUTTON_SIZE.y
	var center_x := left + BUTTON_SIZE.x + GAP
	var center_y := bottom - BUTTON_SIZE.y - GAP

	for child in get_children():
		if not child is Button:
			continue
		match child.get_meta("direction"):
			"forward":
				child.position = Vector2(center_x, center_y)
			"back":
				child.position = Vector2(center_x, bottom)
			"left":
				child.position = Vector2(left, bottom)
			"right":
				child.position = Vector2(center_x + BUTTON_SIZE.x + GAP, bottom)
