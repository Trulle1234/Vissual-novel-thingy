extends TextureRect

@onready var bg_blured: TextureRect = %BackgroundBlured
@onready var bg_sub_viewport_container: SubViewportContainer = %BGSubViewportContainer
@onready var bg_animation_player: AnimationPlayer = %BGAnimationPlayer

signal swap_ready

# hide self and connecty signal in dialog namager
func _ready() -> void:
	bg_sub_viewport_container.hide()
	
	DialogManager.set_bg.connect(set_bg_texture)
	bg_animation_player.animation_finished.connect(func(_anim): swap_ready.emit())

# sets textrue and shows self
func set_bg_texture(tex, anim, anim_speed):
	if anim and bg_animation_player.has_animation(anim):
		bg_animation_player.speed_scale = 1
		bg_animation_player.play("RESET")
		bg_animation_player.advance(0)
		
		bg_animation_player.speed_scale = bg_animation_player.get_animation(anim).length / max(0.001, anim_speed)
		bg_animation_player.play(anim)
	
		await swap_ready
	
	texture = tex
	bg_blured.texture = tex
	bg_sub_viewport_container.visible = tex != null
	
	if bg_animation_player.is_playing():
		await bg_animation_player.animation_finished
		
	DialogManager.bg_finished.emit()

# for anims, mark when to swap the texture
func mark_swap():
	swap_ready.emit()
