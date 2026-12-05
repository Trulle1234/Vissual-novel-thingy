extends RichTextLabel

@onready var name_label: RichTextLabel = %NameLabel
@onready var dialog_anims: AnimationPlayer = %DialogAnimationPlayer

# clears everything and connects the dialog managers spoke signal to output_text
func _ready() -> void:
	text = ""
	name_label.text = ""
	
	DialogManager.spoke.connect(output_text)

# handles input to continue in dialog
func _unhandled_input(event: InputEvent) -> void:
	if DialogManager.speaking and event.is_action_pressed("advance_dialog"):
		DialogManager.advance()
		get_viewport().set_input_as_handled()

# outputs the text to the dialog box, along with speaker name
func output_text(message, speaker: DialogCharacter = null, effect = null, effect_speed = 1):
	name_label.text = speaker.colored_name if speaker else ""
	
	dialog_anims.play("RESET")
	if effect and dialog_anims.has_animation(effect):
		dialog_anims.play(effect)
	
	text = message
