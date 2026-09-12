extends CharacterBody2D

signal gold_updated(amount: int)

const speed = 75.0
var orientation = 0 # 0-3 ["down","up","right","left"]
var is_fishing = false
var is_reeling = false
var is_reading = false



var gold = 0

@export var fish_caught_panel: PackedScene
@export var question_display: PackedScene
@onready var animated_sprite_2d = $AnimatedSprite2D
@onready var fishing_timer = $FishingTimer
@onready var tile_marker = $AnimatedSprite2D/tileMarker
@onready var tileMap = get_parent().find_child("Layer0")
@onready var play_catch = $Catch
@onready var play_reel = $reeling
@onready var play_fish = $Fish
@onready var walking = $Walking








@export var step_sounds: Array[AudioStream] = [
	preload("uid://d0432sqs7rc4c"),
	preload("uid://bwlq8rjc6eg30"),
	preload("uid://bh55yj7px111b"),
	preload("uid://dvgewgvo2grv8"),
	preload("uid://cku2m1dmpn7cf"),
	preload("uid://dwah5gwpg68tc"),
	preload("uid://dbqayqsfm4uu4"),
	preload("uid://bhe27xy2wf62e"),
	
]

# Timer or distance tracker can control how often the sound plays
var step_timer: float = 0.0
@export var step_interval: float = 0.3

func _process(delta: float) -> void:
	var is_moving = velocity.length() > 0.0
	
	if is_moving:
		step_timer += delta
		if step_timer >= step_interval:
			play_random_step()
			step_timer = 0.0
	else:
		step_timer = step_interval # Reset so it plays immediately on the next step

func play_random_step() -> void:
	if step_sounds.is_empty():
		return
	# Pick a random sound from your list
	walking.stream = step_sounds.pick_random()
	walking.pitch_scale = randf_range(0.9, 1.1) # Optional: slight pitch variation
	walking.play(0.0)









func add_gold(amount: int):
	if amount>0:
		Global.score+=amount
		
	gold += amount
	gold_updated.emit(gold)
	#print(Global.score)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func reset():
	fishing_timer.stop()
	orientation = 0 
	is_fishing = false
	is_reeling = false
	is_reading = false

func cast_rod() -> void:
	'''Causes fisher to fish'''
	is_fishing = true
	animated_sprite_2d.animation = ["fish down", "fish up", "fish right", "fish left"][orientation]
	#await get_tree().create_timer(3.0).timeout
	#reel_in()
	
	if get_tile_data() == "water":
		play_fish.play(0.0)
		fishing_timer.start()
	else:
		await get_tree().create_timer(0.3).timeout

		retrieve()

func get_tile_data():
	var searchPosition = tileMap.local_to_map(tile_marker.global_position)
	var data = tileMap.get_cell_tile_data(searchPosition)
	if data:
		return data.get_custom_data("type")

func fish_chance_check():
	if not Global.player_disabled:
		if randi_range(1,100) <= UpgradeManager.catch_chance_levels[UpgradeManager.catch_chance_level[0]]:
			fishing_timer.stop()
			reel_in()
		


func reel_in()->void:
	is_reeling = true
	animated_sprite_2d.animation = ["pulling down", "pulling up", "pulling right", "pulling left"][orientation]
	animated_sprite_2d.play()
	
	play_reel.playing = true
	await get_tree().create_timer(2.0).timeout
	
	var fish 
	# reeling in begins
	# generate a fish to reel in based on rod abilities 
	var type
	if randi_range(1,1000) <= UpgradeManager.rare_levels[UpgradeManager.rare_level[0]]:
		type = Global.ultra_rare_fish_types.pick_random()
	elif randi_range(1,100) <= UpgradeManager.rare_levels[UpgradeManager.rare_level[0]]:
		type = Global.rare_fish_types.pick_random()
	else:
		type = Global.ordinary_fish_types.pick_random()
	
	var size: String 
	var random = randi_range(1,200)
	
	# generate size
	if random <= 1:
		size = "Titanic"
	elif random <= 3:
		size = "Infinitesimally Small"
	elif random <= 5:
		size = "Colossal"
	elif random <= 15:
		size = "Little"
	elif random <= 25:
		size = "Big"
	else:
		size = ""
	
	# generate rarity
	var bait_stats = UpgradeManager.bait_levels[UpgradeManager.bait_level[0]]
	var compiled_stats = [0,0,0,0,0,0,0,0]
	var rarity: String
	var rand = randi_range(1,100)
	
	for i in range(len(bait_stats)):
		if i != 0:
			compiled_stats[i] = bait_stats[i] + compiled_stats[i-1] 
		else:
			compiled_stats[i] = bait_stats[i]
	
	if rand <= compiled_stats[0]:
		rarity = "Basic"
	elif rand <= compiled_stats[1]:
		rarity = "Shimmering"
	elif rand <= compiled_stats[2]:
		rarity = "Glittering"
	elif rand <= compiled_stats[3]:
		rarity = "Glowing"
	elif rand <= compiled_stats[4]:
		rarity = "Divine"
	elif rand <= compiled_stats[5]:
		rarity = "Sigma"
	elif rand <= compiled_stats[6]:
		rarity = "Mythic"
	elif rand <= compiled_stats[7]:
		rarity = "Legendary"
	
	
	# the fish is generated
	fish = Global.Fish.new(type, rarity, size)
		
	# based on fish difficulty display math question
	var difficulty = fish.get_difficulty()
	var question_answer = QuestionManager.generate_question(difficulty)
	var question = question_answer[0]
	var answer = question_answer[1]
	var answered_correct = false
	var user_answer = ""
	var time_allowed = UpgradeManager.strength_levels[UpgradeManager.strength_level[0]]

	# allow user input for question
	# create scene and set properties
	var question_screen = question_display.instantiate()

	#add to tree
	get_tree().root.add_child(question_screen)
	
	# display text
	question_screen.display_question(question, time_allowed)
	
	# waits for panel to be closed
	user_answer = await question_screen.answered

	# is answer equal to string version of answer??
	answered_correct = str(answer) == user_answer
		
	# if you got the question add money equal to the fish to your account and display fish on screen
	play_reel.playing = false
	
	if answered_correct:
		retrieve(fish)
	else:
		retrieve()
	
func retrieve(fish = null)->void:
	
	animated_sprite_2d.play()
	animated_sprite_2d.animation = ["retrieve down", "retrieve up", "retrieve right", "retrieve left"][orientation]
	fishing_timer.stop()
	
	if fish:
		
		play_catch.play(0.0)
		# along with flavour text and value. Flavour text in special colour based on rarity
		var space = " "
		if fish.get_size() == "":
			space = ""
		
		var space2 = " "
		
		if fish.get_quality() == "Basic":
			space2 = ""
			
		var colour = Global.quality_colours[fish.get_quality()] 
		var name_colour = Global.rarity_colours[fish.get_rarity()]
		var num_stars = Global.quality_stars[fish.get_quality()] 
		
		var text =  "You caught a [color=" + colour + "]" + "★".repeat(num_stars) + space2 + fish.get_quality() +  "[/color] "+ fish.get_size()  + space  + "[color=" + str(name_colour) + "]"+ fish.get_name()  + "[/color]! It's worth [color=#006400]$" +str(fish.get_value())+"[/color]!\n\n"+fish.get_flavour() 
		
		# create scene and set properties
		var panel = fish_caught_panel.instantiate()
		
		# add fish image
		
		#add to tree
		get_tree().root.add_child(panel)
		panel.set_text(text)
		panel.set_image(fish.get_image())
		
		# display text
		panel.display_text()
		
		# waits for panel to be closed
		await panel.closed
		
		if fish.get_value() > Global.round_fanciest_fish.get_value():
			Global.round_fanciest_fish = fish
		
		add_gold(fish.get_value())
		
		
	await get_tree().create_timer(0.7).timeout
	
	is_reeling = false
	is_fishing = false
	InteractionManager.can_interact = true


func _fishing_state():
	
	if Input.is_action_just_pressed("fish") and not is_reeling:
		retrieve()
		

func _move_state(delta):
	velocity = Vector2.ZERO
	
	if Input.is_action_just_pressed("fish"):
		InteractionManager.can_interact = false
		cast_rod()
		return
	
	animated_sprite_2d.play()
		
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
		animated_sprite_2d.animation = "walk right"
		orientation = 2
		#print("moving right")
		tile_marker.position = Vector2(15.0, 0.0)
		
	elif Input.is_action_pressed("move_left"):
		velocity.x -= 1
		animated_sprite_2d.animation = "walk left"
		orientation = 3
		#print("moving left")
		tile_marker.position = Vector2(-15.0, 0.0)
		
	elif Input.is_action_pressed("move_down"):
		velocity.y += 1
		animated_sprite_2d.animation = "walk down"
		orientation = 0
		#print("moving down")
		
		tile_marker.position = Vector2(0.0, 15.0)
	
	elif Input.is_action_pressed("move_up"):
		velocity.y -= 1
		animated_sprite_2d.animation = "walk up"
		orientation = 1
		#print("moving up")
		
		tile_marker.position = Vector2(0.0, -15.0)
	else:
		# play idle animation
		animated_sprite_2d.animation = ["idle down", "idle up", "idle right", "idle left"][orientation]
		#print("idle")
	velocity = velocity * speed 
	move_and_slide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not Global.player_disabled:
		# IMPORTANT: This has to occurs first or else character will immediately retrieve when they cast the rod
		if is_fishing:
			_fishing_state()
			#print("just fished")
		
		elif InteractionManager.can_interact:
			_move_state(delta)
		else:
			animated_sprite_2d.play()
			animated_sprite_2d.animation = ["idle down", "idle up", "idle right", "idle left"][orientation]
	else:
		play_reel.playing = false
