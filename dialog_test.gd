extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0)
	var alice = DialogCharacter.new("Alice", Color.CYAN, 2)
	
	bob.set_def_sprite(preload("res://bob.svg"))
	alice.set_def_sprite(preload("res://alice.svg"))
	
	bob.say("Hello Alice!")
	scene.set_bg(preload("res://icon.svg"))
	alice.say("Hello Bob!")
	alice.hide()
	scene.say("", false)
	scene.wait(1.5)
	scene.set_bg()
	scene.say("*Narration*")
	
	DialogManager.play()
