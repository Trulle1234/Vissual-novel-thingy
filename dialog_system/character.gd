extends RefCounted
class_name DialogCharacter

var name
var name_color
var colored_name

# initializes character with name and name color
func _init(c_name = "Stranger", c_name_color = Color.WHITE) -> void:
	name = c_name
	name_color = c_name_color
	
	colored_name = "[color=#%s]%s[/color]" % [name_color.to_html(), name]
	DialogManager.all_character.append(self)

# tell dialog manager to say something as self
func say(message):
	DialogManager.enqueue(DialogManager.say.bind(message, self))
