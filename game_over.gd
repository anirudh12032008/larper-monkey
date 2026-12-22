extends Control

func _ready() -> void:
	$VBoxContainer/Score.text = "SCORE: " + str(GameState.last_score)
	$VBoxContainer/HighScore.text = "HIGH SCORE: " + str(GameState.high_score)
	$VBoxContainer/NewBest.visible = GameState.is_best


func _on_restart_pressed() -> void:
	 # Replace with function body.
	GameState.last_score = 0
	get_tree().change_scene_to_file("res://main.tscn")



func _on_menu_pressed() -> void:
	 # Replace with function body.
	get_tree().change_scene_to_file("res://menu.tscn")
