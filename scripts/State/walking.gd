extends State
class_name Falling_state

var speed : int = 30
var max_speed : int = 350
var direction_x :float = 0


func enter() -> void :
	print(str(self.name) +" entered")
	speed = get_speed()
	max_speed = get_max_speed()


func exit() -> void :
	print(str(self.name) +" exited")
	
func process(_delta:float) -> void :
	if not character.is_on_floor():
		switch("Falling")
	
	direction_x = Input.get_axis("left","right")
	character.velocity.x = move_toward(character.velocity.x,direction_x * max_speed,speed)
	
	if character.velocity == Vector2.ZERO:
		switch("Idle")
	if Input.is_action_just_pressed("jump"):
		switch("Jumping")
