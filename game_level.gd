extends Node2D

func _ready() -> void:
	
	$facebox/facegirl/star.visible = false
	$facebox/facegirl/concern.visible = false
	$facebox/facegirl/flat.visible = false
	$facebox/facegirl/happy.visible = true
	$facebox/facegirl/happy2.visible = false
	$facebox/faceboy/happy.visible = true
	$facebox/faceboy/flat.visible = false
	$facebox/faceboy/happy2.visible = false
	$facebox/faceboy/happy3.visible = false
	$facebox/faceboy/concern.visible = false
	Signals.ShowScoreVisual.connect(OnScoreVisual)
	await get_tree().create_timer(52.0).timeout
	Global.arcade_attempts += 1
	get_tree().change_scene_to_file("res://arcade-after.tscn")

func OnScoreVisual(text):
	$facebox/facegirl/star.visible = (text == "PERFECT")
	$facebox/facegirl/happy.visible = (text == "GREAT")
	$facebox/facegirl/happy2.visible = (text == "GOOD")
	$facebox/facegirl/flat.visible = (text == "BAD")
	$facebox/facegirl/concern.visible = (text == "MISS")
	
	$facebox/faceboy/happy.visible = (text == "PERFECT")
	$facebox/faceboy/happy3.visible =(text == "GOOD")
	$facebox/faceboy/happy2.visible = (text == "GREAT")
	$facebox/faceboy/flat.visible = (text == "BAD")
	$facebox/faceboy/concern.visible = (text == "MISS")
