extends Node2D
var opened
var closed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	closed = load("res://Sprites/oven_closed.png")
	opened = load("res://Sprites/oven_opened.png")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_mouse_entered() -> void:
	$Area2D/Sprite2D.texture = opened


func _on_area_2d_mouse_exited() -> void:
	$Area2D/Sprite2D.texture = closed
