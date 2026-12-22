extends Node

const SAVE_PATH = "user://save_data.cfg"

var high_score := 0
var last_score := 0
var music := true
var is_best = false


var _music_player = AudioStreamPlayer.new()

# took help from online docs for the music part since this is my first time dealing with this
const MUSIC_PATH = preload("res://music.mp3")
func _ready() -> void:
	_music_player.stream = MUSIC_PATH
	add_child(_music_player)
	_music_player.play()
	load_high_score()
	
func toggle_music() -> void:
	music = not music
	_music_player.stream_paused = not music
	

func submit_score(score: int) -> void:
	last_score = score
	is_best = score > high_score
	if is_best:
		high_score =score
		save_high_score()
	
func save_high_score() -> void:
	var config = ConfigFile.new()
	config.set_value("stats", "high_score",high_score)
	var err:= config.save(SAVE_PATH)
	if err != OK:
		push_warning("FAILED to save high score: error %s"% err)

func load_high_score() -> void:
	var config = ConfigFile.new()
	if config.load(SAVE_PATH) != OK:
		high_score=0
		return
	high_score = int(config.get_value("stats","high_score", 0))
