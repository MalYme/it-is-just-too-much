extends Camera2D

@onready var player_node : CharacterBody2D = get_tree().get_first_node_in_group("Player")
var zoom_target : float = 1
@export var un_zoom : float = .5
@export var base_zoom : float = .8
var can_zoom : bool = false
var diff : int = 0
@export var target_diff : int = 40
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	make_current()
	zoom_target=base_zoom



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	position=player_node.position
	position.y += diff
	
	zoom.x = move_toward(zoom.x,zoom_target,.02)
	zoom.y = move_toward(zoom.y,zoom_target,.02)
		



func start_unzoom() -> void:
	await  get_tree().create_timer(.2).timeout
	zoom_target=un_zoom
	diff = target_diff

func start_zoom() -> void:
	await  get_tree().create_timer(1).timeout
	zoom_target=base_zoom
	
func _on_before_1_zoom_timeout() -> void:
	can_zoom = true


func _on_player_state_exit(state: String) -> void:
	if state=="Jumping" and can_zoom:
		start_unzoom()
	elif state == "Falling":
		start_zoom()
		
