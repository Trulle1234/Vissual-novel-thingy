extends TextureRect

# hide self and connecty signal in dialog namager
func _ready() -> void:
	hide()
	
	DialogManager.set_bg.connect(set_bg_texture)

# sets textrue and shows self
func set_bg_texture(tex):
	if tex == null:
		hide()
	else:
		texture = tex
		show()
