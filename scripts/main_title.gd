extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	LoadScene.start_game()


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/levels/7_credit.tscn")


func _on_button_exit_pressed() -> void:
	call_deferred("exit_game")


func exit_game() -> void:
	#get_tree().auto_accept_quit = true
	get_tree().quit()
