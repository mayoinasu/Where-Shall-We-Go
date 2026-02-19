extends Node2D

@onready var animation = $"fade in/AnimationPlayer"
@onready var text = $Node2D/AnimationPlayer
const ending: Array[String] = [
	"Anne: Do you know where the ice cream shop is?",
	"Oliver: Nope. But we’ll find it.",
	"Anne: …So where are we going?",
	"Oliver: Anywhere.",
	"Oliver: Let’s just walk.",
	"Oliver: Adventure, right?",
	"Anne: ...Right."
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.visible = false
	animation.play("fade in")
	AudioPlayer._play_music_level()
	await get_tree().create_timer(2.5).timeout
	$Label.visible = true
	DialogueManager.start_dialog(Vector2(1000.0, 1250.0), ending)
	await DialogueManager.dialogue_ended
	$Label.visible = false
	text.play("text")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
