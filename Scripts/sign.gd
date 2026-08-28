extends StaticBody2D

@export var box: PackedScene
@onready var interaction_area = $InteractionArea

const text : String = "Welcome to CryptoIsland!"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interaction_area.interact = Callable(self, "_on_interact")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_interact():
	var textbox = box.instantiate()
	get_tree().root.add_child(textbox)
	textbox.set_text(text)
	textbox.display_text()
	await textbox.closed
	await get_tree().create_timer(0.1).timeout
