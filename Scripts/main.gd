extends Node

@onready var second_timer = $SecondTimer

func _ready():
	$Player.position = $SpawnPoint.position
	second_timer.start()
	$HUD.update_timer(UpgradeManager.time_remaining)
	


func _on_player_gold_updated(amount: int) -> void:
	$HUD.set_gold(amount)


func _on_second_timer_timeout() -> void:
	if UpgradeManager.time_remaining > 0:
		UpgradeManager.time_remaining -= 1
		
		
		$HUD.update_timer(UpgradeManager.time_remaining)
	else:
		second_timer.stop()

func pause_timer():
	second_timer.paused = true
func unpause_timer():
	second_timer.paused = false
