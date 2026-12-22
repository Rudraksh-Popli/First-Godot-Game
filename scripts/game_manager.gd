extends Node

var score = 0
@onready var score_label: Label = $"../Player/ScoreLabel"
@onready var power_up: AudioStreamPlayer = $PowerUp

func add_point():
	score += 1
	score_label.text = str(score)

func check_win():
	if (score >= 5):
		power_up.play()
		score_label.text = "YOU WON!!!"
		Engine.time_scale = 0
