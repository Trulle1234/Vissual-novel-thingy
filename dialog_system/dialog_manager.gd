extends Node

signal spoke(message, speaker: DialogCharacter)
signal showed(texture, pos)
signal set_bg(texture)
signal hid(pos)
signal wait_for(time)
signal opened_choice(options)

signal advanced
signal finished

var speaking = false
var playing = false

var all_characters = []
var commands = []

# adds a command to queue
func enqueue(command: Callable):
	commands.append(command)

# executes queued commands
func play():
	if playing:
		return
	
	playing = true
	
	while not commands.is_empty():
		var command = commands.pop_front()
		await command.call()
	
	playing = false
	finished.emit()

# displays a message
func say(message, speaker: DialogCharacter = null, wait_for_advance = true):
	speaking = true
	spoke.emit(message, speaker)
	
	if wait_for_advance:
		await advanced

# show texture at
func show(texture, pos, clear):
	showed.emit(texture, pos, clear)

# hide (at pos)
func hide(pos):
	hid.emit(pos)

# sets bg texture
func set_background(texture):
	set_bg.emit(texture)

func choice(options):
	opened_choice.emit(options)

func _wait(time):
	await get_tree().create_timer(time).timeout

# advances dialogue
func advance():
	if speaking:
		speaking = false
		advanced.emit()
