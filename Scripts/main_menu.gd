extends CanvasLayer

signal new_game
signal sound_toggled(result: bool)

@onready var high_score = $Stats/VBoxContainer/PanelContainer/Label
@onready var fanciest_fish_text = $Stats/VBoxContainer/PanelContainer2/VBoxContainer/RichTextLabel
@onready var fanciest_fish_image = $Stats/VBoxContainer/PanelContainer2/VBoxContainer/PanelContainer2/PanelContainer/TextureRect
@onready var highest_quota_reached = $Stats/VBoxContainer/PanelContainer3/Label

func _ready():
	update_main_menu()

func update_main_menu():
	var fish = Global.fanciest_fish 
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
	high_score.text = "HIGH SCORE: "+str(Global.high_score)
	highest_quota_reached.text = "HIGHEST QUOTA REACHED: "+str(Global.highest_quota_reached)
	fanciest_fish_text.text = "TYPE: " + fish.get_name() +"\nRARITY: " + "[color=" + rarity_colour + "]" + fish.get_rarity()+"[/color]"+"\nQUALITY: "+ "[color=" + quality_colour + "]" + fish.get_quality() + space  + "★".repeat(num_stars) + bracket+ "[/color]"+"\nSIZE: "+ fish_size +"\nVALUE: [color=#006400]$"+str(fish.get_value()) +"[/color]"
	fanciest_fish_image.texture = Global.fanciest_fish.get_image()
	

#You caught a [color=" + colour + "]" + "★".repeat(num_stars) + space2 + fish.get_quality() +  "[/color] "+ fish.get_size()  + space  + "[color=" + str(name_colour) + "]"+ fish.get_name()  + "[/color]! It's worth [color=#006400]$" +str(fish.get_value())+"[/color]!\n\n"+fish.get_flavour() 


func _on_new_game_pressed() -> void:
	new_game.emit()


func _on_check_button_toggled(toggled_on: bool) -> void:
	sound_toggled.emit(toggled_on)
