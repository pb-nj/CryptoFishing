extends CanvasLayer

@onready var money = $HBoxContainer/MoneyContainer/Money
@onready var added_money = $HBoxContainer/Added_money
@onready var time_remaining = $PanelContainer/VBoxContainer/timeLeft
@onready var quota_label = $PanelContainer/VBoxContainer/Quota

var total_money = 0
var change = 0

func _ready() -> void:
	money.text = "$0"
	time_remaining.set("theme_override_colors/font_color", Color("ffffffff"))

func update_quota_cost():
	quota_label.text = "Next Quota: $" + str(UpgradeManager.get_current_quota())

func update_timer(new_time: int):
	update_quota_cost()
	
	if new_time == 0:
		time_remaining.set("theme_override_colors/font_color", Color("ff0000"))
		time_remaining.text = "0:00"
	else:
		
		# adjusting colour
		if new_time < 60:
			time_remaining.set("theme_override_colors/font_color", Color("ffff00"))
		else:
			time_remaining.set("theme_override_colors/font_color", Color("ffffffff"))
		
		# updating time
		var minutes = new_time/60
		var seconds = new_time%60
		var zero = ""
		
		if seconds < 10:
			zero = "0"
		
		time_remaining.text =str(minutes) +":"+ zero+ str(seconds)
		

func set_gold(amount: int, animation = false):
	money.text = "$" + str(amount) 
	change = amount - total_money
	total_money = amount 
	if not animation:
		
		if change >= 0:
			added_money.text = "+$" + str(change) 
			added_money.set("theme_override_colors/font_color", Color("006400"))
		elif change < 0:
			added_money.text = "-$" + str(abs(change)) 
			added_money.set("theme_override_colors/font_color", "#ff0000")
			
		if $AnimationPlayer.is_playing():
			$AnimationPlayer.stop()
		$AnimationPlayer.play("add_money")
