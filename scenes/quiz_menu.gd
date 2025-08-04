extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_alphabet_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/QuizAlphabet.tscn")


func _on_angka_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/QuizAngka.tscn")
