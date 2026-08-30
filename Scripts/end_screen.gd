extends CanvasLayer

@onready var message = $VBoxContainer/PanelContainer/VBoxContainer/Label
@onready var title = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer/Label
@onready var score = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer2/Label
@onready var quota = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer3/Label
@onready var fanciest_fish_image = $VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer4/HBoxContainer/PanelContainer2/PanelContainer/TextureRect
@onready var fanciest_fish_text =$VBoxContainer/PanelContainer/VBoxContainer/PanelContainer5/VBoxContainer/PanelContainer4/HBoxContainer/VBoxContainer/RichTextLabel

# create words that say if it's a new highscore/new highest quota
var losing_messages = [
	"Didn't make the quota huh, better luck next time!",
	
	"You really are 'sleeping with the fishes' now."
]

var winning_messages = [
	
]

func _ready():
	update_screen()

func display_win():
	pass

func display_loss():
	pass

func update_screen():
	var fish = Global.round_fanciest_fish 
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
	score.text = "SCORE: "+str(Global.score)
	quota.text = "QUOTA REACHED: "+str(UpgradeManager.current_quota)
	fanciest_fish_text.text = "TYPE: " + fish.get_name() +"\nRARITY: " + "[color=" + rarity_colour + "]" + fish.get_rarity()+"[/color]"+"\nQUALITY: "+ "[color=" + quality_colour + "]" + fish.get_quality() + space  + "★".repeat(num_stars) + bracket+ "[/color]"+"\nSIZE: "+ fish_size +"\nVALUE: [color=#006400]$"+str(fish.get_value()) +"[/color]"
	fanciest_fish_image.texture = Global.fanciest_fish.get_image()
