extends Node2D

var top = 0
var bot = 0
var acc = 0
var perfect_shown = false  # Add this flag

const opening: Array [String]= [
	"Please help me to choose my outfit!",
]

const t1: Array [String]= [
	"I like it but... i think it's too casual",
]

const t2: Array [String]= [
	"Woah... I love this cardigan!",
]

const t3: Array [String]= [
	"Cute... but I don't think this is fit for a date",
]

const b1: Array [String]= [
	"These pants are too casual..",
]

const b2: Array [String]= [
	"Cute skirt! I like it!",
]

const b3: Array [String]= [
	"I think this is too short...",
]

const a1: Array [String]= [
	"This clip is too simple",
]

const a2: Array [String]= [
	"OMG, What a lovely beret!",
]

const a3: Array [String]= [
	"cute... but I want to use another accessory",
]

const perfect: Array [String]= [
	"Woah, this outfit is perfect! I love it!",
]

func _ready() -> void:
	$"face-flat".visible = false
	$"face-happy".visible = true
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	$Label.visible = false
	
	if (top == 0) && (bot == 0) && (acc == 0):
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), opening)

func _process(delta: float) -> void:
	if ((bot == 2) && (top == 2) && (acc == 2) && !perfect_shown):
		$"face-star".visible = true
		$"next-button".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), perfect)
		$Label.visible = true
		perfect_shown = true  # Mark as shown

func top_right() -> void:
	perfect_shown = false  # Reset flag when changing items
	$Label.visible = false
	
	if top == 3:
		top = 1
	else:
		top +=1
	
	$"top-1".visible = false
	$"top-2".visible = false
	$"top-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false  # Hide button when changing
	
	if top == 1:
		$"top-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t1)
	
	if top == 2:
		$"top-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t2)

	if top == 3:
		$"top-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t3)

func acc_right() -> void:
	perfect_shown = false
	$Label.visible = false  # Reset flag
	
	if acc == 3:
		acc = 1
	else:
		acc +=1
	
	$"acc-1".visible = false
	$"acc-2".visible = false
	$"acc-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	
	if acc == 1:
		$"acc-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a1)
	if acc == 2:
		$"acc-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a2)
	if acc == 3:
		$"acc-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a3)

func bot_right() -> void:
	perfect_shown = false
	$Label.visible = false  # Reset flag
	
	if bot == 3:
		bot = 1
	else:
		bot +=1
	
	$"bot-1".visible = false
	$"bot-2".visible = false
	$"bot-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	
	if bot == 1:
		$"bot-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b1)
	if bot == 2:
		$"bot-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b2)
	if bot == 3:
		$"bot-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b3)

func acc_left() -> void:
	perfect_shown = false
	$Label.visible = false  # Reset flag
	
	if acc == 1:
		acc = 3
	elif acc == 0:
		acc = 3
	else:
		acc -=1
	
	$"acc-1".visible = false
	$"acc-2".visible = false
	$"acc-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	
	if acc == 1:
		$"acc-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a1)
	if acc == 2:
		$"acc-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a2)
	if acc == 3:
		$"acc-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), a3)

func top_left() -> void:
	perfect_shown = false
	$Label.visible = false  # Reset flag
	
	if top == 1:
		top = 3
	elif top == 0:
		top = 3
	else:
		top -=1
	
	$"top-1".visible = false
	$"top-2".visible = false
	$"top-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	
	if top == 1:
		$"top-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t1)
	if top == 2:
		$"top-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t2)
	if top == 3:
		$"top-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), t3)

func bot_left() -> void:
	perfect_shown = false
	$Label.visible = false  # Reset flag
	
	if bot == 1:
		bot = 3
	elif bot == 0:
		bot = 3
	else:
		bot -=1
	
	$"bot-1".visible = false
	$"bot-2".visible = false
	$"bot-3".visible = false
	
	$"face-flat".visible = false
	$"face-happy".visible = false
	$"face-concern".visible = false
	$"face-star".visible = false
	$"next-button".visible = false
	
	if bot == 1:
		$"bot-1".visible = true
		$"face-flat".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b1)
	if bot == 2:
		$"bot-2".visible = true
		$"face-happy".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b2)
	if bot == 3:
		$"bot-3".visible = true
		$"face-concern".visible = true
		DialogueManager.start_dialog(Vector2(1780.0,1259.0), b3)

func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://room2.tscn")
