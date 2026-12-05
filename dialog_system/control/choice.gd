extends VBoxContainer

const BUTTON = preload("uid://cqjjyjbd2rfbg")

# hides self and connect signal from dialog manager
func _ready() -> void:
	hide()
	
	DialogManager.opened_choice.connect(choice)
	
# creates menue from options and returns
func choice(options):
	for button in get_children():
		button.queue_free()
		
	show()
		
	for option in options:
		var new_button = BUTTON.instantiate()
		add_child(new_button)
		
		new_button.text = option
