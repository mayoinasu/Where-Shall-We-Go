extends Node2D

@onready var animation = $"fade out/AnimationPlayer"

const g3: Array[String] = ["Anne: Come on, one more time!"]
const b3: Array[String] = ["Oliver: Haha, fine."]

const g4: Array[String] = ["Anne: Ughh, one more time!"]
const b4: Array[String] = ["Oliver: That's what you've said before!", "but fine."]

const g: Array[String] = ["Anne: WE DID IT!!"]
const b: Array[String] = ["Oliver: Haha, yeah! That was awesome."]

const g1: Array[String] = ["Anne: That was so much fun!", "Anne: Let’s grab some ice cream."]
const b1: Array[String] = ["Oliver: Good idea. I could use something sweet.", "Oliver: Let’s go." ]

const lose: Array[String] = [
	"Anne: Nooo, we were so close!",
	"Oliver: Just a little more.",
	"Anne: I can’t believe it.",
	"Oliver: Alright.",
	"Oliver: Ice cream break.",
	"Anne: Huh?",
	"Oliver: Come on. You need it.",
	"Anne: …Fine. I guess ice cream will help."
]

const winning: Array[String] = [
	"Anne: WE DID IT!!",
"Oliver: Haha! We crushed it!",
"Anne: That was the best round!",
"Anne: Ice cream. We need ice cream.",
"Oliver: Victory ice cream?",
"Anne: Victory ice cream.",
"Oliver: Alright, lead the way."
]

func _ready() -> void:
	AudioPlayer._play_music_arcade()
	if Global.last_score < 15000:
		AudioPlayer._play_music_arcade()
		if Global.arcade_attempts == 1:
			DialogueManager.start_dialog(Vector2(1800.0, 1250.0), g3)
			await DialogueManager.dialogue_ended
			DialogueManager.start_dialog(Vector2(1400.0, 1250.0), b3)
			await DialogueManager.dialogue_ended
			get_tree().change_scene_to_file("res://game_level.tscn")
			AudioPlayer.stop()
		if Global.arcade_attempts == 2:
			DialogueManager.start_dialog(Vector2(1800.0, 1250.0), g4)
			await DialogueManager.dialogue_ended
			DialogueManager.start_dialog(Vector2(1400.0, 1250.0), b4)
			await DialogueManager.dialogue_ended
			get_tree().change_scene_to_file("res://game_level.tscn")
			AudioPlayer.stop()
		else:
			DialogueManager.start_dialog(Vector2(1500.0, 1250.0), lose)
			await DialogueManager.dialogue_ended
			
			
			
	
	if Global.last_score > 15000:
		AudioPlayer._play_music_arcade()
		DialogueManager.start_dialog(Vector2(1500.0, 1250.0), winning)
		await DialogueManager.dialogue_ended
		
		


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	animation.play("fade out")
	await get_tree().create_timer(2.0).timeout
	AudioPlayer.stop()
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://credit.tscn")
	
	
