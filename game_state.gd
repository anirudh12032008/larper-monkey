extends Node

const SAVE_PATH = "user://save_data.cfg"

var high_score := 0
var last_score := 0
 

func _ready() -> void:
	load_high_score()

func submit_score(score: int) -> void:
	last_score = score
	if score>high_score:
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
