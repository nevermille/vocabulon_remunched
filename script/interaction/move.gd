extends Area2D

@export var clickable_area: CollisionShape2D
@export var cursor_node: Sprite2D
@export var cursor_direction: CursorDirection
@export var movement_id: int
@export var state: MoveState

enum MoveState { UNLOCKED, LOCKED }
enum CursorDirection { NORTH, SOUTH, EAST, WEST, NORTH_EAST, NORTH_WEST, SOUTH_EAST, SOUTH_WEST }

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_cursor()
	auto_hide_cursor()
	
	mouse_entered.connect(Callable(self, "_on_mouse_entered"))
	mouse_exited.connect(Callable(self, "_on_mouse_exited"))

# Hides the cursor, except on mobile devices
func auto_hide_cursor() -> void:
	var os: String = OS.get_name()
	
	if os == "Android" or os == "iOS":
		return
	
	cursor_node.visible = false

# Sets the cursor to the correct direction depending on the state
func set_cursor() -> void:
	if state == MoveState.LOCKED:
		cursor_node.texture = load("res://graphics/interface/cursor/closed.png")
		return

	match cursor_direction:
		CursorDirection.NORTH:
			cursor_node.texture = load("res://graphics/interface/cursor/open_north.png")
		CursorDirection.SOUTH:
			cursor_node.texture = load("res://graphics/interface/cursor/open_south.png")
		CursorDirection.EAST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_east.png")
		CursorDirection.WEST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_west.png")
		CursorDirection.NORTH_EAST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_north_east.png")
		CursorDirection.NORTH_WEST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_north_west.png")
		CursorDirection.SOUTH_EAST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_south_east.png")
		CursorDirection.SOUTH_WEST:
			cursor_node.texture = load("res://graphics/interface/cursor/open_south_west.png")

func _on_mouse_entered() -> void:
	print("Movement " + str(movement_id) + " entered")

	cursor_node.visible = true
	
	match state:
		MoveState.UNLOCKED:
			Input.set_default_cursor_shape(Input.CursorShape.CURSOR_POINTING_HAND)
		MoveState.LOCKED:
			Input.set_default_cursor_shape(Input.CursorShape.CURSOR_CROSS)
			
func _on_mouse_exited() -> void:
	print("Movement " + str(movement_id) + " exited")
	
	auto_hide_cursor()
	Input.set_default_cursor_shape(Input.CursorShape.CURSOR_ARROW)
