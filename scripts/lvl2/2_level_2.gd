extends Node2D

@onready var player_node : CharacterBody2D = get_tree().get_first_node_in_group("Player")
@export var  level_gravity : int  = 12000
@export var level_gravity_acc : int = 40
@export_category("Zone Parameter")
@export var  zone_gravity : int  = 24000
@export var zone_gravity_acc : int = 180
@export var zone_speed : int = 90
@export var zone_max_speed : int = 900



var respawn_point := Vector2(900,-50)




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug_3"):
		respawn_point = Vector2(1500,3900)
		player_respan()
	if Input.is_action_just_pressed("debug_4"):
		respawn_point = Vector2(800,5950)
		player_respan()
	if Input.is_action_just_pressed("debug_5"):
		respawn_point = Vector2(3500,8950)
		player_respan()
	if Input.is_action_just_pressed("debug_kp_1"):
		player_respan()
	
	
	
func set_lvl2_player_start_parameter() -> void:
	player_node.gravity = level_gravity
	player_node.gravity_acc = level_gravity_acc
	player_node.jump_strenght = 0

func set_lvl2_player_parameter(p_zone_gravity : int , p_zone_gravity_acc : int,p_zone_speed: int ,p_zone_max_speed : int) -> void:
	player_node.gravity = p_zone_gravity
	player_node.gravity_acc =  p_zone_gravity_acc 
	player_node.speed = p_zone_speed
	player_node.max_speed = p_zone_max_speed


func player_respan() -> void:
	player_node.position = respawn_point
	var tween := get_tree().create_tween()
	tween.tween_property($CanvasLayer/Label,"scale",Vector2(1,1),.2)
	await tween.finished
	await get_tree().create_timer(.5).timeout
	$CanvasLayer/Label.scale = Vector2(.0,.0)
	


func _on_area_2d_body_shape_entered(_body_rid: RID, _body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	player_respan()


func _on__body_entered(_body: Node2D) -> void:
	respawn_point = Vector2(1500,3900)


func _on__body_entered_cp2(_body: Node2D) -> void:
	respawn_point = Vector2(800,5950)


func _on_area_2d_body_entered(_body: Node2D) -> void:
	player_respan()


func _on__body_entered_cp3(_body: Node2D) -> void:
	respawn_point = Vector2(3500,8950)


func _on__body_entered_cp_4(_body: Node2D) -> void:
	$"Main Cam".start_unzoom()
	set_lvl2_player_parameter(zone_gravity,zone_gravity_acc,zone_speed,zone_max_speed)


func _on__body_entered_cp_5(_body: Node2D) -> void:
	respawn_point = Vector2(5500,46950)


func _on_power_up_body_entered(_body: Node2D) -> void:
	
	$CanvasLayer/Label2.label_settings.font_size = 1
	$CanvasLayer/Label2.visible=true
	var tween : Tween = create_tween()
	tween.tween_property($CanvasLayer/Label2,"label_settings:font_size",34,1)
	set_lvl2_player_start_parameter()
	get_tree().get_first_node_in_group("power_up").queue_free()
	await get_tree().create_timer(3).timeout
	$CanvasLayer/Label2.queue_free()


func level_end() -> void:
	LoadScene.change_level(1)

func _on_ending_body_entered(_body: Node2D) -> void:
	level_end()
