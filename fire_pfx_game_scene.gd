#WID(28/11/2026)(Sarthak Mittal(DegamieSign)(fire#particle#sys)
extends Node3D
class_name fireparticlesystem
@export_group("Fire Settings")

@export var auto_start: bool = true

@export_range(10, 1000, 1)
var particle_amount: int = 180

@export_range(0.1, 5.0, 0.05)
var particle_lifetime: float = 1.4

@export_range(0.1, 3.0, 0.05)
var fire_intensity: float = 1.0

@export_range(0.1, 3.0, 0.05)
var flame_width: float = 0.4

@export_range(0.1, 5.0, 0.05)
var flame_height: float = 1.5

@export_range(0.0, 2.0, 0.05)
var prewarm_seconds: float = 0.8
func set_preprewarm_seconds(floatprewarm_seconds:float)->void:
	floatprewarm_seconds=seconds_prewarm


# --------------------------------------------------
# FIRE MOVEMENT
# --------------------------------------------------

@export_group("Fire Movement")

@export_range(0.0, 180.0, 1.0)
var flame_spread: float = 18.0

@export_range(0.0, 15.0, 0.1)
var flame_speed_min: float = 1.5

@export_range(0.0, 15.0, 0.1)
var flame_speed_max: float = 3.8

@export var flame_gravity: Vector3 = Vector3(0, -0.5, 0)

@export_range(0.0, 50.0, 0.1)
var flame_acceleration: float = 1.5


# --------------------------------------------------
# TURBULENCE
# --------------------------------------------------

@export_group("Fire Turbulence")

@export var turbulence_enabled: bool = true

@export_range(0.0, 10.0, 0.1)
var turbulence_strength: float = 1.4

@export_range(0.1, 30.0, 0.1)
var turbulence_scale: float = 5.0


# --------------------------------------------------
# FIRE APPEARANCE
# --------------------------------------------------

@export_group("Fire Appearance")

@export var inner_color: Color = Color(1.0, 0.95, 0.45)

@export var middle_color: Color = Color(1.0, 0.35, 0.02)

@export var outer_color: Color = Color(0.65, 0.04, 0.005)

@export_range(0.0, 8.0, 0.1)
var glow_strength: float = 2.0


# --------------------------------------------------
# FIRE LIGHT
# --------------------------------------------------

@export_group("Fire Lighting")

@export var fire_light: OmniLight3D

@export var animate_light: bool = true

@export_range(0.0, 1.0, 0.01)
var light_flicker_strength: float = 0.2

@export_range(0.1, 50.0, 0.1)
var light_flicker_speed: float = 15.0


# --------------------------------------------------
# INTERNAL VARIABLES
# --------------------------------------------------

var _particle_material: ParticleProcessMaterial

var _fire_shader_material: ShaderMaterial

var _base_light_energy: float = 1.0

var _elapsed: float = 0.0

var _is_burning: bool = false

func _ready()->void:
	_build_fire_system()
	if fire_light != null:
		_base_light_energy = fire_light.light_energy
	_is_burning = auto_start
	emitting = auto_start
	if auto_start:
		restart()
set_process(animate_light and fire_light != null)
print("Fire Particle System Initialized")


# --------------------------------------------------
# BUILD FIRE SYSTEM
# --------------------------------------------------

func build_fire_system() -> void:
	amount = particle_amount
	lifetime = particle_lifetime
	speed_scale = 1.0
	randomness = 0.65

	explosiveness = 0.0

	local_coords = true

	preprocess = prewarm_seconds

	visibility_aabb = AABB(
		Vector3(-3, -1, -3),
		Vector3(6, 8, 6)
	)

	# Generate particle process material.

	_particle_material = create_particle_material()

	process_material = _particle_material

	# Generate procedural fire shader.

	_fire_shader_material = create_fire_shader()

	# Generate particle mesh.

	var flame_mesh := QuadMesh.new()

	flame_mesh.size = Vector2(
		flame_width * 2.2,
		flame_height
	)

	flame_mesh.material = _fire_shader_material

	draw_passes = 1

	draw_pass_1 = flame_mesh


# --------------------------------------------------
# PARTICLE PROCESS MATERIAL
# --------------------------------------------------

func create_particle_material() -> ParticleProcessMaterial:

	var material := ParticleProcessMaterial.new()

	# Emission shape

	material.emission_shape = (
		ParticleProcessMaterial.EMISSION_SHAPE_BOX
	)

	material.emission_box_extents = Vector3(
		flame_width,
		0.08,
		flame_width
	)

	# Upward flame direction

	material.direction = Vector3.UP

	material.spread = flame_spread

	material.gravity = flame_gravity

	# Particle velocity

	material.initial_velocity_min = flame_speed_min

	material.initial_velocity_max = flame_speed_max

	# Acceleration

	material.linear_accel_min = flame_acceleration * 0.5

	material.linear_accel_max = flame_acceleration

	# Particle rotation

	material.angle_min = -15.0

	material.angle_max = 15.0

	material.angular_velocity_min = -35.0

	material.angular_velocity_max = 35.0

	material.particle_flag_rotate_y = true

	# Particle scaling

	material.scale_min = 0.45

	material.scale_max = 0.9

	material.scale_curve = create_scale_curve()

	# Random lifetime

	material.lifetime_randomness = 0.3

	# Turbulence

	material.turbulence_enabled = turbulence_enabled

	material.turbulence_influence_min = (
		turbulence_strength * 0.5
	)

	material.turbulence_influence_max = (
		turbulence_strength
	)

	material.turbulence_noise_scale = turbulence_scale

	material.turbulence_noise_speed = Vector3(
		0.0,
		1.5,
		0.0
	)

	material.turbulence_noise_strength = 1.0

	# Fire color animation

	material.color = Color.WHITE

	material.color_ramp = create_fire_gradient()

	return material


# --------------------------------------------------
# FIRE COLOR GRADIENT
# --------------------------------------------------

func create_fire_gradient() -> GradientTexture1D:

	var gradient := Gradient.new()

	# Initial flame color

	gradient.set_color(
		0,
		inner_color
	)

	# Final flame color

	gradient.set_color(
		1,
		Color(0.12, 0.015, 0.002, 0.0)
	)

	# Middle orange

	gradient.add_point(
		0.30,
		middle_color
	)

	# Outer red

	gradient.add_point(
		0.72,
		Color(
			outer_color.r,
			outer_color.g,
			outer_color.b,
			0.65
		)
	)

	var gradient_texture := GradientTexture1D.new()

	gradient_texture.gradient = gradient

	return gradient_texture


# --------------------------------------------------
# PARTICLE SCALE CURVE
# --------------------------------------------------

func create_scale_curve() -> CurveTexture:

	var curve := Curve.new()

	curve.add_point(Vector2(0.0, 0.4))

	curve.add_point(Vector2(0.3, 1.0))

	curve.add_point(Vector2(0.7, 0.65))

	curve.add_point(Vector2(1.0, 0.05))

	var texture := CurveTexture.new()

	texture.curve = curve

	return texture


# --------------------------------------------------
# PROCEDURAL FIRE SHADER
# --------------------------------------------------

func create_fire_shader() -> ShaderMaterial:

	var shader := Shader.new()

	shader.code = """
shader_type spatial;

render_mode unshaded,
    cull_disabled,
    depth_draw_never,
    blend_mix;

uniform float glow_strength = 2.0;

void fragment() {

    vec2 p = UV * 2.0 - 1.0;

    // Narrow the flame towards its top.

    float width = mix(1.0, 0.35, UV.y);

    vec2 flame_shape = vec2(
        p.x / max(width, 0.2),
        p.y * 0.75
    );

    float radius = length(flame_shape);

    // Soft flame edges.

    float edge = 1.0 - smoothstep(
        0.65,
        1.05,
        radius
    );

    // Central bright fire region.

    float core = 1.0 - smoothstep(
        0.0,
        0.85,
        length(vec2(p.x * 1.5, p.y * 0.8))
    );

    ALBEDO = COLOR.rgb;

    EMISSION = COLOR.rgb * (
        glow_strength + core * 0.5
    );

    ALPHA = COLOR.a * edge;
}
"""

	var shader_material := ShaderMaterial.new()

	shader_material.shader = shader

	shader_material.set_shader_parameter(
		"glow_strength",
		glow_strength
	)

	return shader_material


# --------------------------------------------------
# ANIMATED FIRE LIGHT
# --------------------------------------------------

func _process(delta: float) -> void:

	if not animate_light:
		return

	if fire_light == null or not _is_burning:
		return

	_elapsed += delta * light_flicker_speed

	var flicker := (
		sin(_elapsed) +
		sin(_elapsed * 2.31) * 0.5
	) / 1.5

	fire_light.light_energy = (
		_base_light_energy *
		fire_intensity *
		(1.0 + flicker * light_flicker_strength)
	)


# --------------------------------------------------
# FIRE INTENSITY CONTROL
# --------------------------------------------------

func set_fire_intensity(value: float) -> void:

	fire_intensity = clampf(value, 0.0, 3.0)

	if _particle_material != null:

		_particle_material.color = Color(
			fire_intensity,
			fire_intensity,
			fire_intensity,
			1.0
		)

	if _fire_shader_material != null:

		_fire_shader_material.set_shader_parameter(
			"glow_strength",
			glow_strength * fire_intensity
		)


# --------------------------------------------------
# FIRE SIZE CONTROL
# --------------------------------------------------

func set_fire_size(width: float, height: float) -> void:

	flame_width = maxf(width, 0.01)

	flame_height = maxf(height, 0.01)

	var mesh := draw_pass_1 as QuadMesh

	if mesh != null:

		mesh.size = Vector2(
			flame_width * 2.2,
			flame_height
		)

	if _particle_material != null:

		_particle_material.emission_box_extents = Vector3(
			flame_width,
			0.08,
			flame_width
		)


# --------------------------------------------------
# IGNITE FIRE
# --------------------------------------------------

func ignite() -> void:

	_is_burning = true

	emitting = true

	restart()

	print("Fire Ignited")


# --------------------------------------------------
# EXTINGUISH FIRE
# --------------------------------------------------

func extinguish() -> void:

	_is_burning = false

	emitting = false

	if fire_light != null:

		fire_light.light_energy = 0.0

	print("Fire Extinguished")


# --------------------------------------------------
# FIRE RESET
# --------------------------------------------------

func reset_fire() -> void:

	emitting = false

	_is_burning = false

	restart()

	print("Fire System Reset")


# --------------------------------------------------
# REFRESH FIRE SYSTEM
# --------------------------------------------------

func refresh_fire() -> void:

	build_fire_system()

	emitting = _is_burning

	if _is_burning:
		restart()
