extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0, preload("uid://dqu1inaiobtp0"), true)
	
	scene.set_def_anim("typewriter", 50)
	scene.set_def_bg_anim("fade")
	scene.add_audio("rossini", preload("uid://dh47yocpdc8xh"))
	
	bob.say("What is ur name?")
	
	scene.play_sound("rossini")
	
	scene.input("", func(name):
		bob.set_var("name", name[0].to_upper() + name.substr(1))
	)
	
	bob.say(func(): return "Hello there " + bob.get_var("name") + "!")
	
	scene.play()
