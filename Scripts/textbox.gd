extends CanvasLayer

signal closed

@onready var textbox = $PanelContainer/RichTextLabel

func set_text(new_text):
	textbox.text = new_text

var text_finished = false 
var text_tween : Tween

# Called every frame. 'delta' is the elapsed time since the previous frame.
func display_text() -> void:
	var duration = textbox.get_parsed_text().length() * 0.025
	
	text_tween = create_tween()
	text_tween.tween_property(textbox, "visible_characters", textbox.get_parsed_text().length(), duration)
	text_tween.finished.connect(_on_tween_finished)

func _on_tween_finished():
	text_finished = true
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("fish") or event.is_action_pressed("interact") or event.is_action_pressed("escape") :
		if text_finished:
			closed.emit()
			queue_free()
			
		else:
			text_tween.kill()
			textbox.set( "visible_characters", textbox.get_parsed_text().length())
			text_finished = true
