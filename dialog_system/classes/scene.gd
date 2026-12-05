extends RefCounted
class_name DialogScene

var sprites = {}

# initializes scene with background
func _init(bg_texture = null) -> void:
	DialogManager.enqueue(DialogManager.set_background.bind(bg_texture))

# tell dialog manager to say something
func say(message, wait_for_advance = true, anim = null, anim_speed = null):
	DialogManager.enqueue(DialogManager.say.bind(message, null, wait_for_advance, anim, anim_speed))

# sets a sprite as bg
func set_bg(sprite = null):
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	DialogManager.enqueue(DialogManager.set_background.bind(texture))

# opens a choice menue and returns the index of the selected choice
func choice(options, callback: Callable = Callable()):
	if not options:
		return
	
	DialogManager.enqueue(func():
		var index = await DialogManager.choice(options)
		
		if callback.is_valid():
			DialogManager.insert_commands(callback.bind(index))
	)

# adds a sprite alias for a texture to the sprites dict
func add_sprite(s_name, texture):
	sprites[s_name] = texture

# wait for given time
func wait(time):
	DialogManager.enqueue(DialogManager._wait.bind(time))

func set_def_anim(animation, speed = 20):
	DialogManager.def_anim = animation
	DialogManager.def_anim_speed = speed

# runs the dialog managers play func
func play():
	DialogManager.play()
