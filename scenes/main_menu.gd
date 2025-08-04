extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_belajar_isyarat_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/belajar_isyarat.tscn")


func _on_kamera_ar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/KameraARMenu.tscn")


func _on_quiz_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/QuizMenu.tscn")
