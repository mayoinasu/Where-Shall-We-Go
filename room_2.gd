extends Node2D

const after: Array [String]= [
	"This outfit is perfect!",
	"Come on, let’s go before he waits too long!"
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.start_dialog(Vector2(1000.0,1259.0), after)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	get_tree().change_scene_to_file("res://to-the-bus.tscn")
