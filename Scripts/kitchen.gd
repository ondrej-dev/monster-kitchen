extends Node2D

func _ready() -> void:
	$Closed.position = Vector2(329, -150)
	$Closed.visible = false
	$Button.visible = false

func _process(delta: float) -> void:
	$Label.text = "Orders: " + str(Global.orders) + "/5"
	
	if Global.orders == 5 and $Closed.visible == false:
		$Closed.visible = true
		$Button.visible = true
		var tween = create_tween()
		tween.tween_property($Closed, "position:y", 177.0, 0.4).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)


func _on_button_pressed() -> void:
	Global.orders = 0
	get_tree().reload_current_scene()
