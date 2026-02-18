extends Node

const b1: Array [String]= [
	"Oliver: Ah… the tickets are sold out.",
	"Oliver: Well… what do you want to do now?"
]

const g1: Array [String]= [
	"Anne: Hmm… there’s an arcade right next to us.",
	"Anne: Want to try it?"
]

const b2: Array [String]= [
	"Oliver: Oh? That actually sounds fun."
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$girl.visible = false
	$boy.visible = false
	DialogueManager.start_dialog(Vector2(5000.0,1250.0), b1)
	await DialogueManager.dialogue_ended
	DialogueManager.start_dialog(Vector2(4600.0,1250.0), g1)
	await DialogueManager.dialogue_ended
	DialogueManager.start_dialog(Vector2(5000.0,1250.0), b2)
	await DialogueManager.dialogue_ended
	$Area2D/Sprite2D.visible = false
	$Area2D/Sprite2D2.visible = false
	$girl.visible = true
	$boy.visible = true
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	get_tree().change_scene_to_file("res://arcade.tscn")
