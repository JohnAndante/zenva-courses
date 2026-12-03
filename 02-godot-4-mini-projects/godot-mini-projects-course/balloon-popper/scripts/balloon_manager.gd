extends Node

@onready var score_value_label: Label = %ScoreValueLabel

var score: int = 0


func _ready() -> void:
	_update_score()


func _update_score() -> void:
	score_value_label.text = str(score)


func increase_score(amount: int):
	score += amount
	_update_score()
