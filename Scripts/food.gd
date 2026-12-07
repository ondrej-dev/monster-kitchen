extends Area2D
var raw
var cooked
var burnt
var movable = false
var start_pos: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_pos = Vector2(122, 285)
	raw = load("res://Sprites/Steak/steak_raw.png")
	cooked = load("res://Sprites/Steak/steak_burnt.png")
	burnt = load("res://Sprites/Steak/steak_ultra_burnt.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.food_state == 1:
		$Sprite2D.texture = raw
	elif Global.food_state == 2:
		$Sprite2D.texture = cooked
	elif Global.food_state == 3:
		$Sprite2D.texture = burnt
		
	if movable == true:
		position = get_global_mouse_position()


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if movable == false:
				movable = true
			elif movable == true:
				movable = false
