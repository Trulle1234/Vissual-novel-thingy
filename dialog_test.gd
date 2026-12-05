extends Node

func _ready() -> void:
	var scene = DialogScene.new()
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK, 0, preload("uid://dqu1inaiobtp0"), true)
	scene.set_def_anim("typewriter", 50)
	
	bob.say("Hello!")
	
	scene.play()
