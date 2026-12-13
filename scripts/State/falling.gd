extends State
class_name Walking_state

var speed : int = 40
var max_speed : int = 350
var direction_x : float= 0
var gravity_acc : int = 40
var _gravity : int = 980


func enter() -> void :
	print(str(self.name) +" entered")
	gravity_acc = get_gravity_acc()
	_gravity = get_gravity_val()
	speed = get_speed()
	max_speed = get_max_speed()

func exit() -> void :
	print(str(self.name) +" exited")
	
	
func process(_delta:float) -> void:
	if character.is_on_floor():
		switch("Walking")
	
	character.velocity.y = move_toward(character.velocity.y,_gravity,gravity_acc)
	
	if Input.is_action_just_pressed("jump"):
		$"../../Timers/Timer".start()
	if debug : print($"../../Timers/Timer".time_left)
	
	direction_x = Input.get_axis("left","right")
	character.velocity.x = move_toward(character.velocity.x,direction_x * max_speed,speed)
