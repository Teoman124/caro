extends npc_script

func _start_dialogue():
	# De visser heeft misschien geen wisselende tekst, dus we kunnen de basis logica gebruiken.
	# Maar stel dat we iets speciaals willen doen:
	var lines := [
		{"speaker": npc_name, "text": "De vissen bijten niet vandaag...", "portrait": portraits[0] if portraits.size() > 0 else null},
		{"speaker": npc_name, "text": "Misschien moet ik een andere plek zoeken.", "portrait": portraits[0] if portraits.size() > 0 else null}
	]
	DialogueManager.start_dialogue(lines)
