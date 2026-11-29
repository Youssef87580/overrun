extends CanvasLayer


func _on_retry_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/split_screen.tscn")


func _on_main_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/gamemenu.tscn")
