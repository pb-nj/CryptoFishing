extends Node

var player_disabled = false

var high_quota = false
var new_high_score = false
var new_fancy_fish = false

var won = false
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
	"Glowing" : 12,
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
	"Little" : 3,
	"Infinitesimally Small": 8,
	"Big" : 3,
	"Colossal" : 10,
	"Titanic" : 20
}

const size_difficulties = {
	"" : 0,
	"Little" : 1,
	"Infinitesimally Small": 1,
	"Big" : 1,
	"Colossal" : 2,
	"Titanic" : 3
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
		
	func get_type():
		return type
	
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
	Fish_type.new("Seaweed", "Maybe I should save this for dinner tonight if I manage to somehow pay off my debt...", 3, 0, preload("uid://bjo3xuejkhxii"),"Common"),
	Fish_type.new("Bag of Chedder Jalapeño Cheetos", "Wait it's somehow still sealed?! How did this get tossed into the ocean?!", 12, 0, preload("uid://dcgxckjxfo31y"),"Common"),
	Fish_type.new("Ancient Book", "The title on the book says Tartuffe, it looks like some kind of french comedy play? Strange, maybe I should read it later...", 7, 0,  preload("uid://bkoibluldk8rj"),"Common"),
	Fish_type.new("Real Arya T-Shirt", "'I AM ARYA 4 REAL FOR SURE YES YES YES VERY TRUE I AM REAL'", 15, 0,  preload("uid://c26gbq6rd47jv"),"Common"),
	Fish_type.new("Crab", "Why the hell would a crab be on my fishing rod?!", 8, 0,  preload("uid://baaj04jrgxn2"),"Common"),
	Fish_type.new("Anglerfish", "How deep did the fishing rod have to go to catch this?! Oh it has a cute little light hanging off it's head!", 12, 0,  preload("uid://bhlc483746cda"),"Common"),
	Fish_type.new("Pufferfish", "Evilbadguy will be happy about this, he mentionned wanting a lot of pufferfish for a 'prank' on one of his friends...", 12, 0,  preload("uid://cyyaj42vvm351"),"Common"),
	Fish_type.new("Angelfish", "This cute little angel's not gonna save me from this island unfortunately.", 10, 0,  preload("uid://dgnfdcsf4rro4"),"Common"),
	Fish_type.new("Starfish", "Wish upon this star with all my might that I'll get out of this 50 000$ debt that I'm in.", 6, 0,  preload("uid://ckut42g5f0tqu"),"Common"),
	Fish_type.new("Sunfish", "Why is this guy called a sunfish? It's so chunky!", 15, 0,  preload("uid://u3xcpofvmi3p"),"Common"),
	Fish_type.new("Clownfish", "Fun fact: Did you know that clownfish always start their lives as male but can change their sex to female?", 8, 0,  preload("uid://b7n4qbht3tcqv"),"Common"),
	Fish_type.new("Krill", "So I've basically just caught more bait with my bait.", 4, 0,  preload("uid://dh38hvhxsgt30"),"Common"),
	Fish_type.new("Blue Tang", "Wait I just searched this guy up and apparently it's venomous!?", 12, 0,  preload("uid://crths5qq3v7w4"),"Common"),
	Fish_type.new("Boxfish", "Looks just like the origami boxes that you can fold and inflate!", 13, 0,  preload("uid://c86kjosf6to6n"),"Common"),
	Fish_type.new("Moon Jellyfish", "AHHHHHHHH- wait nvm this variety is not dangerous to humans.", 10, 0,  preload("uid://dax6exippxm83"),"Common"),
	Fish_type.new("Seahorse", "Aw these little things are so cute!", 16, 0,  preload("uid://qw4iftd8j8nb"),"Common"),
	Fish_type.new("Ocean Guppy", "Guppies are freshwater fish, wtf is this guy doing in the ocean?!", 7, 0,  preload("uid://j8s5aofr0twg"),"Common"),
	Fish_type.new("Yellow Watchman Goby", "What happened to the Yellow Watchwomen Gobies?", 9, 0,  preload("uid://c3iuk3wu8v2do"),"Common"),
	Fish_type.new("Striped Bass", "Bass is an umbrella term for electronic dance music and hip-hop genres built arou- oh wait the FISH, nevermind.", 14, 0,  preload("uid://cda5alsosrguh"),"Common"),
	Fish_type.new("Atlantic Bluefin Tuna", "I don't care what anyone else says, tuna sandwiches are the most EVIL REPUGNANT DISGUSTING ABHORRENT meal EVER created. Also where are the blue fins at, this guy clearly has yellow fins-", 13, 0,  preload("uid://culdc55e60gfe"),"Common"),
	Fish_type.new("D20", "The die lands with the 1 facing up, fortelling misfortune. WAIT NO ITS COCKED, I DEMAND A REROLL!", 7, 0,  preload("uid://37w35n3ooj03"),"Common"),
	Fish_type.new("Frog", "Ribbit.", 14, 0,  preload("uid://dk1uw1wo2jv4s"),"Common"),
	Fish_type.new("Slice of Gummy Worm Pizza", "MMMMMMMMMMMMMMMMMM IT LOOKS SO TASTY!! WAIT IT'S STUCK TO THE FISHING ROD! Lemme try and pull it of- OH MY GOD THE STICKY MELTED GUMMY WORM IS GETTING EVERYWHERE!", 10, 0,  preload("uid://j7ipgjqh42ws"),"Common"),
	Fish_type.new("Atlantic Salmon", "Hey this is just like the fish from that one popular fishing game! What was it called again? Webfishing?", 11, 0,  preload("uid://cd32tip30l1vs"),"Common"),
	Fish_type.new("Pack of Shin Ramyun", "Looks like the perfect 3am university student snack to eat with friends in your dorm!", 7, 0,  preload("uid://b2vrjgh4xmaqh"),"Common")
]

var rare_fish_types = [
	Fish_type.new("Grey Shark", "DAMN IT ALMOST BIT OFF MY HAND! Must be worth a lot on the crypto market!", 56, 2,  preload("uid://ca6rnbcafmkwf"),"Rare"),
	Fish_type.new("Treasure Chest", "Hey there's crypto gold in here! Wonder who would be dumb enough to drop this into the ocean.", 58, 2, preload("uid://dqf35115lfrpd"),"Rare"),
	Fish_type.new("Bottle of Lacika's Ooey Gooey Sauce", "Uhhhh...okay not opening this.",42, 1,  preload("uid://bhue2cql25dn0"),"Rare"),
	Fish_type.new("Squid", "My wife used to like eating squid. Too bad she divorced me after I started grinding Genshin Impact...", 49, 1,  preload("uid://dyfpx7ehnb3em"),"Rare"),
	Fish_type.new("Lobster", "The trolley is heading towards 5 Lobsters tied to the track, you can pull the level to redirect it to kill only 1 cat. Do you pull the lever? ", 45, 2,  preload("uid://bum5dofqkhbt"),"Rare"),
]


var ultra_rare_fish_types = [
	Fish_type.new("Golden Shark", "Woah! It's a shark made of literal gold, WTF!?!", 253, 3,  preload("uid://wvolw8yqwwro"),"Ultra-Rare"),
	Fish_type.new("Golden Lobster", "The trolley is heading towards 5 GOLDEN Lobsters tied to the track, you can pull the level to redirect it to kill only 1 GOLDEN cat. Do you pull the lever? ", 236, 3,  preload("uid://djer0klujxxvu"),"Ultra-Rare"),
	Fish_type.new("Blobfish", "Woah! This guy is AWESOME! Who in their right mind would they ever call this beautiful creature ugly?!", 250, 3,  preload("uid://b12u3khw5uxij"),"Ultra-Rare"),
	Fish_type.new("Nuclear Bomb", "There's a label on the bomb that reads 'WARNING: EXPLOSIVE, USE WITH CAUTION' ...why the hell is there a nuclear bomb in this ocean?", 261, 3,  preload("uid://cjwfblwgxo4gp"),"Ultra-Rare"),
	
]



#func _ready():
	#for i in range(5):
	#	print(generate_question(randi_range(1,7)))
