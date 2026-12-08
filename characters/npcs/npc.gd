extends Node2D
class_name npc_script

@export_group("Dialogue")
@export var npc_name: String = "NPC"
@export_multiline var dialogue_lines: PackedStringArray = ["Hallo reiziger!"]
@export var portraits: Array[Texture2D] = [] 

@onready var area: Area2D = %InteractArea

func _ready():
	area.body_entered.connect(_on_body_entered)
	area.body_exited.connect(_on_body_exited)

# Als de speler in de buurt komt, melden we ons aan bij de manager
func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		InteractionManager.register_interactable(self)

# Als de speler weggaat, melden we ons af
func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		InteractionManager.unregister_interactable(self)

# Deze functie wordt aangeroepen door de InteractionManager
func interact():
	_start_dialogue()

func _start_dialogue():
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
