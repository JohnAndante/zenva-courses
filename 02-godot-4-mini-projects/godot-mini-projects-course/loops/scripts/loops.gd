extends Node2D

var star_scene: PackedScene = preload("res://loops/scenes/star.tscn")

func _ready() -> void:
	instantiate_stars(500, 0.3)
	instantiate_stars(500, 0.6)

func instantiate_stars(quantity: int, seconds_between: float) -> void:
	for i in quantity:
		await get_tree().create_timer(randf_range(0.0, seconds_between)).timeout
		
		var star = star_scene.instantiate()
		add_child(star)
		star.position = Vector2(randf_range(-256, 256), randf_range(-158, 158))
		star.scale = Vector2.ZERO

		var new_scale_base = randf_range(0.1, 2.3)
		var tween = get_tree().create_tween()
		tween.tween_property(star, "scale", Vector2.ONE * new_scale_base, new_scale_base).set_ease(Tween.EASE_IN_OUT)
