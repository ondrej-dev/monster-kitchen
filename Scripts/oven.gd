extends Node2D
var opened
var closed
var button
var doors
var direction
var is_rotating
var interactable: bool
@export var temp1: float
@export var temp2: float
@export var temp3: float
@export var temp4: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	closed = load("res://Sprites/oven_closed.png")
	opened = load("res://Sprites/oven_opened.png")
	$Fire.visible = false
	interactable = true
	button = load("res://SFX/soundreality-switch-150130.mp3")
	doors = load("res://SFX/universfield-opening-metal-door-199581.mp3")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#oven
func _on_area_2d_mouse_entered() -> void:
	if interactable == true:
		$Doors/Sprite2D.texture = opened
		$AudioStreamPlayer2D.stream = doors
		$AudioStreamPlayer2D.play()
	elif interactable == false:
		$Doors/Sprite2D.texture = closed


func _on_area_2d_mouse_exited() -> void:
	if interactable == true:
		$Doors/Sprite2D.texture = closed
		$AudioStreamPlayer2D.stream = doors
		$AudioStreamPlayer2D.play()
	


#Button 1
func _on_bt_1_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(15, temp1)

#Button 2
func _on_bt_2_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(10, temp2)

#Button 3
func _on_bt_3_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(5, temp3)

#Button 4
func _on_bt_4_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(2, temp4)
			
func oven_process(wait_time, temp):
	$AudioStreamPlayer2D.stream = button
	$AudioStreamPlayer2D.play()
	interactable = false
	Global.temperature = temp
	$Timer.wait_time = wait_time
	$Timer.start()
	$Fire.visible = true
	print(Global.temperature)
	
func reset():
	$Fire.visible = false
	interactable = true
	Global.temperature = 0


func _on_timer_timeout() -> void:
	reset()
