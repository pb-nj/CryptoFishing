extends CanvasLayer

signal closed

@onready var button = $PanelContainer/VBoxContainer/Button
@onready var purchase = $ItemBought

func update_button():
	# disable button if there isn't enough money
	if UpgradeManager.can_pay_quota():
		button.disabled = false
	else:
		button.disabled = true
	
	# update button text to current quota text
	button.text = "Pay $"+str(UpgradeManager.get_current_quota())

func _ready():
	update_button()
	
func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("interact") or event.is_action_pressed("escape")) and not InteractionManager.disabled:
		closed.emit()
		queue_free()


func _on_button_pressed() -> void:
	purchase.play(0.0)
	UpgradeManager.quota_paid()
	update_button()
