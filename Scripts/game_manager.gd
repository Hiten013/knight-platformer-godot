extends Node

var score: int = 0
@onready var score_label: Label = $score


func _ready() -> void:
	_update_label()


func add_point() -> void:
	score += 1
	_update_label()


func _update_label() -> void:
	if score > 15:
		score_label.text = "Congratulations! You made it!!\nYour score: " + str(score)
	else:
		var unit := "coin" if score == 1 else "coins"
		score_label.text = "You just collected " + str(score) + " " + unit + "\nCollect more than 15 coins!"
