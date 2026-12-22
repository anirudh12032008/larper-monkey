extends Node

var score = 0
var life = 3
var banana_scene = preload("res://banana.tscn")
var bomb_scene = preload("res://bomb.tscn")
var live_scene = preload("res://live.tscn")
var _shake = 0.0


@onready var _score_base_scale: Vector2 = $Score.scale

func _on_timer_timeout() -> void:
	 # Replace with function body.
	var banana = banana_scene.instantiate()
	#var vp = get_viewport().get_visible_rect().size
	#idk why tf this is not working :sob: so i'll just hardcode
	var minx = -430
	#var minx = minf(50,vp.x*0.5)
	var maxx = 600
	#var maxx = maxf(vp.x -margin, minx)
	banana.position = Vector2(randf_range(minx, maxx),-350)
	#banana.position = Vector2(-430,0)
	add_child(banana)


func game_over():
	GameState.submit_score(score)
	get_tree().change_scene_to_file("res://game_over.tscn")

func update_score():
	score += 1
	$Score.text = "SCORE: " + str(score)
	$Score.scale = _score_base_scale
	var t = create_tween()
	t.tween_property($Score, "scale", _score_base_scale * 1.22, 0.08).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	t.tween_property($Score, "scale", _score_base_scale, 0.12)
	
func update_life( i: int):
	life += i
	$Life.text = "LIVES: "+ str(life)
	if life <= 0:
		game_over()


func _on_timer_2_timeout() -> void:
	 # Replace with function body.
	var bomb = bomb_scene.instantiate()
	#var vp = get_viewport().get_visible_rect().size
	#idk why tf this is not working :sob: so i'll just hardcode
	var minx = 60
	#var minx = minf(50,vp.x*0.5)
	var maxx = 1100
	#var maxx = maxf(vp.x -margin, minx)
	bomb.position = Vector2(randf_range(minx, maxx),100)

	#banana.position = Vector2(-430,0)
	add_child(bomb)


func _on_timer_3_timeout() -> void:
	 # Replace with function body.
	var live = live_scene.instantiate()
	var minx = 60
	var maxx = 1100
	live.position = Vector2(randf_range(minx, maxx), 0)
	add_child(live)
	
	
	

func _process(delta: float) -> void:
	if _shake>0.0:
		$Camera2D.offset = Vector2(randf_range(-_shake, _shake), randf_range(-_shake, _shake))
		_shake = move_toward(_shake, 0, delta * 45)
	else:
		$Camera2D.offset = Vector2.ZERO

func hit_bomb() -> void:
	_shake = 12.0
	var flash = $EffectsLayer/FlashRect
	flash.color = Color(1.0, 0.15, 0.15, 0.45)
	var t = create_tween()
	t.tween_property(flash, "color:a", 0, 0.25)

func hit_live() -> void:
	_shake = 12.0
	var flash = $EffectsLayer/FlashRect
	flash.color = Color(0.0, 1.0, 0.531, 0.45)
	var t = create_tween()
	t.tween_property(flash, "color:a", 0, 0.25)
		
