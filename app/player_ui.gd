extends Node

@export var speed_label: Label


func _physics_process(delta: float) -> void:
	var speed := ServiceLocator.player_speed_factory.call() as float
	speed_label.text = "Speed: %s" % speed
	pass
