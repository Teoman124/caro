# interaction_manager.gd
extends Node

# Een lijst waarin we alle objecten bijhouden waar de speler bij in de buurt is
var _nearby_interactables: Array[Node] = []

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		# We mogen alleen interacteren als we aan het spelen zijn
		if GameState.current_state != GameState.State.PLAYING:
			return
			
		if _nearby_interactables.is_empty():
			return
			
		var player = get_tree().get_first_node_in_group("player")
		if not player:
			return
			
		# Zoek het dichtstbijzijnde object uit de lijst
		var closest_obj: Node = null
		var min_distance: float = INF
		
		for obj in _nearby_interactables:
			# We checken of het object nog wel bestaat
			if is_instance_valid(obj):
				var dist = player.global_position.distance_to(obj.global_position)
				if dist < min_distance:
					min_distance = dist
					closest_obj = obj
					
		# Als we er eentje hebben gevonden, en hij heeft de functie 'interact', voer die uit!
		if closest_obj and closest_obj.has_method("interact"):
			closest_obj.interact()
			get_viewport().set_input_as_handled()

# Deze functies worden aangeroepen door de NPC's als de speler in de buurt komt
func register_interactable(obj: Node) -> void:
	if not _nearby_interactables.has(obj):
		_nearby_interactables.append(obj)

func unregister_interactable(obj: Node) -> void:
	_nearby_interactables.erase(obj)
