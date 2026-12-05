extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0, preload("uid://dqu1inaiobtp0"), true)
	var alice = DialogCharacter.new("Alice", Color.CYAN, 2, preload("uid://bpbkjtxlkvkoc"), true)
	
	scene.set_def_anim("typewriter", 50)
	
	bob.say("Hello Alice!")
	scene.set_bg(preload("uid://qcxqiaabamom"))
	alice.say("Hello Bob!")
	
	alice.hide()
	scene.say("", false)
	scene.wait(1.5)
	scene.set_bg()
	
	bob.say("A or B?", null, null, false)
	scene.choice(["A", "B"], func(i):
		match i:
			0: bob.say("Great choice!")
			1: bob.say("Wrong, A is better.")
	)
	
	scene.play()
