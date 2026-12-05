extends RefCounted
class_name DialogCharacter

var name
var name_color
var colored_name

var pos
var default_pos

var default_sprite
var sprites = {}

# initializes character with name, name color, default pos and default sprite
func _init(c_name = "Stranger", c_name_color = Color.WHITE, def_pos = 1, def_sprite = null) -> void:
	name = c_name
	name_color = c_name_color
	default_pos = def_pos
	default_sprite = def_sprite
	
	colored_name = "[color=#%s]%s[/color]" % [name_color.to_html(), name]
	DialogManager.all_characters.append(self)

# tell dialog manager to say something as self
func say(message, sprite = null, s_pos = null, wait_for_advance = true, effect = null, effect_speed = 1):
	if s_pos == null:
		s_pos = default_pos
	
	if sprite:
		show(sprite, s_pos)
	elif default_sprite:
		show(default_sprite, s_pos)
	
	DialogManager.enqueue(DialogManager.say.bind(message, self, wait_for_advance, effect, effect_speed))

# shows a sprite at said position
func show(sprite = null, position = null, clear = true):
	if sprite == null:
		sprite = default_sprite
	if position == null:
		position = default_pos
	
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	DialogManager.enqueue(DialogManager.show.bind(texture, position, clear))

# hides sprite optionaly at pos
func hide(position = null):
	DialogManager.enqueue(DialogManager.hide.bind(position))

# adds a sprite alias for a texture to the sprites dict
func add_sprite(s_name, texture):
	sprites[s_name] = texture

# sets the default sprite that is used when non is specified
func set_def_sprite(sprite):
	var texture = sprite
	if sprite in sprites.keys():
		texture = sprites[sprite]
	
	default_sprite = texture
