extends Node

func _ready() -> void:
	var bob = DialogCharacter.new("Bob", Color.HOT_PINK)
	var alice = DialogCharacter.new("Alice", Color.CYAN)
	
	bob.say("Hello Alice!")
	alice.say("Hello Bob!")
	
	DialogManager.play()
