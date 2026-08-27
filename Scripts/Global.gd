extends Node

const quality_modifiers = {
	"Basic" : 1,
	"Shimmering" : 2,
	"Glittering" : 4,
	"Glowing" : 13,
	"Divine" : 50,
	"Sigma" : 103
}

const quality_stars = {
	"Basic" : 0,
	"Shimmering" : 1,
	"Glittering" : 2,
	"Glowing" : 3,
	"Divine" : 4,
	"Sigma" : 5
}

const quality_colours = {
	"Basic" : "white",
	"Shimmering" : "#964B00",
	"Glittering" : "#D9DADB",
	"Glowing" : "#008689",
	"Divine" : "#FFFF00",
	"Sigma" : "#bc0c55"
}

const quality_difficulties = {
	"Basic" : 1,
	"Shimmering" : 2,
	"Glittering" : 3,
	"Glowing" : 4,
	"Divine" : 5,
	"Sigma" : 6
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

var upgrade_costs = [20,50,100,500,1000,2500,5000]

var catch_chance_levels = [
	4,8,12,16,20,24,28,32
]

var bait_levels = [
	[100,0,0,0,0,0],
	[85,15,0,0,0,0],
	[60,35,5,0,0,0],
	[30,35,30,5,0,0],
	[5,10,50,30,5,0],
	[0,5,10,50,30,5],
	[0,0,5,25,30,40],
	[0,0,0,5,30,65],
	[100000]
]

var durability_levels = [
	5,10,15,20,25,30,35,40
]

class Fish_type:
	
	var name: String
	var flavour: String
	var value: int
	var difficulty: int
	var image
	
	func _init(fish_name: String, fish_flavour: String, fish_value: int, fish_strength: int, fish_image) -> void:
		name = fish_name
		flavour = fish_flavour
		value = fish_value
		difficulty = fish_strength
		image = fish_image
	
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
	
	func _init(fish_type: Fish_type, fish_quality: String, fish_size: String):
		type = fish_type
		quality = fish_quality
		size = fish_size
		difficulty = type.get_difficulty() + quality_difficulties[quality] + size_difficulties[size]
		value = type.get_value()*quality_modifiers[quality]*size_modifiers[size]
	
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
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"))
]

var temp_array_ordinary = [
	Fish_type.new("Seaweed", "Maybe I should save this for dinner tonight if I manage to somehow pay off my debt...", 1, 0, "IMAGE"),
	Fish_type.new("Clownfish", "Unfortunately Nemo doesn't sell for much on the crypto market.", 4, 0, "IMAGE"),
	Fish_type.new("Starfish", "Wish upon this star with all my might that I'll get out of this 100 000$ debt that I'm in.", 7, 0, "IMAGE"),
	Fish_type.new("Guppy", "Awwwwwww it's so cute I could just squeez-\n...\n...hopefully it still sells for the same amount squished...", 9, 0, "IMAGE"),
	Fish_type.new("Pufferfish", "Evilbadguy will be happy about this, he mentionned wanting a lot of inflatable pufferfish for a 'prank' on one of his friends...", 10, 0, "IMAGE"),
	Fish_type.new("Bass", "I'm not going to make an instrument joke here. It's not funny.", 12, 0, "IMAGE"),
	Fish_type.new("Squid", "My wife used to like eating squid. Too bad she divorced me after I got into all this debt playing Genshin Impact...", 11, 0, "IMAGE"),
	Fish_type.new("Bottle of Lacika's Ooey Gooey Sauce", "Uhhhh...okay not opening this.", 14, 0, "IMAGE"),
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, "IMAGE"),
	Fish_type.new("Grey Shark", "DAMN IT ALMOST BIT OFF MY HAND! Must be worth a lot on the crypto market!", 25, 1, "IMAGE"),
]

var rare_fish_types = [
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"))
	
]

var temp_array_rare = [
	Fish_type.new("Treasure Chest", "Hey there's crypto gold in here! Wonder who would be dumb enough to drop this into the ocean.", 53, 2, "IMAGE"),
	Fish_type.new("Golden Guppy", "A guppy made of pure gold??? It's so soft it's somehow just as malluble as a normal guppy! The Golden Guppy tells you of an even rarer fish...the Golden Shark.", 48, 2, "IMAGE")
]

var ultra_rare_fish_types = [
	Fish_type.new("Lanternfish", "How deep did the fishing rod have to go to catch this?!", 15, 0, preload("res://Game Assets Cryptofishing/Fish Icons/tile_97.png"))
	
]

var temp_array_ultra_rare = [
	Fish_type.new("Golden Shark", "Woah! It's a shark made of literal gold, WTF!?!", 234, 3, "IMAGE")
]

var legendary_fish_types = [
	Fish_type.new("Endagered Golden Lobster", "I just ended a species...HELL YEAH! WITH THIS I'lL BE ABLE TO PAY OFF MY DEBT AND BUY A TEN THOUSAND WISHES ON GENSHIN IMPACT! WOOOOOOOOO!", 1000000, 1000, "IMAGE"),
]


# Math questions generator

func generate_question(difficulty):
	var question_answer = []
	if difficulty == 1:
		question_answer = generate_level_1()
	elif difficulty == 2:
		question_answer = generate_level_2()
	elif difficulty == 3:
		question_answer = generate_level_3()
	elif difficulty == 4:
		question_answer = generate_level_4()
	elif difficulty == 5:
		question_answer = generate_level_5()
	elif difficulty == 6:
		question_answer = generate_level_6()
	elif difficulty >= 7 and difficulty < 1000:
		question_answer = generate_level_7()
	elif difficulty >= 1000:
		question_answer = generate_level_1000()
	return question_answer

func generate_level_1():
	var a = 1
	var b = 1
	a = randi_range(1,9)
	b = randi_range(1,9)
	var question = str(a) + " + " + str(b)
	
	if randi_range(1,2) == 1:
		if b > a:
			var c = b 
			b = a
			a = c
		
		question = str(a) + " - " + str(b)
		b = -b

	return [question, a+b]

func generate_level_3():
	var a = 1
	var b = 1
	a = randi_range(10,99)
	b = randi_range(10,99)
	var question = str(a) + " + " + str(b)
	
	if randi_range(1,2) == 1:
		
		# ensures that we never go into negatives
		if b > a:
			var c = b 
			b = a
			a = c
			
		question = str(a) + " - " + str(b)
		b = -b
	
	if randi_range(1,100) == 1:
		question = "6" 
		a = 7
		b = 0
	if randi_range(1,100) == 1:
		question = "2"
		a = 4
		b = 0

	return [question, a+b]

func generate_level_2():
	var a = randi_range(3,9)
	var b = randi_range(3,9)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		while a%b != 0:
			a = randi_range(10,81)
		question = str(a)+ " / " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_4():
	var a = 1
	var b = 1
	a = randi_range(100,999)
	b = randi_range(100,999)
	var question = str(a) + " + " + str(b)
	
	if randi_range(1,2) == 1:
		
		# ensures that we never go into negatives
		if b > a:
			var c = b 
			b = a
			a = c
			
		question = str(a) + " - " + str(b)
		b = -b

	return [question, a+b]

func generate_level_5():
	var a = randi_range(7,20)
	var b = randi_range(7,20)
	var question = str(a) + " x " + str(b)
	var answer = a*b
	
	if randi_range(1,2) == 1:
		# division instead
		a = randi_range(99,300)
		b = randi_range(3,6)
		while a%b != 0:
			a = randi_range(99,300)
		question = str(a)+ " / " + str(b)
		answer = a/b
	
	return [question, answer]

func generate_level_6():
	var random = randi_range(1,3)
	var a = randi_range(5,9)
	var b = randi_range(5,9)
	var c = randi_range(5,9)
	var question = str(a) + " x " + str(b) + " x " + str(c)
	var answer = a*b*c
	
	if random == 1:
		a = randi_range(1,99)
		b = randi_range(50,200)
		c = randi_range(80,999)
		question = str(a) + " + " + str(b) + " + " + str(c)
		answer = a + b + c
	elif random == 2:
		a = randi_range(99,300)
		b = randi_range(5,10)
		question = str(a)+ " % " + str(b) + " (remainder)"
		answer = a%b
	
	return [question, answer]

func generate_level_7():
	var random = randi_range(1,100)
	
	var a
	var b
	
	var question = ""
	var answer = ""
	
	if random == 1:
		a = randi_range(1000,9999)
		b = randi_range(1000,9999)
		answer = a * b 
		question = str(a) + " x " + str(b) + " (the answer is "+ str(answer)  +")"
		
	elif random <=34:
		a = randi_range(3,6)
		question = str(a)+ "!"
		answer = a
		for i in range(2, a):
			answer = answer * i
			
	elif random <=67:
		var max = randi_range(7,9)
		b = randi_range(3,max-2)
		a = max - b
		
		question = str(a)+ "^" + str(b) 
		answer = a**b
	else:
		if randi_range(1,2) == 1:
			# sine
			
			var deg = 90 * randi_range(0,10)
			question = "sin(" + str(deg)+ ")"
			answer = sin(deg_to_rad(deg)) 
		else:
			var deg = 90 * randi_range(0,10)
			question = "cos(" + str(deg)+ ")"
			answer = cos(deg_to_rad(deg)) 
	
	return [question, answer]

func generate_level_1000():
	return ["This fish is the last of it's kind. By catching this fish you will render an entire species extinct. The question is 1 + 1. The choice is yours.", 2]

#func _ready():
	#for i in range(5):
	#	print(generate_question(randi_range(1,7)))
