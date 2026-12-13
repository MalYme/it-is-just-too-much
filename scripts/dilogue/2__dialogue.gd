extends Control
@onready var text_label : Label= $Text

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	text_label.visible_ratio=0
	await wait(.5)
	first_text()

	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func first_text() -> void:
	text_label.text = "
	you successfully turn off (mean destroy)
	the amp of your neighbor
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(3)
	text2()
	
func text2() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	As you thought you were finally able to go back home
	you're starting to hear a song
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,5)
	await tween.finished
	await wait(4)
	text3()

func text3() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	Your neighbor just turn on another of his amp

	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,5)
	await tween.finished
	await wait(.5)
	text4()
	
func text4() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	You need to find it
	...
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,4)
	await tween.finished
	await wait(4)
	text5()
func text5() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	NOW !
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,3)
	await tween.finished
	await wait(.5)
	LoadScene.change_level(1)

func wait(time: float) -> void:
	await get_tree().create_timer(time).timeout
