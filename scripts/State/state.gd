@abstract
extends  Node
class_name State


var gravity : float = 980
const debug = false

var character : CharacterBody2D = null

@abstract
func enter() -> void

@abstract
func exit() -> void

func get_jump_strenght() -> int:
	return character.jump_strenght

func get_gravity_acc() -> int:
	return character.gravity_acc

func get_gravity_val() -> int:
	return character.gravity

func get_speed() -> int :
	return character.speed

func get_max_speed() -> int : 
	return character.max_speed

func switch(State_Node_Name: String) -> void:
	character.active_state.exit()
	character.emit_state_exit(State_Node_Name)
	if $"../../Timers/Timer".time_left > 0 and character.active_state.name=="Falling":
		State_Node_Name="Jumping"
		$"../../Timers/Timer".stop()
	character.active_state = character.state_dic[State_Node_Name]
	character.active_state.enter()
