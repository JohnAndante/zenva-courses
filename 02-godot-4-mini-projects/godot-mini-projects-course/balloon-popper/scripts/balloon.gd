extends Area3D

@export var clicks_to_pop: int = 5
@export var size_increase: float = 0.2
@export var score_to_give: int = 1

@onready var manager: Node = %BalloonManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is not InputEventMouseButton:
		return

	if event.button_index != MOUSE_BUTTON_LEFT:
		return

	if not event.is_pressed():
		return

	var new_scale = scale + Vector3.ONE * size_increase
	var tween = get_tree().create_tween()
	
	tween.tween_property(self, "scale", new_scale, 0.2).set_ease(Tween.EASE_OUT_IN)

	clicks_to_pop -= 1

	if clicks_to_pop <= 0:
		manager.increase_score(score_to_give)
		queue_free()
