extends CharacterBody2D

@export var speed = 200.0
@export var follow_distance = 400.0
@onready var player = get_parent().get_node("girl")
@onready var animation = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	if player:
		var distance_to_player = global_position.distance_to(player.global_position)
		
		if distance_to_player > follow_distance:
			var direction = (player.global_position - global_position).normalized()
			velocity = direction * speed
			
			animation.play("right")
			if direction.x != 0:
				animation.flip_h = direction.x < 0
		else:
			velocity = Vector2.ZERO
			animation.play("stand")
	move_and_slide()
