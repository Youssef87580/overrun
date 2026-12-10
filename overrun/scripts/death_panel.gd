extends Panel


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Gamemanager.lives <= 0:
		$CanvasLayer.show()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().paused = true

func _on_main_menu_pressed() -> void:
	get_tree().paused = false
	Gamemanager.lives = 3
	$CanvasLayer.hide()
	get_tree().change_scene_to_file("res://scenes/gamemenu.tscn")


func _on_retry_pressed() -> void:
	get_tree().paused = false
	Gamemanager.lives = 3
	$CanvasLayer.hide()
	get_tree().reload_current_scene()
