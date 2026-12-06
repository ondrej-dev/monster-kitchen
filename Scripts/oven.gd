extends Node2D
var opened
var closed
var direction
var is_rotating
@export var temp1: float
@export var temp2: float
@export var temp3: float
@export var temp4: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	closed = load("res://Sprites/oven_closed.png")
	opened = load("res://Sprites/oven_opened.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#oven
func _on_area_2d_mouse_entered() -> void:
	$Doors/Sprite2D.texture = opened


func _on_area_2d_mouse_exited() -> void:
	$Doors/Sprite2D.texture = closed
	


#Button 1
func _on_bt_1_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.temperature = temp1
			print(Global.temperature)

#Button 2
func _on_bt_2_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.temperature = temp2
			print(Global.temperature)

#Button 3
func _on_bt_3_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.temperature = temp3
			print(Global.temperature)

#Button 4
func _on_bt_4_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			Global.temperature = temp4
			print(Global.temperature)
