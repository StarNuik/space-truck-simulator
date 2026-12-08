extends Area2D

@export var default_color: Color
@export var half_correct_color: Color
@export var correct_color: Color

var color: Color:
	get:
		return $Sprite2D.modulate
	set(val):
		$Sprite2D.modulate = val


func _physics_process(delta: float) -> void:
	var bodies := get_overlapping_bodies()
	color = default_color
	if bodies.size() != 1:
		return
	
	var vessel = bodies[0] as CharacterBody2D
	color = half_correct_color
	if not vessel.velocity.is_zero_approx():
		return
	
	color = correct_color
	pass
