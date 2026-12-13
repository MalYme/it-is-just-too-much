extends Node2D

@onready var player_node : CharacterBody2D = get_tree().get_first_node_in_group("Player")
@export var level_jump_strenght : int = 2000
@export var  level_gravity : int  = 1200
var windy : bool = false
@export var wind_strenght :int = -100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func set_lvl1_player_parameter() -> void:
	player_node.jump_strenght = level_jump_strenght
	player_node.gravity = level_gravity


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if windy :
		player_node.velocity.x -= wind_strenght
	if Input.is_action_just_pressed("debug_3"):
		player_node.position = Vector2(-2250,-5100)
	if Input.is_action_just_pressed("debug_4"):
		player_node.position = Vector2(2700,-8100)
	if Input.is_action_just_pressed("debug_5"):
		player_node.position = Vector2(1500,-14100)
	if Input.is_action_just_pressed("debug_6"):
		player_node.position = Vector2(-5250,-14100)

func _on_wind_zone_body_entered(_body: Node2D) -> void:
	windy = true
	

func _on_wind_zone_body_exited(_body: Node2D) -> void:
	windy = false

func player_death(player : CharacterBody2D)-> void:
	player.position = Vector2(-5643.0,986.0)


func _on_death_zone_body_entered(body: Node2D) -> void:
	player_death(body)


func _on_power_up_body_entered(_body: Node2D) -> void:
	$CanvasLayer/Label.label_settings.font_size = 1
	$CanvasLayer/Label.visible=true
	var tween : Tween = create_tween()
	tween.tween_property($CanvasLayer/Label,"label_settings:font_size",34,1)
	set_lvl1_player_parameter()
	$Timers/Before1zoom.start()
	get_tree().get_first_node_in_group("power_up").queue_free()
	await get_tree().create_timer(3).timeout
	$CanvasLayer/Label.queue_free()
	

func level_end() -> void:
	LoadScene.change_level(1)

func _on_ending_body_entered(_body: Node2D) -> void:
	level_end()
