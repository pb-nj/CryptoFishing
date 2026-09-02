extends AudioStreamPlayer


@export var wave_sounds: Array[AudioStream] = []
@onready var timer = $Timer

var last_index = -1

func play_random_wave():
	if not playing:
		var new_index = randi_range(0,len(wave_sounds)-1)
		while new_index == last_index:
			new_index = randi_range(0,len(wave_sounds)-1)
		last_index = new_index
		stream = wave_sounds[new_index]
		play(0.0)

func _ready():
	timer.start()

func _on_timer_timeout() -> void:
	if randi_range(1,20) == 1:
		play_random_wave()
