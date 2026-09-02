extends AudioStreamPlayer

@onready var timer = $Timer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()



func _on_timer_timeout() -> void:
	if not playing:
		if randi_range(1,120) == 1:
			play(1.0)
