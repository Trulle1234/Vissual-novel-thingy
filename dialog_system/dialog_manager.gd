extends Node

signal spoke(message, speaker: DialogCharacter)
signal advanced
signal finished

var speaking = false
var playing
var all_character = []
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
func say(message, speaker: DialogCharacter = null):
	speaking = true
	spoke.emit(message, speaker)
	await advanced

# advances dialogue
func advance():
	if speaking:
		speaking = false
		advanced.emit()
