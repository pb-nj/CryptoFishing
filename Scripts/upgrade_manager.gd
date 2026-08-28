extends Node

@onready var player = get_tree().get_first_node_in_group("player")

var time_remaining = 60 *1
var current_quota = 0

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

var strength_levels = [
	5,10,15,20,25,30,35,40
]

var quotas = [
	[50, 5],
	[250, 5],
	[500, 5],
	[750, 5],
	[1000, 5],
	[1500, 5],
	[3000, 5],
	[7000, 5],
	[10000, 5],
	[15000, 5],
	[50000, 10],
	
]

func player_pays(amount):
	player.add_gold(-amount)

func get_player_gold():
	return player.gold

func can_pay_quota() -> bool:
	return player.gold >= quotas[current_quota][0]

func quota_paid():
	player_pays(get_current_quota())
	current_quota += 1
	time_remaining += quotas[current_quota][1]*60

func get_current_quota() -> int:
	return quotas[current_quota][0]

func _ready():
	for i in range(100):
		if i>=len(quotas):
			var previous_quota = quotas[i-1]
			if i> 15:
				quotas.append([round(1.2*previous_quota[0]),10])
			else:
				quotas.append([round(1.5*previous_quota[0]),10])
	#print(quotas)
	#await get_tree().create_timer(5.0).timeout
	#player_pays(50)
