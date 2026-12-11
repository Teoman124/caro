# game_state.gd
extends Node

#spwan
var spawn_point_name: String = ""

# De verschillende "modi" waarin je game kan verkeren
enum State {
	PLAYING,    # De speler kan lopen
	DIALOGUE,   # De speler staat stil en praat
	PAUSED,     # Het quick menu is open	
	CUTSCENE    # De cutscene speelt zich af
}

var current_state: State = State.PLAYING

# Een signaal dat we uitzenden zodra de state verandert
signal state_changed(new_state: State)

func change_state(new_state: State):
	if current_state == new_state:
		return
		
	current_state = new_state
	state_changed.emit(current_state)
	
	# Pauzeer de game-wereld automatisch als we in het menu of dialoog zitten
	if current_state == State.PAUSED:
		get_tree().paused = true
	else:
		get_tree().paused = false
