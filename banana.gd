extends Area2D


var speed = 150


@onready var main_scene = get_parent()
@onready var sprite: Sprite2D = $Sprite2D

func _process(delta: float) -> void:
	position.y += speed *delta
	var sprite_h = sprite.get_rect().size.y
	var screen_end = get_viewport_rect().size.y 
	if position.y + sprite_h*0.33 >screen_end:
		get_parent().update_life(-1)
		queue_free()
	speed += 1

const MUSIC_PATH = preload("res://point.mp3")

func _on_body_entered(body: Node2D) -> void:
	 # Replace with function body.
	var _music_player = AudioStreamPlayer.new()

# took help from online docs for the music part since this is my first time dealing with this
	_music_player.stream = MUSIC_PATH
	GameState.add_child(_music_player)
	_music_player.finished.connect(_music_player.queue_free)
	_music_player.play()
	get_parent().update_score()
	queue_free()
