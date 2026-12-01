# dialogue_box.gd
extends CanvasLayer

# Alleen deze nodes bestaan in jouw scène:
@onready var portrait: TextureRect = $MarginContainer/Panel/MarginContainer/Portrait
@onready var dialogue_text: RichTextLabel = $MarginContainer/Panel/MarginContainer2/DialogueText

var typewriter_timer: Timer
@export var typewriter_interval: float = 0.03 # Seconden per letter

func _ready():
	hide()
	
	# Timer voor het typewriter-effect
	typewriter_timer = Timer.new()
	typewriter_timer.wait_time = typewriter_interval
	typewriter_timer.timeout.connect(_on_typewriter_timeout)
	add_child(typewriter_timer)
	
	# Verbind de signalen van je DialogueManager
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_line_shown.connect(_on_line_shown)
	DialogueManager.dialogue_finished.connect(_on_dialogue_finished)

func _on_dialogue_started():
	GameState.change_state(GameState.State.DIALOGUE)
	show()
func _on_line_shown(_speaker: String, text: String, portrait_texture: Texture2D = null):
	# We hebben geen speaker_label, dus we negeren 'speaker' of plakken het voor de tekst
	# Als je de spreker wilt tonen, kun je dit doen:
	# dialogue_text.text = speaker + ": " + text
	# Maar zonder speaker-label laten we het gewoon weg.
	dialogue_text.text = text
	dialogue_text.visible_characters = 0
	
	if portrait_texture:
		portrait.texture = portrait_texture
		portrait.show()
	else:
		portrait.hide()
	
	typewriter_timer.start()

func _on_dialogue_finished():
	GameState.change_state(GameState.State.PLAYING)
	hide()
	typewriter_timer.stop()

func _on_typewriter_timeout():
	if dialogue_text.visible_characters < dialogue_text.text.length():
		dialogue_text.visible_characters += 1
	else:
		typewriter_timer.stop()

func _unhandled_input(event: InputEvent):
	if not visible:
		return
	if event.is_action_pressed("interact"):
		if not typewriter_timer.is_stopped():
			typewriter_timer.stop()
			dialogue_text.visible_characters = -1
		else:
			DialogueManager.advance()
		get_viewport().set_input_as_handled()
