extends Node2D
const edit_mode = false
var level_name = "HAPPY"

var falling_time = 1.9
var output_arr = [[],[],[],[]]

var level_info = {
	"HAPPY" = {
		"fk_times": "[[4.69446716308594, 7.91333351135254, 8.93791351318359, 12.2786851882935, 13.3119731903076, 14.1972328186035, 17.7266670227051, 21.023900604248, 24.8755107879639, 25.4385944366455, 26.4631744384766, 27.2758728027344, 31.9459854125977, 33.0460334777832, 36.288117980957, 37.4287963867188, 42.313695526123, 42.8796821594238, 43.9797264099121, 44.7575965881348], [5.19369611740112, 7.64920673370361, 9.54743728637695, 12.04358253479, 13.8982769012451, 14.5078006744385, 18.2607265472412, 20.724942779541, 22.1761909484863, 22.9453521728516, 26.9536968231201, 27.5632205963135, 31.6586395263672, 33.5800910949707, 36.04140625, 37.9106117248535, 40.1397262573242, 40.6708847045898, 44.4470306396484, 45.0768714904785], [5.47233543395996, 7.306711769104, 9.84639415740967, 11.680771446228, 16.0751472473145, 16.6411338806152, 18.5393653869629, 20.4172798156738, 22.6463943481445, 23.2646251678467, 29.2263484954834, 29.7807250976563, 31.3916107177734, 33.8761459350586, 35.7221313476563, 38.2066665649414, 39.6898399353027, 40.4067588806152, 46.6877532958984, 47.2653518676758], [5.70743761062622, 6.79587326049805, 10.0902038574219, 11.1263948440552, 15.5410877227783, 16.3741050720215, 18.8267112731934, 19.8948303222656, 24.3298412322998, 25.1425395965576, 28.7242179870605, 29.5253063201904, 30.8807693481445, 34.1751037597656, 35.2432189941406, 38.4736953735352, 41.8144660949707, 42.6126533508301, 46.1217704772949, 47.0070281982422]]",
		"music": load("res://addons/arcade new- 17_02_26, 10.32.wav")
	}
}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	$AudioStreamPlayer.stream = level_info.get(level_name).get("music")
	$AudioStreamPlayer.play()
	
	if edit_mode:
		Signals.KeyListenerPress.connect(KeyListenerPress)
		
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

func KeyListenerPress (button_name, array_num):
	print(str(array_num) + " " + str($AudioStreamPlayer.get_playback_position()))
	output_arr[array_num].append($AudioStreamPlayer.get_playback_position() - falling_time)

func SpawnFallingKey(button_name: String,delay: float):
	await get_tree().create_timer(delay).timeout
	Signals.CreateFallingKey.emit(button_name)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_audio_stream_player_finished() -> void:
	print (output_arr)
