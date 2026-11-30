extends Node
# DialogueManager.gd

signal dialogue_started
signal dialogue_line_shown(speaker: String, text: String, portrait: Texture2D)
signal dialogue_finished

var _current_lines: Array = []
var _current_index: int = 0
var is_active: bool = false
var _current_portrait: Texture2D = null  # Onthoudt het laatst gebruikte portret

func start_dialogue(lines: Array) -> void:
	if lines.is_empty():
		return
	_current_lines = lines
	_current_index = 0
	is_active = true
	_current_portrait = null  # Reset bij een nieuw gesprek
	dialogue_started.emit()
	_show_current_line()

func advance() -> void:
	if not is_active:
		return
	_current_index += 1
	if _current_index >= _current_lines.size():
		_end_dialogue()
	else:
		_show_current_line()

func _show_current_line() -> void:
	var line = _current_lines[_current_index]
	
	# Als de regel een "portrait" key heeft, update dan het huidige portret
	# (ook als de waarde null is, dan wordt het portret verborgen)
	if line.has("portrait"):
		_current_portrait = line["portrait"]
	
	dialogue_line_shown.emit(
		line.get("speaker", ""), 
		line.get("text", ""), 
		_current_portrait  # Stuur altijd het (mogelijk hergebruikte) portret
	)

func _end_dialogue() -> void:
	is_active = false
	_current_lines = []
	_current_index = 0
	_current_portrait = null
	dialogue_finished.emit()
