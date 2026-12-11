extends Node2D

func _ready() -> void:
# Controleer of er een spawn point naam is opgeslagen
	if GameState.spawn_point_name != "":
		var spawn_marker = get_node_or_null(GameState.spawn_point_name)
		
		if spawn_marker and $Player:
			$Player.global_position = spawn_marker.global_position
		else:
			print("⚠️ Waarschuwing: Kan spawn marker of Player niet vinden!")
	
	# Maak de spawn_point_name daarna leeg, zodat we niet per ongeluk 
	# bij een volgend gesprek of scène weer hier naartoe teleporteren.
	GameState.spawn_point_name = ""
