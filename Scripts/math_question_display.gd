extends CanvasLayer

signal answered(answer)

@onready var input_text = $PanelContainer/VBoxContainer/LineEdit
@onready var question_text = $PanelContainer/VBoxContainer/PanelContainer3/Label
@onready var timer_text = $PanelContainer2/Label
@onready var timer = $TimeRemaining
@onready var progress_bar = $ProgressBar
@onready var second_timer = $SecondTimer

var total_time = 0

func _ready():
	if Global.player_disabled:
		queue_free()
	input_text.grab_focus()
	
	display_question("is the earth flat?", 3)

func _process(delta):
	if Global.player_disabled:
		queue_free()
	progress_bar.value = timer.time_left

func display_question(question: String, time: int):
	'''Displays the question and starts the timer with time seconds on it
	await '''
	set_question(question)
	total_time = time
	timer_text.text = str(total_time)
	
	# start per second timer
	second_timer.start()
	
	# start precise timer
	timer.wait_time = time
	timer.start()
	
	# setup progress bar
	progress_bar.max_value = timer.wait_time

func set_question(question: String):
	question_text.text = question


func _on_time_remaining_timeout() -> void:
	answered.emit(input_text.text)
	#await get_tree().create_timer(0.1).timeout
	queue_free()


func _on_line_edit_text_submitted(new_text: String) -> void:
	answered.emit(new_text)
	queue_free()


func _on_second_timer_timeout() -> void:
	total_time -= 1
	timer_text.text = str(total_time)
