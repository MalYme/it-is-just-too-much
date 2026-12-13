extends AnimatableBody2D
@export var speed : int = -400
@export var move_dist : int = -810
var init_pos :Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	init_pos = position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if position.x < init_pos.x+ move_dist:
		speed = - speed
	elif position.x > init_pos.x  :
		speed = -speed
	position.x += speed * delta
