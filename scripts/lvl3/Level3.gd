extends Node2D

@onready var player_node : CharacterBody2D = get_tree().get_first_node_in_group("Player")
@export var  level_gravity : int  = 940
@export var level_gravity_acc : int = 40
@export var level_speed : int = 200
@export var level_max_speed : int = 1000

var respawn_point := Vector2(0,-50)




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_lvl2_player_parameter()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug_3"):
		respawn_point = Vector2(9700,-100)
		player_respan()
	#if Input.is_action_just_pressed("debug_4"):
		#respawn_point = Vector2(800,5950)
		#player_respan()
	#if Input.is_action_just_pressed("debug_5"):
		#respawn_point = Vector2(1500,8950)
		#player_respan()
	if Input.is_action_just_pressed("debug_kp_1"):
		player_respan()
		
	pass
	
	
func set_lvl2_player_parameter() -> void:
	player_node.gravity = level_gravity
	player_node.gravity_acc = level_gravity_acc
	player_node.speed = level_speed
	player_node.max_speed = level_max_speed

func player_respan() -> void:
	player_node.position = respawn_point
	var tween := get_tree().create_tween()
	tween.tween_property($CanvasLayer/Label,"scale",Vector2(1,1),.2)
	await tween.finished
	await get_tree().create_timer(.5).timeout
	$CanvasLayer/Label.scale = Vector2(.0,.0)
	


func _on_death_zone_body_entered(_body: Node2D) -> void:
	player_respan()


func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	body.velocity.y = -960
	print("coucou")

func level_end() -> void:
	LoadScene.change_level(1)

func _on_ending_body_entered(_body: Node2D) -> void:
	level_end()
