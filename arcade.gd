extends Node2D

var done = 0

const g1: Array [String]= [
	"Anne: Let's play this!"
]

const b1: Array [String]= [
	"Oliver: Yeah, sure."
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioPlayer._play_music_arcade()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if done < 1:
		done += 1
	if done == 1:
		DialogueManager.start_dialog(Vector2(1800.0,1250.0), g1)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(1400.0,1250.0), b1)
		await DialogueManager.dialogue_ended
