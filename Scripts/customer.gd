extends Area2D

@export var visible_y: float = 143.0
@export var hidden_y: float = 355.0
var current_index: int = 0
var is_waiting: bool = false

var monsters = [
	{
		"idle": preload("res://Sprites/croc.png"),
		"happy": preload("res://Sprites/croc_happy.png"),
		"burnt": preload("res://Sprites/croc_burnt.png"),
		"wanted_state": 2 # chce upečený steak (2)
	},
	{
		"idle": preload("res://Sprites/octopus.png"),
		"happy": preload("res://Sprites/octopus_happy.png"),
		"burnt": preload("res://Sprites/octopus_burnt.png"),
		"wanted_state": 3 # chobotnice chce spálený steak (3) - klidně změň na 2
	},
	{
		"idle": preload("res://Sprites/vampire.png"),
		"happy": preload("res://Sprites/vampire_happy.png"),
		"burnt": preload("res://Sprites/vampire_burnt.png"),
		"wanted_state": 2 # chce upečený steak (2)
	},
	{
		"idle": preload("res://Sprites/alien.png"),
		"happy": preload("res://Sprites/alien_happy.png"),
		"burnt": preload("res://Sprites/alien_burnt.png"),
		"wanted_state": 3 # chobotnice chce spálený steak (3) - klidně změň na 2
	},
	{
		"idle": preload("res://Sprites/spider.png"),
		"happy": preload("res://Sprites/spider_happy.png"),
		"burnt": preload("res://Sprites/spider_burnt.png"),
		"wanted_state": 2 # chobotnice chce spálený steak (3) - klidně změň na 2
	},
]

func _ready() -> void:
	$Sprite2D.texture = monsters[current_index]["idle"]
	position.y = hidden_y
	slide_in()
	
func _process(delta: float) -> void:
	if current_index < monsters.size():
		Global.wanted_state = monsters[current_index]["wanted_state"]


func _on_area_entered(area: Area2D) -> void:
	# Reaguje jen na steak, když monstrum zrovna čeká u okénka
	if not is_waiting or area.name != "Food":
		return
		
	var current = monsters[current_index]
	
	if Global.food_state == 1:
		$Sprite2D.texture = current["idle"]
	elif Global.food_state == current["wanted_state"]:
		is_waiting = false
		$Sprite2D.texture = current["happy"]
		$AudioStreamPlayer2D.play()
		area.movable = false
		area.visible = false # steak "zmizí" v tlamě monstra
		$Count.start()
		slide_out()
	else:
		$Sprite2D.texture = current["burnt"]
		$AudioStreamPlayer2D.play()

		
func slide_in() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position:y", visible_y, 0.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished
	is_waiting = true
	
func slide_out() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position:y", hidden_y, 0.7).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)

func _on_count_timeout() -> void:
	var food = get_parent().get_node("Food")
	food.position = food.start_pos
	food.visible = true # steak se zase objeví na stolku
	Global.food_state = 1
	Global.orders += 1
	Global.food_state = 1
	
	# Posun na další monstrum v řadě
	current_index += 1
	if current_index < monsters.size():
		$Sprite2D.texture = monsters[current_index]["idle"]
		slide_in()
	else:
		print("VŠICHNI OBSLOUŽENI! Tady vyleze záškodník zpoza trouby!")
