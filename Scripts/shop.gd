extends CanvasLayer
signal closed

@export var shop_item: PackedScene
@onready var horozontal_container = $PanelContainer/VBoxContainer/HBoxContainer
@onready var purchase = $ItemBought

var items = []

func _ready():
	for upgrade in UpgradeManager.upgrades:
		var new_item = shop_item.instantiate()
		horozontal_container.add_child(new_item)
		new_item.set_linked_upgrade(upgrade)
		new_item.ready_up()
		new_item.upgraded.connect(update_items)
		items.append(new_item)
		#print_tree_pretty()

func update_items():
	purchase.play(0.0)
	#print("updating items")
	for item in items:
		item.update_upgrade()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") or event.is_action_pressed("escape")  :
		closed.emit()
		queue_free()


func _on_texture_button_pressed() -> void:
	closed.emit()
	queue_free()
