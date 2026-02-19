extends Control

var score = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signals.IncrementScore.connect(IncrementScore)
	await get_tree().create_timer(50.0).timeout
	Global.last_score = score


func IncrementScore(incr):
	score += incr
	$CanvasLayer/RichTextLabel.text = str (score) + " points"
