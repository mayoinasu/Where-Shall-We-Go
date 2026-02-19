extends Sprite2D

@onready var falling_key = preload ("res://falling_key.tscn")
@onready var score_text = preload("res://comment.tscn")
@export var key_name: String = ""

var falling_key_queue = []

var perfect_threshold = 150
var great_threshold = 300
var good_threshold = 400
var bad_threshold = 600

var perfect = 250
var great = 150
var good = 100
var bad = 50

func _ready() -> void:
	Signals.CreateFallingKey.connect(CreateFallingKey)

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed(key_name):
		Signals.KeyListenerPress.emit(key_name, frame)
	
	if falling_key_queue.size() > 0:
		if falling_key_queue.front().has_passed:
			falling_key_queue.pop_front()
			
			var st_inst = score_text.instantiate()
			get_tree().get_root().call_deferred("add_child", st_inst)
			st_inst.SetTextInfo("MISS")
			st_inst.global_position = global_position + Vector2(-100,-160)
			
		elif Input.is_action_just_pressed(key_name):
			var text = ""
			var key_to_pop = falling_key_queue.pop_front()
			var distance_from_pass = abs(key_to_pop.pass_threshold - key_to_pop.global_position.y)
			if distance_from_pass < perfect_threshold:
				Signals.IncrementScore.emit(perfect)
				text = "PERFECT"
			elif distance_from_pass < great_threshold:
				Signals.IncrementScore.emit(great)
				text = "GREAT"
			elif distance_from_pass < good_threshold:
				Signals.IncrementScore.emit(good)
				text = "GOOD"
			elif distance_from_pass < bad_threshold:
				Signals.IncrementScore.emit(bad)
				text = "BAD"
			else:
				text = "MISS"
			key_to_pop.queue_free()
			
			var st_inst = score_text.instantiate()
			get_tree().get_root().call_deferred("add_child", st_inst)
			st_inst.SetTextInfo(text)
			st_inst.global_position = global_position + Vector2(-100,-160)
			
			
	
	
func CreateFallingKey(button_name: String):
	if button_name == key_name:
		var fk_inst = falling_key.instantiate()
		get_tree().get_root().call_deferred("add_child", fk_inst)
		fk_inst.Setup(position.x, frame + 4)
		
		falling_key_queue.push_back(fk_inst)


func _on_random_spawn_timer_timeout() -> void:
	#CreateFallingKey()
	$RandomSpawnTimer.wait_time = randf_range(0.4,3)
	$RandomSpawnTimer.start()
