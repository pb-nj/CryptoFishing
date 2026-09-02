extends AudioStreamPlayer


@export var wave_sounds: Array[AudioStream] = []

var last_index = -1

func play_random_wave():
	var new_index = randi_range(0,len(wave_sounds)-1)
	while new_index == last_index:
		new_index = randi_range(0,len(wave_sounds)-1)
	last_index = new_index
	stream = wave_sounds[new_index]
	play(0.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play_random_wave()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_finished() -> void:
	play_random_wave()
