extends State
class_name Jumping_state

var speed : int = 30
var max_speed : int = 350
var direction_x : float = 0
var jump_strenght : int = 800
var gravity_acc : int = 40
var max_height : float = 0

func enter() -> void :
	print(str(self.name) +" entered")
	jump_strenght=get_jump_strenght()
	speed = get_speed()
	max_speed = get_max_speed()

	character.velocity.y = - jump_strenght
	max_height = character.position.y
	
func exit() -> void :
	print(str(self.name) +" exited")
	
func process(_delta:float) -> void :
	
	if character.position.y < max_height : # verifié si la valeur en y est < : = en train de monté
		max_height = character.position.y
	else:
		switch("Falling")
	character.velocity.y = move_toward(character.velocity.y,gravity,gravity_acc)

	direction_x = Input.get_axis("left","right")
	character.velocity.x = move_toward(character.velocity.x,direction_x * max_speed,speed)
	if character.is_on_floor():
		switch("Idle")
	
