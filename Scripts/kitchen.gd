extends Node2D
var steak1
var steak2
var steak3

func _ready() -> void:
	steak1 = load("res://Sprites/Steak/steak_cooked.png")
	steak2 = load("res://Sprites/Steak/steak_burnt.png")
	steak3 = load("res://Sprites/Steak/steak_ultra_burnt.png")
	$Closed.position = Vector2(329, -150)
	$Closed.visible = false
	$Button.visible = false

func _process(delta: float) -> void:
	$Label.text = "Orders: " + str(Global.orders) + "/5"
	
	if Global.wanted_state == 1:
		$Croc/Textbox/Sprite2D.texture = steak1
	elif Global.wanted_state == 2:
		$Croc/Textbox/Sprite2D.texture = steak2
	elif Global.wanted_state == 3:
		$Croc/Textbox/Sprite2D.texture = steak3
	
	if Global.orders == 5 and $Closed.visible == false:
		$Closed.visible = true
		$Button.visible = true
		var tween = create_tween()
		tween.tween_property($Closed, "position:y", 177.0, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)


func _on_button_pressed() -> void:
	Global.orders = 0
	get_tree().reload_current_scene()
