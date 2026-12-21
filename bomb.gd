extends Area2D


var speed2 = 400


@onready var main_scene = get_parent()
@onready var sprite: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	position.y += speed2 *delta
	var sprite_h = sprite.get_rect().size.y
	var screen_end = get_viewport_rect().size.y 
	if position.y - sprite_h*0.5 >screen_end:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	 # Replace with function body.
	get_parent().update_life()
	print("bombeddd")
	queue_free()
