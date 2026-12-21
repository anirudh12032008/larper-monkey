extends Node

var score = 0
var life = 3
var banana_scene = preload("res://banana.tscn")

func _on_timer_timeout() -> void:
	 # Replace with function body.
	var banana = banana_scene.instantiate()
	var vp = get_viewport().get_visible_rect().size
	print(vp)
	#idk why tf this is not working :sob: so i'll just hardcode
	var minx = -430
	#var minx = minf(50,vp.x*0.5)
	var maxx = 600
	#var maxx = maxf(vp.x -margin, minx)
	banana.position = Vector2(randf_range(minx, maxx),-350)
	#banana.position = Vector2(-430,0)
	add_child(banana)


func game_over():
	GameState.last_score = score
	get_tree().change_scene_to_file("res://game_over.tscn")

func update_score():
	score += 1
	$Score.text = "SCORE: " + str(score)
	
func update_life():
	life -= 1
	$Life.text = "LIVES: "+ str(life)
	if life <= 0:
		game_over()
