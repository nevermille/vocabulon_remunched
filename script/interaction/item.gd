extends Area2D

@export var hideout_id: int
@export var sprite: AnimatedSprite2D

@export var unrevealed_collision: CollisionShape2D

var status: int = 0

enum ObjectState { NON_INTERACTABLE, HIDEOUT_UNREVEALED, HIDEOUT_REVEALING, HIDEOUT_REVEALED, DICE_ROLLER }

func _ready() -> void:
	# Action events
	mouse_entered.connect(Callable(self, "_on_mouse_entered"))
	mouse_exited.connect(Callable(self, "_on_mouse_exited"))
	input_event.connect(Callable(self, "_on_input_event"))
	
	# Animation events
	sprite.animation_finished.connect(Callable(self, "_on_animation_finished"))
	
	print("Hideout " + str(hideout_id) + " ready")

func _on_mouse_entered() -> void:
	if status == 0:
		Input.set_default_cursor_shape(Input.CursorShape.CURSOR_POINTING_HAND)
	
	print("Hideout " + str(hideout_id) + " entered")

func _on_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CursorShape.CURSOR_ARROW)
	print("Hideout " + str(hideout_id) + " exited")

func _on_animation_finished() -> void:
	status = 2
	sprite.play("revealed")

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event is InputEventMouseButton \
			and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT \
			and (event as InputEventMouseButton).pressed \
			and status == 0:
		print("Revealing hideout " + str(hideout_id))
		sprite.play("revealing")
		status = 1
