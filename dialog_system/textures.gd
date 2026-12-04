extends Control

@onready var h_box_container: HBoxContainer = $HBoxContainer

# hide all charachter texture slots
func _ready() -> void:
	for c_tex in h_box_container.get_children():
		c_tex.modulate.a = 0
	
	DialogManager.showed.connect(set_texture)
	DialogManager.hid.connect(hide_texture)

# hides all slots and sets a new one
func set_texture(texture, pos):
	var c_texs = h_box_container.get_children()
	
	for c_tex in c_texs:
		c_tex.modulate.a = 0
	
	var slot = c_texs[pos]
	
	slot.modulate.a = 1
	slot.texture = texture

# hides slot or all slots
func hide_texture(pos):
	var c_texs = h_box_container.get_children()
	
	if pos is int:
		c_texs[pos].modulate.a = 0
	else:
		for c_tex in c_texs:
			c_tex.modulate.a = 0
