extends Node

@onready var second_timer = $SecondTimer
@onready var menu = $MainMenu
@onready var waves = $Waves
@onready var wind = $Wind
@onready var seagulls = $Seagulls
@onready var music = $Music



@export var end_screen: PackedScene
var loading_disabled = false

func _ready():
	InteractionManager.can_interact = false
	load_data()
	menu.update_main_menu()
	
func load_data():
	var data : Array
	if not FileAccess.file_exists("user://savegame.save") or loading_disabled:
		data = [0,0,"Basic","","None","-1"]
	else:
		var save_file = FileAccess.open("user://savegame.save", FileAccess.READ)
		var json_string = save_file.get_line()
		var json = JSON.new()
		json.parse(json_string)
		data = json.data
	
	Global.high_score = int(data[0])
	Global.highest_quota_reached = int(data[1])
	var quality = data[2]
	var fish_size = data[3]
	var fish_rarity = data[4]
	var fish_type_index = data[5]
	if fish_rarity == "None":
		# it is a fish of nothing rarity
		Global.fanciest_fish = Global.Fish.new(Global.nothing_type,quality,fish_size)
	elif fish_rarity == "Common":
		Global.fanciest_fish = Global.Fish.new(Global.ordinary_fish_types[fish_type_index],quality,fish_size)
	elif fish_rarity == "Rare":
		Global.fanciest_fish = Global.Fish.new(Global.rare_fish_types[fish_type_index],quality,fish_size)
	elif fish_rarity == "Ultra-Rare":
		Global.fanciest_fish = Global.Fish.new(Global.ultra_rare_fish_types[fish_type_index],quality,fish_size)
		




func _on_player_gold_updated(amount: int) -> void:
	update_new_highscore()
	$HUD.set_gold(amount)


func _on_second_timer_timeout() -> void:
	
		
	if UpgradeManager.time_remaining > 0:
		UpgradeManager.time_remaining -= 1
		
		
		update_timer()
	elif UpgradeManager.time_remaining == 0:
		second_timer.stop()
		game_over()

func update_timer():
	$HUD.update_timer(UpgradeManager.time_remaining)

func new_game():
	
	
	Global.score = 0
	Global.won = false
	Global.round_fanciest_fish = Global.Fish.new(Global.nothing_type, "Basic", "")
	Global.high_quota = false
	Global.new_high_score = false
	Global.new_fancy_fish = false
	
	$Player.gold = 0
	UpgradeManager.time_remaining = UpgradeManager.quotas[0][1]*60
	UpgradeManager.catch_chance_level[0] = 0
	UpgradeManager.strength_level[0] = 0
	UpgradeManager.bait_level[0] = 0
	UpgradeManager.rare_level[0] = 0
	UpgradeManager.current_quota = 0
	UpgradeManager.money_paid = 0
	
	
	
	await get_tree().create_timer(0.1).timeout
	#hide menu
	menu.hide()
	
	# enable everything
	Global.player_disabled = false
	InteractionManager.disabled = false
	InteractionManager.can_interact = true
	$Player.position = $SpawnPoint.position
	$Player.reset()
	second_timer.start()
	$HUD.update_timer(UpgradeManager.time_remaining)
	$HUD.set_gold($Player.gold, true)

func you_win():
	'''for when the player reaches the quota of $50 000'''
	InteractionManager.can_interact = false
	InteractionManager.disabled = true
	
	pause_timer()
	
	# show you win screen
	Global.won = true
	var win_screen = end_screen.instantiate()
	get_tree().root.add_child(win_screen)
	win_screen.display_win()
	win_screen.button_pressed.connect(undisable)
	

func game_over():
	
	
	# disable player
	InteractionManager.can_interact = false
	Global.player_disabled = true
	
	# show gameover screen
	var gameover_screen = end_screen.instantiate()
	get_tree().root.add_child(gameover_screen)
	gameover_screen.display_loss()
	#gameover_screen.queue_free()
	gameover_screen.button_pressed.connect(show_menu)


func pause_timer():
	
	second_timer.paused = true

func undisable():
	InteractionManager.disabled = false

func unpause_timer():
	
	second_timer.paused = false
	

func show_menu() -> void:
	$Player.position = $SpawnPoint.position
	menu.show()
	menu.update_main_menu()

func _on_main_menu_new_game() -> void:
	new_game()
	


func _on_main_menu_sound_toggled(result: bool) -> void:
	var bus_idx = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(bus_idx, not result)

func update_new_highscore():
	if Global.score > Global.high_score:
		Global.high_score = Global.score
		Global.new_high_score = true
		
		
	if UpgradeManager.current_quota > Global.highest_quota_reached:
		Global.highest_quota_reached = UpgradeManager.current_quota
		Global.high_quota = true
	
	if Global.round_fanciest_fish.get_value()>Global.fanciest_fish.get_value():
		Global.fanciest_fish = Global.round_fanciest_fish
		Global.new_fancy_fish = true
			
	save_data()

func save_data():
	var high_score = Global.high_score
	var highest_quota_reached = Global.highest_quota_reached
	var quality = Global.fanciest_fish.get_quality()
	var fish_size = Global.fanciest_fish.get_size()
	var fish_rarity = Global.fanciest_fish.get_rarity()
	var fish_type_index : int
	if fish_rarity == "None":
		# it is a fish of nothing rarity
		fish_type_index = -1
	elif fish_rarity == "Common":
		fish_type_index =Global.ordinary_fish_types.find(Global.fanciest_fish.get_type())
	elif fish_rarity == "Rare":
		fish_type_index =Global.rare_fish_types.find(Global.fanciest_fish.get_type())
	elif fish_rarity == "Ultra-Rare":
		fish_type_index = Global.ultra_rare_fish_types.find(Global.fanciest_fish.get_type())
	
	var data = [high_score,highest_quota_reached,quality,fish_size,fish_rarity,fish_type_index]
	var json_string = JSON.stringify(data)
	var save_file = FileAccess.open("user://savegame.save", FileAccess.WRITE)
	save_file.store_line(json_string)
