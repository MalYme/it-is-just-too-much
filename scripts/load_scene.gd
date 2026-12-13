extends Node


var levels_path : String = "res://Scenes/levels/"
var levels_array :Array= []
var current_level :int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var level_dir :DirAccess = DirAccess.open(levels_path)
	var level_scene_path :PackedStringArray = level_dir.get_files()
	for path in level_scene_path:
		path= (levels_path+path).trim_suffix(".remap")
		print(path)
		levels_array.append(load(path))
	print(levels_array)


func change_level(next_level : int) -> void:
	
	if current_level+next_level <= len(levels_array)-1 and current_level+next_level>=0:
		print(current_level)
		current_level += next_level
		call_deferred("to_next_scene",current_level)
		

func start_game() ->void :
	current_level=0
	change_level(0)

func to_next_scene(current_level2: int)->void:
	get_tree().change_scene_to_packed(levels_array[current_level2])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("debug_next_scene"):
		change_level(1)
	if Input.is_action_just_pressed("debug_previous_scene"):
		change_level(-1)
		
