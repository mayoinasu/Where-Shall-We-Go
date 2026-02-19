extends Node2D

var done = 0

const g1: Array[String] = ["Anne: Ohhh, let's play this one!"]
const b1: Array[String] = ["Oliver: A rhythm game? You serious?"]
const g2: Array[String] = ["Anne: Look! The high score's 16,000!", "Think we can beat that?"]
const b2: Array[String] = ["Oliver: Only one way to find out."]
# Retry dialogues - index 0 = first retry, index 1 = second retry

func _ready() -> void:
	AudioPlayer._play_music_arcade()

func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if done < 1:
		done += 1
	if done == 1:
		DialogueManager.start_dialog(Vector2(1800.0, 1250.0), g1)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(1400.0, 1250.0), b1)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(1800.0, 1250.0), g2)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(1400.0, 1250.0), b2)
		await DialogueManager.dialogue_ended
	
		get_tree().change_scene_to_file("res://game_level.tscn")
		AudioPlayer.stop()

	
