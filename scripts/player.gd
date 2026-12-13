extends CharacterBody2D


@onready var state_list : Array = get_tree().get_nodes_in_group("State")
var active_state : State = null
var state_dic : Dictionary = {}
@export var jump_strenght :int = 1000
@export var gravity_acc : int  = 40
@export var gravity : int  = 980
@export var speed : int = 30
@export var max_speed : int = 350
signal state_exit(state:String)

func _ready() -> void:
	active_state = state_list[0]
	for state: State in state_list:
		state_dic[str(state.name)]=state
		state.character=self
	print(state_dic)
	
func _physics_process(delta: float) -> void :
	if active_state.has_method("process"):
		active_state.process(delta)
	
	$Label.text = active_state.name
	move_and_slide()
	
func emit_state_exit(state:String)-> void :
	state_exit.emit(state)
	
