extends Area2D


var speed = 150


@onready var main_scene = get_parent()
@onready var sprite: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	position.y += speed *delta
	var sprite_h = sprite.get_rect().size.y
	var screen_end = get_viewport_rect().size.y 
	if position.y + sprite_h*0.33 >screen_end:
		get_parent().update_life()
		queue_free()
	speed += 1

func _on_body_entered(body: Node2D) -> void:
	 # Replace with function body.
	get_parent().update_score()
	queue_free()
