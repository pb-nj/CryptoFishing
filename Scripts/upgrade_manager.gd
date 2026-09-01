extends Node

@onready var player = get_tree().get_first_node_in_group("player")
@onready var main = get_tree().get_first_node_in_group("main_scene")

var time_remaining = 0
var current_quota = 0
var money_paid = 0

var catch_chance_level = [0]
var strength_level = [0]
var bait_level = [0]
var rare_level = [0]

var catch_chance_levels = [8,11,14,18,23,28,33,37,41,45,50]

var rare_levels = [1,2,4,10,15,20,25]

var bait_levels = [
	[100,0,0,0,0,0,0,0],
	[75,25,0,0,0,0,0,0], # 20
	[55,40,5,0,0,0,0,0], # 50
	[30,35,30,5,0,0,0,0], # 150
	[15,20,50,15,0,0,0,0], # 250
	[5,15,55,25,0,0,0,0], # 500
	[0,15,50,30,5,0,0,0], # 750
	[0,5,40,40,15,0,0,0], #1000

	[0,0,25,45,30,0,0,0], # 2000
	[0,0,10,50,35,5,0,0], # 3000
	[0,0,5,25,55,15,0,0], # 5000
	[0,0,0,25,45,30,0,0], # 7500

	[0,0,0,10,45,40,5,0], #7500
	[0,0,0,5,30,55,10,0], #10 000
	[0,0,0,0,15,70,15,0], # 20 000
	[0,0,0,0,5,75,20,0], # 40 000
	[0,0,0,0,0,60,35,5], # 80 000
	[0,0,0,0,0,15,80,5],
	[0,0,0,0,0,5,85,10],
	[0,0,0,0,0,0,80,20],
	[0,0,0,0,0,0,55,45],
	
]

var strength_levels = [3,4,5,7,9,12,15]

var quotas = [
	[10,2.5],
	[25,2.5], # 10
	[60, 2.5],
	[100,2.5],
	[180, 2.5],
	[300,2.5],
	[400, 2.5],
	[600, 2.5],
	[2000, 5],
	[4000, 5],
	[6000, 5],
	[9000, 5],
	[12000, 5],
	[15000, 5],
	[20000, 5],
	[50000, 10],
	[80000, 10],
	[120000, 10],
	[180000, 10],
	[300000, 10],
	[500000, 10],
	[750000, 10],
	
]


class Upgrade:
	
	var name: String # ie upgrade bait or chance of rare fish...
	var upgrade_costs: Array
	var in_seconds: bool
	var related_levels: Array
	var related_level: Array
	var level_scaling: int
	var price_scaling: float
	var image
	
	# if the related upgrade levels is larger than inputted upgrade costs, the upgrade costs is added onto by 
	# multiplying the last upgrade cost. If it is infinite it adds 1000 items to the related array and to
	# the costs array to compensate. The in_seconds will display different title for upgrades
	
	# costs have one less item than levels, an issue
	func _init(upgrade_name: String, upgrade_image, costs: Array, levels: Array, level: Array, pricescale: float, levelscale:int = 0, is_in_seconds = false, is_infinite: bool = false) -> void:
		name = upgrade_name
		upgrade_costs = costs
		related_levels = levels
		related_level = level
		level_scaling = levelscale
		price_scaling = pricescale
		in_seconds = is_in_seconds
		image = upgrade_image
		
		if is_infinite:
			_add_levels(related_levels)
		_add_upgrade_costs()
	
	func upgrade():
		if not len(related_levels) == related_level[0]+1:
			UpgradeManager.player_pays(upgrade_costs[related_level[0]])
			related_level[0] += 1
	
	func get_image():
		return image
	
	func get_upgrade_text()->String:
		if related_level[0]+1 == len(related_levels):
			return name + "   "+str(related_level[0])
		else:
			if in_seconds:
				return name + "   " + str(related_levels[related_level[0]]) + "s → " + str(related_levels[related_level[0]+1]) +"s"
			else:
				return name + "   " + str(related_level[0]) + " → " + str(related_level[0]+1)
	
	func can_upgrade()->bool:
		if not len(related_levels) == related_level[0]+1:
			return (UpgradeManager.player.gold >= upgrade_costs[related_level[0]])
		else:
			return false
	
	func get_upgrade_cost()->String:
		if related_level[0]+1 == len(related_levels):
			return "max"
		else:
			return "$" + str(int(upgrade_costs[related_level[0]]))
	
	func _add_levels(array: Array):
		for i in range(100):
			if i>=len(array):
				var previous_value = array[i-1]
				array.append(level_scaling+previous_value)
	
	func _add_upgrade_costs():
		# for the length of the related levels which is one more than upgrade costs
		
		var upgrades_needed = len(related_levels) - len(upgrade_costs) - 1
		
		for i in range(upgrades_needed):
			var previous_value = upgrade_costs[-1]
			upgrade_costs.append(round(price_scaling*previous_value))

var upgrades = [
	Upgrade.new("Upgrade Bait", preload("uid://cwt422icgl3e8"),[20,50,150,250,500,750,1000,2000,3000,5000,7500,10000,13000,30000,60000,90000], bait_levels, bait_level,1.5),
	Upgrade.new("Rod Strength",preload("uid://3s1ukyfielpp"), [20,50,150,300,500,750,1000,2000,3000,5000,10000], strength_levels, strength_level,1.3,4,true,true),
	Upgrade.new("Catch Chance",preload("uid://fsubh4d8ilyw"), [20,50,150,750,1500,5000], catch_chance_levels, catch_chance_level,2.0),
	Upgrade.new("Rarer Fish",preload("uid://2bvpe5jpc0cj"), [300,1500,7500,15000,25000,50000], rare_levels, rare_level,1.0),
]

func player_pays(amount):
	player.add_gold(-amount)

func get_player_gold():
	return player.gold

func can_pay_quota() -> bool:
	return player.gold >= quotas[current_quota][0]

func quota_paid():
	player_pays(get_current_quota())
	money_paid += get_current_quota()
	#print(str(money_paid))
	if money_paid >= 50000 and not Global.won:
		main.you_win()
	current_quota += 1
	time_remaining += quotas[current_quota][1]*60
	main.update_timer()
	

func get_current_quota() -> int:
	return quotas[current_quota][0]

func _ready():
	await get_tree().create_timer(5.0).timeout
	for i in range(100):

		var previous_quota = quotas[-1]
		
		quotas.append([int(round(1.2*previous_quota[0])),10])
		
	#print(quotas)
	
	#player_pays(50)
	#print(upgrades[0].name)
	#print(upgrades[0].related_levels)
	#print(upgrades[0].upgrade_costs)
	#print(upgrades[3].related_level)
	#print(upgrades[3].level_scaling)
	#print(upgrades[3].price_scaling)
	#print(upgrades[3].in_seconds)
	#print(upgrades[3].can_upgrade())
	#print(upgrades[3].get_upgrade_cost())
	#print(upgrades[3].get_upgrade_text())
	#upgrades[3].upgrade()
	
	
	
