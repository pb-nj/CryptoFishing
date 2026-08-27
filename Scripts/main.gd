extends Node

@onready var second_timer = $SecondTimer

var time_remaining = 60 *10

func _ready():
	$Player.position = $SpawnPoint.position
	second_timer.start()
	$HUD.update_timer(time_remaining)
	


func _on_player_gold_updated(amount: int) -> void:
	$HUD.set_gold(amount)


func _on_second_timer_timeout() -> void:
	if time_remaining > 0:
		time_remaining -= 1
		
		
		$HUD.update_timer(time_remaining)
	else:
		second_timer.stop()
