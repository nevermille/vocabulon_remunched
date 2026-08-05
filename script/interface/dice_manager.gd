extends AnimatedSprite2D

enum State { NONE, ROLLING, DISPLAY }

var state: State = State.ROLLING

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation_finished.connect(Callable(self, "_on_animation_finished"))
	print(Vocabulon.string_to_vocabulon_format("étagère"))

func set_sprite_number(number: int) -> void:
	play("display_" + str(number))
	
func _on_animation_finished() -> void:
	state = State.DISPLAY
	set_sprite_number(2)
	
