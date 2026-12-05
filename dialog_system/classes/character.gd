extends RefCounted
class_name DialogCharacter

var name
var name_color
var colored_name

var pos
var default_pos
var default_on_shelf

var default_sprite
var sprites = {}

var variables = {}

# initializes character with name, name color, default pos and default sprite
func _init(c_name = "Stranger", c_name_color = Color.WHITE, def_pos = 1, def_sprite = null, def_on_shelf = false) -> void:
	name = c_name
	name_color = c_name_color
	default_pos = def_pos
	default_sprite = def_sprite
	default_on_shelf = def_on_shelf
	
	colored_name = "[color=#%s]%s[/color]" % [name_color.to_html(), name]
	DialogManager.all_characters.append(self)

# tell dialog manager to say something as self
func say(message, sprite = null, s_pos = null, wait_for_advance = true, anim = null, anim_speed = null):
	if s_pos == null:
		s_pos = default_pos
	
	if sprite:
		show(sprite, s_pos)
	elif default_sprite:
		show(default_sprite, s_pos)
	
	DialogManager.enqueue(DialogManager.say.bind(message, self, wait_for_advance, anim, anim_speed))

# shows a sprite at said position
func show(sprite = null, position = null, on_shelf = null, clear = true):
	if sprite == null:
		sprite = default_sprite
	if position == null:
		position = default_pos
	if on_shelf == null:
		on_shelf = default_on_shelf
	
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	DialogManager.enqueue(DialogManager.show.bind(texture, position, on_shelf, clear))

# hides sprite optionaly at pos
func hide(position = null):
	DialogManager.enqueue(DialogManager.hide.bind(position))

# adds a sprite alias for a texture to the sprites dict
func add_sprite(s_name, texture):
	sprites[s_name] = texture

# creates or sets a charachter var
func set_var(var_name, value):
	DialogManager.enqueue(func():
		variables[var_name] = value.call() if value is Callable else value
	)

# gets the value of one of the charachters vars
func get_var(var_name, default = null):
	return variables.get(var_name, default)

# sets the default sprite that is used when non is specified
func set_def_sprite(sprite):
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	default_sprite = texture
