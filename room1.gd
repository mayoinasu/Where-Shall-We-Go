extends Node2D

const start: Array [String]= [
	"Hi! I'm Anne",
	"Today I'll have a date!",
	"Please help me choose my outfit!",
	"Go to my wardrobe!"
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioPlayer._play_music_level()
	DialogueManager.start_dialog(Vector2(1000.0,1259.0), start)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	get_tree().change_scene_to_file("res://dress-up.tscn")
	
