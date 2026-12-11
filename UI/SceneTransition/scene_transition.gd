extends CanvasLayer

@onready var fade_rect: ColorRect = $FadeRect

func _ready():
	# Zorg dat het scherm bij de start van de game volledig transparant is
	fade_rect.modulate.a = 0.0

# Deze functie roepen we aan in plaats van change_scene_to_file
func change_scene(scene_path: String) -> void:
	# 1. Fade naar zwart (alpha van 0 naar 1) in 0.5 seconden
	var tween = create_tween()
	tween.tween_property(fade_rect, "modulate:a", 1.0, 0.5)
	
	# Wacht tot het faden klaar is
	await tween.finished
	
	# 2. Wissel de scène
	get_tree().change_scene_to_file(scene_path)
	
	# Wacht 1 frame zodat de nieuwe scène goed geladen is
	await get_tree().process_frame
	
	# 3. Fade weer terug naar transparant (alpha van 1 naar 0)
	var tween_back = create_tween()
	tween_back.tween_property(fade_rect, "modulate:a", 0.0, 0.5)
