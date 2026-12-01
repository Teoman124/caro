extends Node2D
class_name npc_script

@export_group("Dialogue")
@export var npc_name: String = "NPC"
@export_multiline var dialogue_lines: PackedStringArray = ["Hallo reiziger!"]
@export var portraits: Array[Texture2D] = [] 

@onready var area: Area2D = %InteractArea

var _player_in_range: bool = false

func _ready():
	if area == null:
		print("❌ FOUT: Kan InteractArea niet vinden in ", name)
		return
	print("✅ Script gestart voor ", name)
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D):
	print("Iets raakte de Area van ", name, ": ", body.name) # Debug 1
	if body.is_in_group("player"):
		print("✅ Speler is in de buurt van ", name) # Debug 2
		_player_in_range = true

func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		print("Speler is weg bij ", name)
		_player_in_range = false

func _unhandled_input(event: InputEvent):
	if not _player_in_range:
		return
	if DialogueManager.is_active:
		return
	if event.is_action_pressed("interact"):
		print("✅ E-toets ingedrukt bij ", name) # Debug 3
		_start_dialogue()
		get_viewport().set_input_as_handled()

func _start_dialogue():
	print("✅ Gesprek starten met ", name) # Debug 4
	var lines := []
	for i in range(dialogue_lines.size()):
		var chosen_portrait: Texture2D = null
		if portraits.size() > 0:
			chosen_portrait = portraits[mini(i, portraits.size() - 1)]
		
		lines.append({
			"speaker": npc_name,
			"text": dialogue_lines[i],
			"portrait": chosen_portrait
		})
	DialogueManager.start_dialogue(lines)
