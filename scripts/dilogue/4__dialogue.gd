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
	AGAIN you successfully turn off 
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
	And This time
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(4)
	text3()

func text3() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	When, again
	you hear this guitar

	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(.5)
	text4()
	
func text4() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	You now what to do
	...
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,4)
	await tween.finished
	await wait(2)
	text5()
func text5() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	And you will use the power of the speed
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,3)
	await tween.finished
	await wait(.5)
	text6()	
func text6() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	But beware your speed breaked the reality itself...
	Reality can't follow you
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,5)
	await tween.finished
	await wait(1)
	LoadScene.change_level(1)

func wait(time: float) -> void:
	await get_tree().create_timer(time).timeout
