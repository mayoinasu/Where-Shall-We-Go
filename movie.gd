extends Node2D

var poster = 0
var finish = 1
var done = 0

const start: Array [String]= [
	"Oliver: Okay! We have to pick movie that we both like, deal?",
	"Anne: Deal!"
]

const b1: Array [String]= [
	"You just like it because it’s romance."
]

const g1: Array [String]= [
	"This one looks so good!"
]

const b2: Array [String]= [
	"Eh… I’m not really into fantasy."
]

const g2: Array [String]= [
	"Wait, a romantic fantasy? That’s cute!"
]

const b3: Array [String]= [
	"Whoa, this looks really good."
]

const g3: Array [String]= [
	"Nope. Absolutely not.",
]

const b4: Array [String]= [
	"And there’s a detective story too!"
]

const g4: Array [String]= [
	"Ohhh, it’s romance!"
]

const b4a: Array [String]= [
	"So we’re both saying yes?"
]

const g4a: Array [String]= [
	"Wait… that’s actually perfect."
]

const b5: Array [String]= [
	"Oh, another mystery."
]

const g5: Array [String]= [
	"Drama too… hmm, maybe not my thing."
]

const soldout: Array [String]= [
	"Eh...."
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$default.visible = false
	$movie1.visible = false
	$movie2.visible = false
	$movie3.visible = false
	$movie4.visible = false
	$movie5.visible = false
	$button.visible = false
	$girl.visible = true
	$boy.visible = true
	$girl2.visible = false
	$boy2.visible = false
	$soldout.visible = false
	DialogueManager.start_dialog(Vector2(900.0,1000.0), start)
	await DialogueManager.dialogue_ended
	
	$default.visible = true
	$movie1.visible = true
	poster = 1
	$girl.visible = false
	$boy.visible = false
	finish = 0
	DialogueManager.start_dialog(Vector2(2010.0,1000.0), g1)
	await DialogueManager.dialogue_ended
	DialogueManager.start_dialog(Vector2(125.0,1000.0), b1)
	await DialogueManager.dialogue_ended
	finish = 1
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

		


func _on_down_pressed() -> void:
	if (poster == 1 && finish == 1):
		poster = 5
		print(poster)
		$movie1.visible = false
		$movie2.visible = false
		$movie3.visible = false
		$movie4.visible = false
		$movie5.visible = false
		$button.visible = false
	elif (finish == 1): 
		poster -=1
		print(poster)
		$movie1.visible = false
		$movie2.visible = false
		$movie3.visible = false
		$movie4.visible = false
		$movie5.visible = false
		$button.visible = false
		
	if (poster == 1 && finish == 1):
		finish = 0
		$movie1.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g1)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b1)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
	
	if (poster == 2 && finish == 1):
		finish = 0
		$movie2.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g2)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b2)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
	
	if (poster == 3 && finish == 1):
		finish = 0
		$movie3.visible = true
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b3)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g3)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
		
	if (poster == 4 && finish == 1):
		finish = 0
		$movie4.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g4)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b4)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g4a)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b4a)
		await DialogueManager.dialogue_ended
		$button.visible = true
		await get_tree().create_timer(5.0).timeout
		finish = 1
		
	if (poster == 5 && finish == 1):
		finish = 0
		$movie5.visible = true
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b5)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g5)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1


	
	
func _on_up_pressed() -> void:

	if (poster == 5 && finish == 1):
		poster = 1
		print(poster)
		$movie1.visible = false
		$movie2.visible = false
		$movie3.visible = false
		$movie4.visible = false
		$movie5.visible = false
		$button.visible = false
	elif (finish == 1): 
		poster +=1
		print(poster)
		$movie1.visible = false
		$movie2.visible = false
		$movie3.visible = false
		$movie4.visible = false
		$movie5.visible = false
		$button.visible = false
	
	
	if (poster == 1 && finish == 1):
		finish = 0
		$movie1.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g1)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b1)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
	
	if (poster == 2 && finish == 1):
		finish = 0
		$movie2.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g2)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b2)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
	
	if (poster == 3 && finish == 1):
		finish = 0
		$movie3.visible = true
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b3)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g3)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1
		
	if (poster == 4 && finish == 1):
		finish = 0
		$movie4.visible = true
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g4)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b4)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g4a)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b4a)
		await DialogueManager.dialogue_ended
		$button.visible = true
		await get_tree().create_timer(5.0).timeout
		finish = 1
		
	if (poster == 5 && finish == 1):
		finish = 0
		$movie5.visible = true
		DialogueManager.start_dialog(Vector2(125.0,1000.0), b5)
		await DialogueManager.dialogue_ended
		DialogueManager.start_dialog(Vector2(2010.0,1000.0), g5)
		await DialogueManager.dialogue_ended
		await get_tree().create_timer(1.0).timeout
		finish = 1


func _on_texture_button_pressed() -> void:
	finish = 0
	done += 1
	$girl2.visible = true
	$boy2.visible = true
	$soldout.visible = true
	DialogueManager.start_dialog(Vector2(125.0,1000.0), soldout)
	if (done == 1):
		await get_tree().create_timer(3.0).timeout
		get_tree().change_scene_to_file("res://after-movie.tscn")
	
