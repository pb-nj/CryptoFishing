extends AudioStreamPlayer

@onready var timer = $Timer
@export var tracks : Array[AudioStream] = []
var last_index = -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()



func _on_timer_timeout() -> void:
	if not playing:
		if randi_range(1,45) == 1:
			
			var new_index = randi_range(0,len(tracks)-1)
			while new_index == last_index:
				new_index = randi_range(0,len(tracks)-1)
			last_index = new_index
			stream = tracks[new_index]
			play(0.0)
			
		
