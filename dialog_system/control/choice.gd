extends VBoxContainer

const BUTTON = preload("uid://cqjjyjbd2rfbg")
const INPUT = preload("uid://b3ew8idgt46t8")

# hides self and connect signal from dialog manager
func _ready() -> void:
	hide()
	
	DialogManager.opened_choice.connect(choice)
	DialogManager.opened_input.connect(input)

# creates menue from options and returns
func choice(options):
	for child in get_children():
		remove_child(child)
		child.queue_free()
		
	show()
		
	for i in range(options.size()):
		var new_button = BUTTON.instantiate()
		add_child(new_button)
		
		new_button.text = options[i]
		new_button.pressed.connect(select.bind(i))

func input(placeholder = ""):
	for child in get_children():
		remove_child(child)
		child.queue_free()
	
	show()
	
	var new_input = INPUT.instantiate()
	add_child(new_input)
	
	new_input.placeholder_text = placeholder
	new_input.grab_focus()
	
	var answer: String = await new_input.text_submitted
	hide()
	DialogManager.selected.emit(answer)
	

func select(index):
	hide()
	DialogManager.selected.emit(index)
