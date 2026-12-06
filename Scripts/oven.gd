extends Node2D
var opened
var closed
var button
var doors
var fire
var direction
var is_rotating
var food_inside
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
	fire = load("res://SFX/soundreality-fire-sound-334130.mp3")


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
			oven_process(15, 1)

#Button 2
func _on_bt_2_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(10, 5)

#Button 3
func _on_bt_3_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(5, 10)

#Button 4
func _on_bt_4_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and interactable == true:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			oven_process(2, 50)
			
			
func oven_process(wait_time, temp):
	if food_inside != true:
		return
	$AudioStreamPlayer2D.stream = button
	$AudioStreamPlayer2D.play()
	interactable = false
	Global.temperature = temp
	$Timer.wait_time = wait_time
	$Timer.start()
	$AudioStreamPlayer2D2.play()
	$Fire.visible = true
	print(Global.temperature)
	
func reset():
	$Fire.visible = false
	interactable = true
	Global.temperature = 0
	$AudioStreamPlayer2D2.stop()

func _on_timer_timeout() -> void:
	if food_inside == true:
		if Global.temperature < 25:
			Global.food_state = randi_range(1, 2)
		elif Global.temperature > 25:
			Global.food_state = randi_range(2, 3)
	reset()
	


func _on_doors_area_entered(area: Area2D) -> void:
	food_inside = true


func _on_doors_area_exited(area: Area2D) -> void:
	food_inside = false
	
