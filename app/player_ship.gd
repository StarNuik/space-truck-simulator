extends CharacterBody2D

@export var ACCEL: float = 100

func _ready() -> void:
	ServiceLocator.player_speed_factory = func():
		return velocity.length()
	pass

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("pc_left", "pc_right", "pc_up", "pc_down")
	
	velocity = velocity + direction * ACCEL * delta

	move_and_slide()
	pass
