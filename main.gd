extends Node

var score = 0
var banana_scene = preload("res://banana.tscn")

func _on_timer_timeout() -> void:
	 # Replace with function body.
	var banana = banana_scene.instantiate()
	banana.position = Vector2(randf_range(50, 1100),-50)
	add_child(banana)


func update_score():
	score += 1
	$Score.text = "SCORE: " + str(score)
	
