extends Node2D
const edit_mode = false
var level_name = "HAPPY"

var level_info = {
	"HAPPY" = {
		"fk_times": "[[1, 5],[2, 5.2],[3],[4]]",
		"music": load("res://addons/arcade new- 17_02_26, 10.32.wav")
	}
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$AudioStreamPlayer.stream = level_info.get(level_name).get("music")
	$AudioStreamPlayer.play()
	
	if edit_mode:
		pass
	else:
		var fk_times = level_info.get(level_name).get("fk_times")
		var fk_times_arr = str_to_var(fk_times)
		
		var counter = 0
		for key in fk_times_arr:
			
			var button_name = ""
			match counter:
				0:
					button_name = "q"
				1:
					button_name = "w"
				2:
					button_name = "e"
				3:
					button_name = "r"
			
			for delay in key:
				SpawnFallingKey(button_name, delay)
				
			counter +=1

func SpawnFallingKey(button_name: String,delay: float):
	await get_tree().create_timer(delay).timeout
	Signals.CreateFallingKey.emit(button_name)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
