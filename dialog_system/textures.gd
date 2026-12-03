extends Control

# hide all charachter texture slots
func _ready() -> void:
	for c_tex in get_children():
		c_tex.hide()
	
	DialogManager.showed.connect(set_texture)
	DialogManager.hid.connect(hide_texture)

# hides all slots and sets a new one
func set_texture(texture, pos):
	var c_texs = get_children()
	
	for c_tex in c_texs:
		c_tex.hide()
	
	var slot = c_texs[pos]
	
	slot.texture = texture
	slot.show()

func hide_texture(pos):
	var c_texs = get_children()
	
	if pos:
		c_texs[pos].hide()
	else:
		for c_tex in c_texs:
			c_tex.hide()
