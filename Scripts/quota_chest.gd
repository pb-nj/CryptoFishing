extends StaticBody2D

@export var pay_screen: PackedScene
@export var text : String

@onready var interaction_area = $InteractionArea
@onready var sprite = $AnimatedSprite2D
@onready var pop = $Pop

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	interaction_area.interact = Callable(self, "_on_interact")
	sprite.frame = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_interact():
	pop.play(0.0)
	$AnimatedSprite2D.play("default")
	await sprite.animation_finished
	var pay_interface = pay_screen.instantiate()
	get_tree().root.add_child(pay_interface)
	await pay_interface.closed
	$AnimatedSprite2D.play_backwards("default")
	await get_tree().create_timer(0.1).timeout
