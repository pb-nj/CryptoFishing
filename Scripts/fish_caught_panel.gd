extends CanvasLayer

signal closed

@onready var text_label = $Control/PanelContainer/HBoxContainer/RichTextLabel
@onready var image_rect = $Control/PanelContainer/HBoxContainer/PanelContainer/TextureRect

var text_finished = false 
var text_tween : Tween

func set_text(text):
	text_label.text = text

func set_image(image):
	image_rect.texture = image

func _process(delta: float) -> void:
	if Global.player_disabled:
		queue_free()
		
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# text_label.set( "visible_characters", 0)
	# display_text()
	if Global.player_disabled:
		queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func display_text() -> void:
	InteractionManager.pause_timer()
	
	var duration = text_label.get_parsed_text().length() * 0.025
	
	text_tween = create_tween()
	text_tween.tween_property(text_label, "visible_characters", text_label.get_parsed_text().length(), duration)
	text_tween.finished.connect(_on_tween_finished)

func _on_tween_finished():
	text_finished = true
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("fish") or event.is_action_pressed("escape"):
		if text_finished:
			closed.emit()
			InteractionManager.unpause_timer()
			queue_free()
			
		else:
			text_tween.kill()
			text_label.set( "visible_characters", text_label.get_parsed_text().length())
			text_finished = true
			
