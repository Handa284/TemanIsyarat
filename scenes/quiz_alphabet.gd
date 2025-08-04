extends Control

# Data soal
var questions = [
	{
		"text": "Coba tebak, ini huruf apa?",
		"image": preload("res://assets/images/IsyaratC.png"),
		"options": ["A", "L", "C", "V"],
		"correct": 2
	},
	{
		"text": "Ini huruf apa yang kedua?",
		"image": preload("res://assets/images/IsyaratC.png"),
		"options": ["D", "E", "F", "G"],
		"correct": 1
	}
]

var current_index := 0
var correct_count := 0
var buttons := []

func _ready():
	buttons = [
		$BtnOpt0, $BtnOpt1, $BtnOpt2, $BtnOpt3
	]
	for i in buttons.size():
		buttons[i].pressed.connect(func(): _on_option_pressed(i))
	$BtnBack.pressed.connect(_on_btn_back_pressed)
	$PanelCorrect/Panel/Button.pressed.connect(_on_continue_pressed)
	$PanelWrong/Panel/Button.pressed.connect(_on_continue_pressed)
	$FinishPanel/BtnFinish.pressed.connect(_on_btn_finish_pressed)
	$ProgressBar.min_value = 0
	$ProgressBar.max_value = questions.size()
	$ProgressBar.value = 0
	_show_question()

func _show_question():
	var q = questions[current_index]
	$LblQuestion.text = q.text
	$ImgSign.texture = q.image
	$PanelCorrect.visible = false
	$PanelWrong.visible = false
	$FinishPanel.visible = false
	for i in buttons.size():
		var b = buttons[i]
		b.text = q.options[i]
		b.disabled = false
		b.modulate = Color(1,1,1)

func _on_option_pressed(idx: int):
	for b in buttons:
		b.disabled = true
	var q = questions[current_index]
	var btn = buttons[idx]
	if idx == q.correct:
		btn.modulate = Color(0.6,1,0.6)
		correct_count += 1
		$PanelCorrect.visible = true
	else:
		btn.modulate = Color(1,0.5,0.5)
		var correct_icon = buttons[q.correct].icon
		$PanelWrong/Panel/TextureRect.texture = correct_icon
		$PanelWrong.visible = true

func _on_continue_pressed():
	$ProgressBar.value += 1
	current_index += 1
	if current_index < questions.size():
		_show_question()
	else:
		_finish_quiz()


func _on_btn_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/QuizMenu.tscn")

func _finish_quiz():
	# sembunyikan UI quiz
	$ProgressBar.visible = false
	$BtnBack.visible     = false
	$LblQuestion.visible = false
	$ImgSign.visible     = false
	for b in buttons: b.hide()
	$PanelCorrect.visible = false
	$PanelWrong.visible   = false

	# tampilkan panel finish
	$FinishPanel.visible = true

	# preload resources
	var star_filled = preload("res://assets/images/star_filled.png")
	var star_empty  = preload("res://assets/images/star_empty.png")
	var img_ok      = preload("res://assets/images/finish_ok.png")
	var img_retry   = preload("res://assets/images/finish_retry.png")

	var all_correct = (correct_count == questions.size())

	# set texture dengan Python-style ternary
	$FinishPanel/HBoxContainer/Star0.texture = star_filled if all_correct else star_empty
	$FinishPanel/HBoxContainer/Star1.texture = star_filled
	$FinishPanel/HBoxContainer/Star2.texture = star_filled if all_correct else star_empty

	if all_correct:
		$FinishPanel/ImgFinish.texture = img_ok
		$FinishPanel/LblFinish.text = "Keren! Semua jawaban kamu\n tepat. Skor sempurna untuk\n usaha yang luar biasa!"
	else:
		$FinishPanel/ImgFinish.texture = img_retry
		$FinishPanel/LblFinish.text = "Kamu sudah berusaha dengan\n baik, mari kita ulang kuisnya\n agar lebih baik!"



func _on_btn_finish_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/QuizMenu.tscn")
