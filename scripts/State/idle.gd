extends State
class_name Idle_state

func enter() -> void :
	print(str(self.name) +" has entered")
	
func exit() -> void :
	print(str(self.name) +" has exited")

func process(_delta : float) -> void :
	
	if Input.is_action_pressed("left") or Input.is_action_pressed("right"):
		switch("Walking")
	
	if Input.is_action_just_pressed("jump"):
		switch("Jumping")
	
	if not character.is_on_floor():
		switch("Falling")
