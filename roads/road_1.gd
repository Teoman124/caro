extends Node2D

func _on_area_road_2_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		# Wissel de scène pas als de physics engine klaar is
		GameState.spawn_point_name = "Spawn_From_Road1"
		SceneTransition.change_scene("res://roads/Road2.tscn")
