extends CharacterBody2D


@export var speed = 300.0
@onready var animation = $AnimationPlayer


func _physics_process(delta: float) -> void:
	var direction = 0
	if Input.is_action_pressed("right"):
		direction = 1
	elif Input.is_action_pressed("left"):
		direction = -1
	
	velocity.x = direction*speed
	velocity.y = 0
	
	if (direction > 0):
		animation.play("right")
	elif (direction < 0):
		animation.play("left")
	else:
		animation.play ("stand")
		
		
	move_and_slide()
