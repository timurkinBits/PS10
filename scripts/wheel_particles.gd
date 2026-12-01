extends CPUParticles2D

const SURFACE_COLORS := {
	"Асфальт": Color(0.42, 0.45, 0.50, 0.78),
	"Песок": Color(0.98, 0.75, 0.14, 0.85),
	"Камни": Color(0.47, 0.44, 0.42, 0.85),
	"Узкий проход": Color(0.12, 0.16, 0.23, 0.78),
}

const DEFAULT_COLOR := Color(0.55, 0.57, 0.60, 0.78)

var _current_surface: String = ""


func _ready() -> void:
	amount = 10
	lifetime = 0.34
	one_shot = false
	explosiveness = 0.08
	spread = 22.0
	gravity = Vector2(0, 210)
	initial_velocity_min = 24.0
	initial_velocity_max = 48.0
	scale_amount_min = 2.8
	scale_amount_max = 4.6
	emitting = false
	color = DEFAULT_COLOR


func update_wheel(world_pos: Vector2, surface_type: String, velocity_x: float, is_grounded: bool = true) -> void:
	global_position = world_pos

	var moving: bool = is_grounded and abs(velocity_x) > 5.0
	if moving:
		var dir_x: float = -1.0 if velocity_x > 0.0 else 1.0
		direction = Vector2(dir_x, -0.35).normalized()

	if surface_type != _current_surface:
		_current_surface = surface_type
		color = SURFACE_COLORS.get(surface_type, DEFAULT_COLOR)

	emitting = moving
