extends Node2D

@onready var animation = $"the-bus"/AnimationPlayer
@onready var bus = $"the-bus"

var done  = 0

const fromthebus: Array [String]= [
	"He's here already!",
	"He’s waiting by the store next to the arcade.",
	"Alright, let’s go!"
]

const b1: Array [String]= [
	"Oliver: You’re here! Finally.",
	"Oliver: Come, sit."
]

const g1: Array [String]= [
	"Anne: Sorry, did you wait long?",
	"Anne: So… where are we going?"
]

const b2: Array [String]= [
	"Oliver: How about a movie?"
]

const g2: Array [String]= [
	"Anne: Ooo, yes!",
	"Anne: What are we watching?"
]

const b3: Array [String]= [
	"Oliver: Let’s pick together.",
	"Oliver: Here, look."
]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioPlayer._play_music_level()
	$Area2D/Sprite2D2.visible = false
	
	$CharacterBody2D.visible = false
	animation.play("bus in")
	await animation.animation_finished
	$CharacterBody2D.visible = true
	bus.visible = false
		# Show bus again and play "bus out" animation
	bus.visible = true
	animation.play("bus out")
	await animation.animation_finished
	bus.visible = false
	DialogueManager.start_dialog(Vector2(700.0,1250.0), fromthebus)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if done < 1:
		done+= 1
		DialogueManager.start_dialog(Vector2(5000.0,1250.0), b1)
		await DialogueManager.dialogue_ended
		
	if done >1: 
			$CharacterBody2D.visible = false
			$Area2D/Sprite2D2.visible = true
			DialogueManager.start_dialog(Vector2(4600.0,1250.0), g1)
			await DialogueManager.dialogue_ended
			DialogueManager.start_dialog(Vector2(5000.0,1250.0), b2)
			await DialogueManager.dialogue_ended
			DialogueManager.start_dialog(Vector2(4600.0,1250.0), g2)
			await DialogueManager.dialogue_ended
			DialogueManager.start_dialog(Vector2(5000.0,1250.0), b3)
			await DialogueManager.dialogue_ended
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file("res://movie.tscn")


func _on_area_2d_2_body_entered(body: CharacterBody2D) -> void:
	done +=1
