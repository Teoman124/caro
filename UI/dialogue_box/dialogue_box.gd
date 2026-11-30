# dialogue_box.gd
extends CanvasLayer

# We verwijzen naar de nieuwe node-structuur met MarginContainers
@onready var portrait: TextureRect = $ScreenMargin/PanelContainer/InnerMargin/HBoxContainer/Portrait
@onready var speaker_label: Label = $ScreenMargin/PanelContainer/InnerMargin/HBoxContainer/TextMargin/VBoxContainer/SpeakerLabel
@onready var dialogue_text: RichTextLabel = $ScreenMargin/PanelContainer/InnerMargin/HBoxContainer/TextMargin/VBoxContainer/DialogueText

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
	# Zet de game op pauze voor de speler, maar laat de UI werken
	GameState.change_state(GameState.State.DIALOGUE)
	show()

func _on_line_shown(speaker: String, text: String, portrait_texture: Texture2D = null):
	speaker_label.text = speaker
	dialogue_text.text = text
	dialogue_text.visible_characters = 0 # Begin met alle tekst verborgen
	
	# Stel het portret in (als je dat al wilt ondersteunen)
	if portrait_texture:
		portrait.texture = portrait_texture
		portrait.show()
	else:
		portrait.hide() # Verberg als er geen plaatje is
	
	# Start het typewriter-effect
	typewriter_timer.start()

func _on_dialogue_finished():
	# Zet de game terug naar de speelbare staat
	GameState.change_state(GameState.State.PLAYING)
	hide()
	typewriter_timer.stop()

# Deze functie wordt aangeroepen door de Timer
func _on_typewriter_timeout():
	if dialogue_text.visible_characters < dialogue_text.text.length():
		dialogue_text.visible_characters += 1
	else:
		typewriter_timer.stop() # Stop de timer als alle tekst zichtbaar is

func _unhandled_input(event: InputEvent):
	if not visible:
		return
	if event.is_action_pressed("interact"):
		# Als de timer nog loopt, onthul dan de hele tekst in één keer
		if not typewriter_timer.is_stopped():
			typewriter_timer.stop()
			dialogue_text.visible_characters = -1 # -1 betekent: toon alles
		else:
			# Anders: ga naar de volgende dialoogregel
			DialogueManager.advance()
		get_viewport().set_input_as_handled()
