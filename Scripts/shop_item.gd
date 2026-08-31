extends Control

signal upgraded

@onready var upgrade_title = $VBoxContainer2/PanelContainer/VBoxContainer/PanelContainer2/Label
@onready var upgrade_image = $VBoxContainer2/PanelContainer/VBoxContainer/PanelContainer/TextureRect
@onready var upgrade_button = $VBoxContainer2/Button


var linked_upgrade: UpgradeManager.Upgrade

# Called when the node enters the scene tree for the first time.
func ready_up() -> void:
	update_upgrade()

func set_linked_upgrade(new_upgrade:UpgradeManager.Upgrade):
	linked_upgrade = new_upgrade

func update_upgrade():
	upgrade_image.texture = linked_upgrade.get_image()
	upgrade_title.text = linked_upgrade.get_upgrade_text()
	upgrade_button.text = linked_upgrade.get_upgrade_cost()
	upgrade_button.disabled = not linked_upgrade.can_upgrade()
	#print("upgraded")


func _on_button_pressed() -> void:
	linked_upgrade.upgrade()
	update_upgrade()
	upgraded.emit()
