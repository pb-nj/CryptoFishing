extends CanvasLayer

signal button_pressed

@onready var message = $VBoxContainer/PanelContainer/VBoxContainer/Label
@onready var title = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer/Label
@onready var score = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer2/Label
@onready var quota = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer3/Label
@onready var fanciest_fish_image = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer4/HBoxContainer/PanelContainer2/PanelContainer/TextureRect
@onready var fanciest_fish_text =$VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer4/HBoxContainer/VBoxContainer/RichTextLabel
@onready var button = $VBoxContainer/Button
@onready var catch_text = $PanelContainer2/Label


# create words that say if it's a new highscore/new highest quota

# IMPORTANT NOTE winning and losing messages shouldn't be too long or it breaks the text
var losing_messages = [
	"Didn't make the next quota huh, better luck next time!",
	"Friendly Tip: Hack into the game system and rig it to give you Legendary Ultra-Rare Titanic fish every catch.",
	"You really are 'sleeping with the fishes' now.",
	"90% of gamblers quit before they win big, KEEP FISHING!",
	"This run was clearly just bad luck and variance. One of these days your luck will improve!"
]

var winning_messages = [
	"You managed to pay off your debt to Evilbadguy and escape Cryptoisland!\nYou did so well that Evilbadguy even offered you a permenant fishing position on the island!"
]

func _ready():
	pass

func display_win():
	title.set("theme_override_colors/font_color", Color("3b9b00ff"))
	title.text = "YOU WIN!"
	message.text = winning_messages.pick_random()
	button.text = "ENDLESS MODE"
	update_screen()
	

func display_loss():
	title.text = "GAME OVER!"
	title.set("theme_override_colors/font_color", "#FF0000")
	message.text = losing_messages.pick_random()
	button.text = "MAIN MENU"
	update_screen()

func update_screen():
	var fish = Global.round_fanciest_fish 
	var high_score = ""
	var high_quota = ""
	
	if Global.new_high_score:
		high_score = " (new highscore!)"
		
	if Global.high_quota:
		high_quota = " (new highest quota reached!)"
	
	score.text = "SCORE: "+str(Global.score)+high_score
	quota.text = "QUOTA REACHED: "+str(UpgradeManager.current_quota)+high_quota
	
	if Global.new_fancy_fish:
		catch_text.text = "New Record!"
	else:
		catch_text.text = "Nice Catch!"
	
	var rarity_colour = Global.rarity_colours[fish.get_rarity()]
	var quality_colour = Global.quality_colours[fish.get_quality()]
	var space = " ("
	var bracket = ")"
	var num_stars = Global.quality_stars[fish.get_quality()]
	var fish_size = fish.get_size()
	if fish_size == "":
		fish_size = "Regular"
	if fish.get_quality() == "Basic":
		space = ""
		bracket = ""
	fanciest_fish_text.text = "TYPE: " + fish.get_name() +"\nRARITY: " + "[color=" + rarity_colour + "]" + fish.get_rarity()+"[/color]"+"\nQUALITY: "+ "[color=" + quality_colour + "]" + fish.get_quality() + space  + "★".repeat(num_stars) + bracket+ "[/color]"+"\nSIZE: "+ fish_size +"\nVALUE: [color=#006400]$"+str(fish.get_value()) +"[/color]"
	fanciest_fish_image.texture = fish.get_image()
	
	update_new_highscore()

func update_new_highscore():
	if Global.score > Global.high_score:
		Global.high_score = Global.score
		
	if UpgradeManager.current_quota > Global.highest_quota_reached:
		Global.highest_quota_reached = UpgradeManager.current_quota
	
	if Global.round_fanciest_fish.get_value()>Global.fanciest_fish.get_value():
			Global.fanciest_fish = Global.round_fanciest_fish
			
	save_data()

func _on_button_pressed() -> void:
	
	button_pressed.emit()
	queue_free()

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
