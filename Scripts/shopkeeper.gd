extends StaticBody2D

@export var shop: PackedScene

@onready var interaction_area = $InteractionArea
@onready var pop = $Pop

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interaction_area.interact = Callable(self, "_on_interact")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_interact():
	pop.play(0.0)
	
	var shopscreen = shop.instantiate()
	get_tree().root.add_child(shopscreen)
	
	await shopscreen.closed
	await get_tree().create_timer(0.1).timeout
