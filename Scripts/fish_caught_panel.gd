extends Control

@onready var text_label = $PanelContainer/HBoxContainer/RichTextLabel
@onready var image_rect = $PanelContainer/HBoxContainer/PanelContainer/TextureRect

var text_skipped = false
var text_finished = false 
var text_tween : Tween

func set_text(text):
	text_label.text = text
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text_label.set( "visible_characters", 0)
	display_text()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func display_text() -> void:
	var duration = text_label.text.length() * 0.02
	
	text_tween = create_tween()
	text_tween.tween_property(text_label, "visible_characters", text_label.text.length(), duration)
	text_tween.finished.connect(_on_tween_finished)

func skip_text():
	text_skipped = true
	text_tween.kill()
	text_label.set( "visible_characters", text_label.length())

func _on_tween_finished():
	text_finished = true
	
	
