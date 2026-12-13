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
	You arrived at the house of your neighbor
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(3)
	text2()
	
func text2() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	And after neutralize him
	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(4)
	text3()

func text3() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	One by one, you're turning the amp off

	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(.5)
	text4(11)
	
func text4(nb : int ) -> void:
	if nb == 0:
		text5()
	else:
		text_label.visible_ratio=0
		text_label.text = str(nb)+">"+str(nb-1)
		var tween :Tween = get_tree().create_tween()
		tween.tween_property(text_label,"visible_ratio",1,1)
		await tween.finished
		await wait(1)
		text4(nb-1)

func text5() -> void:
	text_label.visible_ratio=0
	text_label.text = "
	Thank you for playing our game, 
	even if it is not as much finished as wanted

	"
	var tween :Tween = get_tree().create_tween()
	tween.tween_property(text_label,"visible_ratio",1,2)
	await tween.finished
	await wait(4)
	LoadScene.change_level(1)

func wait(time: float) -> void:
	await get_tree().create_timer(time).timeout
