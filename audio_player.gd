extends AudioStreamPlayer

var level_music = preload ("res://addons/backsound new(2) - 16_02_26, 14.37.wav")
var arcade_music = preload ("res://addons/arcade-bgm.wav")


func _play_music(music: AudioStream, volume = 0.0): 
	if stream == music:
		return
		
	stream = music
	volume_db = volume
	play()

func _play_music_level():
	_play_music(level_music)

func _play_music_arcade():
	_play_music(arcade_music)

	
