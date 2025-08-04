extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_btn_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/belajar_isyarat.tscn")


func _on_ar_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/KameraARMenu.tscn")


func _on_next_btn_pressed() -> void:
	print("Next Button Pressed")


func _on_back_btn_pressed() -> void:
	print("Back Button Pressed")
