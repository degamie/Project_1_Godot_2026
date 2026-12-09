extends MeshInstance3D
class_name modellightcontroller 
@export_group("Settings")
@export var apply_on_ready:bool=true
@export var auto_detect_meshes: bool = true


# --------------------------------------------------
# MATERIAL / TEXTURE SETTINGS
# --------------------------------------------------

@export_group("PBR Material Settings")

@export var override_albedo: bool = false

@export var albedo_tint: Color = Color.WHITE

@export var override_roughness: bool = false

@export_range(0.0, 1.0, 0.01)
var target_roughness: float = 0.5

@export var override_metallic: bool = false

@export_range(0.0, 1.0, 0.01)
var target_metallic: float = 0.0

@export var override_emission: bool = false

@export var emission_enabled: bool = false

@export var emission_color: Color = Color.WHITE

@export_range(0.0, 64.0, 0.1)
var emission_intensity: float = 1.0

# -1 = preserve imported shading mode
#  0 = Per Pixel
#  1 = Per Vertex
#  2 = Unshaded

@export_range(-1, 2, 1)
var shading_mode_override: int = -1


# --------------------------------------------------
# MESH SHADOW SETTINGS
# --------------------------------------------------

@export_group("Mesh Shadow Settings")

@export var override_mesh_shadows: bool = true

@export_enum(
	"Off",
	"On",
	"Double Sided",
    "Shadows Only"
)
var mesh_shadow_mode: int = 1


# --------------------------------------------------
# LIGHTING SETTINGS
# --------------------------------------------------

@export_group("Lighting Settings")

# Assign DirectionalLight3D, OmniLight3D,
# or SpotLight3D nodes using the Inspector.

@export var controlled_lights: Array[NodePath] = []

@export var override_light_color: bool = false

@export var target_light_color: Color = Color.WHITE

@export var override_light_energy: bool = false

@export_range(0.0, 64.0, 0.1)
var target_light_energy: float = 1.0


# --------------------------------------------------
# SHADOW QUALITY SETTINGS
# --------------------------------------------------

@export_group("Shadow Quality")

@export var override_light_shadows: bool = true

@export var light_shadows_enabled: bool = true

@export_range(0.001, 1.0, 0.001)
var shadow_bias_value: float = 0.05

@export_range(0.0, 10.0, 0.01)
var shadow_normal_bias_value: float = 1.0

@export_range(0.0, 10.0, 0.1)
var shadow_blur_value: float = 1.0

@export_range(0.0, 1.0, 0.01)
var shadow_opacity_value: float = 1.0

@export var override_directional_shadow_distance: bool = false

@export_range(1.0, 500.0, 1.0)
var directional_shadow_distance: float = 80.0


# --------------------------------------------------
# WORLD ENVIRONMENT SETTINGS
# --------------------------------------------------

@export_group("World Environment")

# Example: ../WorldEnvironment

@export var environment_path: NodePath

@export var override_ambient_light: bool = false

@export var ambient_color: Color = Color(0.35, 0.35, 0.4)

@export_range(0.0, 5.0, 0.01)
var ambient_energy: float = 1.0

@export_group("Color Correction")

@export var override_color_correction: bool = false

@export_range(0.0, 3.0, 0.01)
var brightness: float = 1.0

@export_range(0.0, 3.0, 0.01)
var contrast: float = 1.0

@export_range(0.0, 2.0, 0.01)
var saturation: float = 1.0


# --------------------------------------------------
# INITIALIZATION
# --------------------------------------------------

func _ready() -> void:

	if apply_on_ready:
		apply_all_settings()

func apply_all_settings()->void:
	apply_material_settings()
	apply_mesh_shadow_settings()
	apply_light_settings()
	apply_environment_settings()
	print("Model lighting controller's settings are applied")


func collect_meshes(
	current_node: Node,
	output: Array[MeshInstance3D]
) -> void:

	if current_node is MeshInstance3D:
		output.append(current_node as MeshInstance3D)

	for child in current_node.get_children():

		collect_meshes(child, output)


# --------------------------------------------------
# MATERIAL ADJUSTMENT
# --------------------------------------------------

func apply_material_settings() -> void:

	if not auto_detect_meshes:
		return

	var mesh_list: Array[MeshInstance3D] = []

	collect_meshes(self, mesh_list)

	for mesh_instance in mesh_list:

		if mesh_instance.mesh == null:
			continue

		var surface_count: int = mesh_instance.mesh.get_surface_count()

		for surface_index in range(surface_count):

			var original_material: Material = (
				mesh_instance.get_active_material(surface_index)
			)

			if original_material == null:
				continue

			# Duplicate to prevent modifying shared imported resources.

			var new_material := (
				original_material.duplicate(true)
				as BaseMaterial3D
			)

			if new_material == null:
				continue

			# Albedo texture remains intact.
			# Only the color multiplier changes.

			if override_albedo:
				new_material.albedo_color = albedo_tint

			# Surface roughness

			if override_roughness:
				new_material.roughness = target_roughness

			# Metallic reflection

			if override_metallic:
				new_material.metallic = target_metallic

			# Emission / glowing materials

			if override_emission:

				new_material.emission_enabled = emission_enabled

				new_material.emission = emission_color

				new_material.emission_energy_multiplier = (
					emission_intensity
				)

			# Shading mode

			if shading_mode_override >= 0:

				new_material.shading_mode = (
					shading_mode_override
				)

			# Apply without replacing the imported mesh resource.

			mesh_instance.set_surface_override_material(
				surface_index,
				new_material
			)


# --------------------------------------------------
# MESH SHADOW CONTROL
# --------------------------------------------------

func apply_mesh_shadow_settings() -> void:

	if not override_mesh_shadows:
		return

	var mesh_list: Array[MeshInstance3D] = []

	collect_meshes(self, mesh_list)

	for mesh_instance in mesh_list:

		mesh_instance.cast_shadow = mesh_shadow_mode


# --------------------------------------------------
# LIGHT NODE CONTROL
# --------------------------------------------------

func apply_light_settings() -> void:

	for light_path in controlled_lights:

		if light_path.is_empty():
			continue

		var light := get_node_or_null(light_path) as Light3D

		if light == null:
			push_warning(
                "Lighting controller: Invalid light path: "
				+ str(light_path)
			)
			continue

		# Light color

		if override_light_color:
			light.light_color = target_light_color

		# Light intensity

		if override_light_energy:
			light.light_energy = target_light_energy

		# Shadow controls

		if override_light_shadows:

			light.shadow_enabled = light_shadows_enabled

			light.shadow_bias = shadow_bias_value

			light.shadow_normal_bias = (
				shadow_normal_bias_value
			)

			light.shadow_blur = shadow_blur_value

			light.shadow_opacity = shadow_opacity_value

		# Directional light distance

		if (
			override_directional_shadow_distance
			and light is DirectionalLight3D
		):

			var directional := light as DirectionalLight3D

			directional.directional_shadow_max_distance = (
				directional_shadow_distance
			)


# --------------------------------------------------
# ENVIRONMENT CONTROL
# --------------------------------------------------

func apply_environment_settings() -> void:

	if environment_path.is_empty():
		return

	var world_env := (
		get_node_or_null(environment_path)
		as WorldEnvironment
	)

	if world_env == null:
		push_warning("WorldEnvironment not found.")
		return

	if world_env.environment == null:
		push_warning("WorldEnvironment has no Environment resource.")
		return

	# Duplicate environment to avoid shared resource changes.

	var env := (
		world_env.environment.duplicate(true)
		as Environment
	)

	if env == null:
		return

	# Ambient lighting

	if override_ambient_light:

		env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR

		env.ambient_light_sky_contribution = 0.0

		env.ambient_light_color = ambient_color

		env.ambient_light_energy = ambient_energy

	# Color grading

	if override_color_correction:

		env.adjustment_enabled = true

		env.adjustment_brightness = brightness

		env.adjustment_contrast = contrast

		env.adjustment_saturation = saturation

	world_env.environment = env


# --------------------------------------------------
# RUNTIME ADJUSTMENT FUNCTIONS
# --------------------------------------------------

func set_material_roughness(value: float) -> void:

	target_roughness = clampf(value, 0.0, 1.0)

	override_roughness = true

	apply_material_settings()


func set_material_metallic(value: float) -> void:

	target_metallic = clampf(value, 0.0, 1.0)

	override_metallic = true

	apply_material_settings()


func set_light_energy(value: float) -> void:

	target_light_energy = maxf(value, 0.0)

	override_light_energy = true

	apply_light_settings()


func set_light_shadows(enabled: bool) -> void:

	light_shadows_enabled = enabled

	override_light_shadows = true

	apply_light_settings()


func set_mesh_shadows(enabled: bool) -> void:

	override_mesh_shadows = true

	if enabled:
		mesh_shadow_mode = 1
	else:
		mesh_shadow_mode = 0

	apply_mesh_shadow_settings()


func refresh_lighting() -> void:

	apply_all_settings()
