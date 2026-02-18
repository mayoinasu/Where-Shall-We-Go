extends Node2D

@onready var animation = $Node2D/AnimationPlayer

var done = false
var first = 0
@onready var bus = $Node2D
const walk: Array [String]= [
	"I'll go with a bus",
	"Let's go to bus station!"
]

const waiting: Array [String]= [
	"I'll wait for the bus here",
	"Oh, the bus is coming!",
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueManager.start_dialog(Vector2(-550.0,500.0), walk)
	$CharacterBody2D.visible = true
	bus.visible = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	if first < 1:
		first += 1
		DialogueManager.start_dialog(Vector2(4900.0,500.0), waiting)
		await DialogueManager.dialogue_ended
	
		# Show bus and play "bus in" animation
		bus.visible = true
		animation.play("bus in")
		await animation.animation_finished
		
		# Hide character
		$CharacterBody2D.visible = false
		
		# Hide bus
		bus.visible = false
		# Show bus again and play "bus out" animation
		bus.visible = true
		animation.play("bus out")
		await animation.animation_finished
		
		# Hide bus after it leaves
		bus.visible = false
		get_tree().change_scene_to_file("res://waiting-page.tscn")
