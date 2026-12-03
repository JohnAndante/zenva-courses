extends Node2D

var star_scene: PackedScene = preload("res://loops/scenes/star.tscn")

func _ready() -> void:
	var star = star_scene.instantiate()
	add_child(star)
