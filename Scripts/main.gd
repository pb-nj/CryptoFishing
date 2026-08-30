extends Node

@onready var second_timer = $SecondTimer
@onready var menu = $MainMenu

func _ready():
	InteractionManager.can_interact = false
	menu.update_main_menu()


func _on_player_gold_updated(amount: int) -> void:
	$HUD.set_gold(amount)


func _on_second_timer_timeout() -> void:
	if UpgradeManager.time_remaining > 0:
		UpgradeManager.time_remaining -= 1
		
		
		$HUD.update_timer(UpgradeManager.time_remaining)
	elif UpgradeManager.time_remaining == 0:
		second_timer.stop()
		game_over()

func new_game():
	
	Global.score = 0
	$Player.gold = 0
	UpgradeManager.time_remaining = UpgradeManager.quotas[0][1]*60
	UpgradeManager.catch_chance_level[0] = 0
	UpgradeManager.strength_level[0] = 0
	UpgradeManager.bait_level[0] = 0
	UpgradeManager.rare_level[0] = 0
	
	
	
	await get_tree().create_timer(0.1).timeout
	#hide menu
	menu.hide()
	
	# enable everything
	InteractionManager.can_interact = true
	$Player.position = $SpawnPoint.position
	second_timer.start()
	$HUD.update_timer(UpgradeManager.time_remaining)

func you_win():
	'''for when the player reaches the quota of $50 000'''
	InteractionManager.can_interact = false
	pause_timer()
	
	update_new_highscore()
	# allow option to continue
	# show score
	# show most valuable fish caught this round
	Global.round_fanciest_fish

func game_over():
	update_new_highscore()
	
	# disable player
	InteractionManager.can_interact = false

func update_new_highscore():
	if Global.score > Global.high_score:
		Global.high_score = Global.score
		#save to json
	if UpgradeManager.current_quota > Global.highest_quota_reached:
		Global.highest_quota_reached = UpgradeManager.current_quota
func pause_timer():
	second_timer.paused = true
func unpause_timer():
	second_timer.paused = false

func show_menu() -> void:
	menu.show()

func _on_main_menu_new_game() -> void:
	new_game()
