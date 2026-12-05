extends TextureRect

@onready var bg_blured: TextureRect = %BackgroundBlured

# hide self and connecty signal in dialog namager
func _ready() -> void:
	hide()
	bg_blured.hide()
	
	DialogManager.set_bg.connect(set_bg_texture)

# sets textrue and shows self
func set_bg_texture(tex):
	if tex == null:
		hide()
		bg_blured.hide()
	else:
		texture = tex
		bg_blured.texture = tex
		
		show()
		bg_blured.show()
