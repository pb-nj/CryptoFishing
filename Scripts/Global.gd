extends Node

var player_disabled = false

var score = 0
var high_score = 0
var highest_quota_reached = 0
#var fishie = Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this??????!", 15, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"),"Ultra-Rare")
var nothing_type = Fish_type.new("Nothing", "", 0, 0, preload("uid://2g7yij54c22v"),"None")
var fanciest_fish = Fish.new(nothing_type, "Basic", "")
var round_fanciest_fish = Fish.new(nothing_type, "Basic", "")

# rarities: Common, Rare, Ultra-Rare
const rarity_colours = {
	"None": "white",
	"Common": "white",
	"Rare": "#4169E1",
	"Ultra-Rare": "Purple"
}

const quality_modifiers = {
	"Basic" : 1,
	"Shimmering" : 2,
	"Glittering" : 4,
	"Glowing" : 13,
	"Divine" : 50,
	"Sigma" : 103,
	"Mythic": 502,
	"Legendary": 2000
}

const quality_stars = {
	"Basic" : 0,
	"Shimmering" : 1,
	"Glittering" : 2,
	"Glowing" : 3,
	"Divine" : 4,
	"Sigma" : 5,
	"Mythic": 6,
	"Legendary": 7
}

const quality_colours = {
	"Basic" : "#964B00",
	"Shimmering" : "white",
	"Glittering" : "#D9DADB",
	"Glowing" : "#008689",
	"Divine" : "#FFFF00",
	"Sigma" : "#bc0c55",
	"Mythic": "#800080",
	"Legendary": "#FFFF00"
}

const quality_difficulties = {
	"Basic" : 1,
	"Shimmering" : 2,
	"Glittering" : 3,
	"Glowing" : 4,
	"Divine" : 5,
	"Sigma" : 6,
	"Mythic": 7,
	"Legendary": 8
}

const size_modifiers = {
	"" : 1,
	"Little" : 2,
	"Infinitesimally Small": 9,
	"Big" : 2,
	"Colossal" : 9
}

const size_difficulties = {
	"" : 0,
	"Little" : 0,
	"Infinitesimally Small": 1,
	"Big" : 0,
	"Colossal" : 1
}


class Fish_type:
	
	var name: String
	var flavour: String
	var value: int
	var difficulty: int
	var image
	var rarity: String
	
	func _init(fish_name: String, fish_flavour: String, fish_value: int, fish_strength: int, fish_image, fish_rarity: String) -> void:
		name = fish_name
		flavour = fish_flavour
		value = fish_value
		difficulty = fish_strength
		image = fish_image
		rarity = fish_rarity
	
	func get_rarity():
		return rarity
	
	func get_name():
		return name
	
	func get_flavour():
		return flavour
	
	func get_value():
		return value
	
	func get_difficulty():
		return difficulty 
	
	func get_image():
		return image

class Fish:
	
	var type: Fish_type 
	var quality: String 
	var size: String
	var difficulty: int
	var value: int
	var full_name: String
	var rarity: String
	
	func _init(fish_type: Fish_type, fish_quality: String, fish_size: String):
		type = fish_type
		quality = fish_quality
		size = fish_size
		difficulty = type.get_difficulty() + quality_difficulties[quality] + size_difficulties[size]
		value = type.get_value()*quality_modifiers[quality]*size_modifiers[size]
		
	
	func get_rarity():
		return type.get_rarity()
	
	func get_name():
		return type.get_name()
	
	func get_quality():
		return quality
	
	func get_size():
		return size
	
	func get_flavour():
		return type.get_flavour()
	
	func get_image():
		return type.get_image()
	
	func get_difficulty():
		return difficulty 
	
	func get_value():
		return value

var ordinary_fish_types = [
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"),"Common")
]

var temp_array_ordinary = [
	Fish_type.new("Seaweed", "Maybe I should save this for dinner tonight if I manage to somehow pay off my debt...", 1, 0, "IMAGE","Common"),
	Fish_type.new("Clownfish", "Unfortunately Nemo doesn't sell for much on the crypto market.", 4, 0, "IMAGE","Common"),
	Fish_type.new("Starfish", "Wish upon this star with all my might that I'll get out of this 100 000$ debt that I'm in.", 7, 0, "IMAGE","Common"),
	Fish_type.new("Guppy", "Awwwwwww it's so cute I could just squeez-\n...\n...hopefully it still sells for the same amount squished...", 9, 0, "IMAGE","Common"),
	Fish_type.new("Pufferfish", "Evilbadguy will be happy about this, he mentionned wanting a lot of inflatable pufferfish for a 'prank' on one of his friends...", 10, 0, "IMAGE","Common"),
	Fish_type.new("Bass", "I'm not going to make an instrument joke here. It's not funny.", 12, 0, "IMAGE","Common"),
	Fish_type.new("Squid", "My wife used to like eating squid. Too bad she divorced me after I got into all this debt playing Genshin Impact...", 11, 0, "IMAGE","Common"),
	Fish_type.new("Bottle of Lacika's Ooey Gooey Sauce", "Uhhhh...okay not opening this.", 14, 0, "IMAGE","Common"),
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, "IMAGE","Common"),
	Fish_type.new("Grey Shark", "DAMN IT ALMOST BIT OFF MY HAND! Must be worth a lot on the crypto market!", 25, 1, "IMAGE","Common"),
]

var rare_fish_types = [
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 20, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"),"Rare")
	
]

var temp_array_rare = [
	Fish_type.new("Treasure Chest", "Hey there's crypto gold in here! Wonder who would be dumb enough to drop this into the ocean.", 53, 2, "IMAGE","Rare"),
	Fish_type.new("Golden Guppy", "A guppy made of pure gold??? It's so soft it's somehow just as malluble as a normal guppy! The Golden Guppy tells you of an even rarer fish...the Golden Shark.", 48, 2, "IMAGE","Rare")
]

var ultra_rare_fish_types = [
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this??????!", 30, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"),"Ultra-Rare")
	
]

var temp_array_ultra_rare = [
	Fish_type.new("Golden Shark", "Woah! It's a shark made of literal gold, WTF!?!", 234, 3, "IMAGE","Ultra-Rare")
]




#func _ready():
	#for i in range(5):
	#	print(generate_question(randi_range(1,7)))
