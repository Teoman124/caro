extends npc_script

var times_talked: int = 0

# We overschrijven de basis _start_dialogue
func _start_dialogue():
	times_talked += 1
	var current_text := ""
	
	match times_talked:
		1:
			current_text = "Oh, hallo lieverd! Wat fijn dat je er bent. Kun je mij een plezier doen?"
			# QuestManager.accept_quest("quest_001") # Zet dit aan als je QuestManager werkt
		2:
			current_text = "Ben je al bij de visser geweest? Hij heeft vast wel een taak voor je."
		_:
			current_text = "Blijf vooral even gezellig hangen, hoor."
	
	# We gebruiken de variabelen uit npc.gd (npc_name en portraits)
	# We vullen een tijdelijke array met de huidige tekst
	var lines := [
		{"speaker": npc_name, "text": current_text, "portrait": portraits[0] if portraits.size() > 0 else null}
	]
	DialogueManager.start_dialogue(lines)
