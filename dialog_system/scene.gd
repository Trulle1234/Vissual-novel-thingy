extends RefCounted
class_name DialogScene

var background
var sprites = {}

# initializes scene with background
func _init(bg = null) -> void:
	background = bg

# tell dialog manager to say something
func say(message, wait_for_advance = true):
	DialogManager.enqueue(DialogManager.say.bind(message, null, wait_for_advance))

# sets a sprite as bg
func set_bg(sprite = null):
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	DialogManager.enqueue(DialogManager.set_background.bind(texture))

# opens a choice menue and returns the index of the selected choice
func choice(prompt, options): # "Bing or bong?", ["Bing", "Bong"]
	pass

# adds a sprite alias for a texture to the sprites dict
func add_sprite(s_name, texture):
	sprites[s_name] = texture

# wait for given time
func wait(time):
	DialogManager.enqueue(DialogManager._wait.bind(time))

# runs the dialog managers play func
func play():
	DialogManager.play()
