extends VBoxContainer

const BUTTON = preload("uid://cqjjyjbd2rfbg")

# hides self and connect signal from dialog manager
func _ready() -> void:
	hide()
	
	DialogManager.opened_choice.connect(choice)
	
# creates menue from options and returns
func choice(options):
	for button in get_children():
		remove_child(button)
		button.queue_free()
		
	show()
		
	for i in range(options.size()):
		var new_button = BUTTON.instantiate()
		add_child(new_button)
		
		if i == 0:
			new_button.grab_focus.call_deferred()
		new_button.text = options[i]
		new_button.pressed.connect(select.bind(i))

func select(index):
	hide()
	DialogManager.choice_selected.emit(index)
