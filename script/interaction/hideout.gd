extends Area2D

@export var hideout_id: int
@export var sprite: AnimatedSprite2D

var status: int = 0
var cursor: Resource = load("res://graphics/interface/cursor/interact.png")

func _ready() -> void:
	print("Hideout " + str(hideout_id) + " ready")

func _on_mouse_entered() -> void:
	print("Hideout " + str(hideout_id) + " entered")

func _on_mouse_exited() -> void:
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
