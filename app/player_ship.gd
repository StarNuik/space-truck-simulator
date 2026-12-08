extends RigidBody2D

@export var FB_ACCEL: float = 100
@export var LR_ACCEL: float = 50
@export var ROT_ACCEL: float = 180

func _ready() -> void:
	ServiceLocator.player_speed_factory = func():
		return linear_velocity.length()
	pass

func _physics_process(delta: float) -> void:
	var force := _force()
	apply_central_force(force)
	
	var torque := _torque()
	apply_torque(torque)
	pass

func _force() -> Vector2:
	var local_vel_delta := Vector2.ZERO
	
	var forward := Input.get_axis("pc_down", "pc_up")
	local_vel_delta += Vector2.UP * forward * FB_ACCEL
	
	var side := Input.get_axis("pc_left", "pc_right")
	local_vel_delta += Vector2.RIGHT * side * LR_ACCEL
	
	#local_vel_delta *= delta
	var vel_delta := local_vel_delta.rotated(global_rotation)
	
	return vel_delta


func _torque() -> float:
	var rotate := Input.get_axis("pc_rotate_left", "pc_rotate_right")
	if rotate:
		pass
	var torque_delta := rotate * ROT_ACCEL
	torque_delta = deg_to_rad(torque_delta)
	#torque_delta *= delta
	return torque_delta
