extends Area2D
var happy
var croc
var burnt
@export var visible_y: float = 143.0
@export var hidden_y: float = 355.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	happy = load("res://Sprites/croc_happy.png")
	croc = load("res://Sprites/croc.png")
	burnt = load("res://Sprites/croc_burnt.png")
	position.y = hidden_y
	slide_in()

func slide_in() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position:y", visible_y, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
func slide_out() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position:y", hidden_y, 0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	if Global.food_state == 1:
		$Sprite2D.texture = croc
	elif Global.food_state == 2:
		$Sprite2D.texture = happy
		slide_out()
		Global.food_state = 1
		Global.food_pos = Vector2(122, 285)
	elif Global.food_state == 3:
		$Sprite2D.texture = burnt
		


#func _on_timer_timeout() -> void:
	#slide_out()
