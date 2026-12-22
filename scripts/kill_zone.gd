extends Area2D

@onready var timer: Timer = $Timer
@onready var music: AudioStreamPlayer2D = %Music
@onready var death_sound: AudioStreamPlayer2D = $DeathSound

func _on_body_entered(body: Node2D) -> void:
	if (music == null):
		music = $"../../../Music"
	music.stop()
	Engine.time_scale = 0.4
	death_sound.play()
	body.get_node("CollisionShape2D").queue_free()
	timer.start()

func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	get_tree().reload_current_scene()
