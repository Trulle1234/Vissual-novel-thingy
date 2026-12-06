extends Node

func _ready() -> void:
	DialogManager.played_sound.connect(play_sound)

func play_sound(audio, volume = 0, pitch = 1):
	var new_player = AudioStreamPlayer.new()
	add_child(new_player)
	
	new_player.stream = audio
	new_player.volume_db = volume
	new_player.pitch_scale = pitch
	
	new_player.finished.connect(rem_player.bind(new_player))
	new_player.play()
	
func rem_player(player):
	player.queue_free()
