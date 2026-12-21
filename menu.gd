extends Control

func _ready() -> void:
	$HighScore.text = "HIGH SCORE: " + str(GameState.high_score)
	$Music.text = "Music: ON" if GameState.music else "Music: OFF"



func _on_button_pressed() -> void:
	 # Replace with function body.
	get_tree().change_scene_to_file("res://main.tscn")


func _on_button_2_pressed() -> void:
	 # Replace with function body.
	get_tree().change_scene_to_file("res://help.tscn")


func _on_music_pressed() -> void:
	GameState.toggle_music()
	$Music.text = "Music: ON" if GameState.music else "Music: OFF"
	# Replace with function body.
