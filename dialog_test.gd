extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0)
	var alice = DialogCharacter.new("Alice", Color.CYAN, 2)
	
	bob.set_def_sprite(preload("uid://dqu1inaiobtp0"))
	alice.set_def_sprite(preload("uid://bpbkjtxlkvkoc"))
	
	bob.say("Hello Alice!")
	scene.set_bg(preload("uid://qcxqiaabamom"))
	alice.say("Hello Bob!")
	alice.hide()
	scene.say("", false)
	scene.wait(1.5)
	scene.set_bg()
	scene.say("*Narration*")
	
	scene.play()
