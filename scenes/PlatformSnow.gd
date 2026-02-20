extends Node2D

@export var speed = 400.0

func _ready():
	print("Platform Salju initialized")

func _process(delta):
	if Input.is_action_pressed("ui_left"):
		move_local_x(-speed * delta, false)
	
	if Input.is_action_pressed("ui_right"):
		move_local_x(speed * delta, false)
