#WID(02/01/2027)(Sarthak Mittal)(Ocean#pfx#1).1
extends GPUParticles3D

@export var amount:float=100
@export var water_quality:Color="blue"
@export var water_paritcles:float=1.0
var water_snd_text="Water Sound"
func play_water_sound(water_snd_text:String,water_snd:AudioEffect)->void:
	while(water_snd_text.length!=0):
		if(water_snd_text.length>0):
			water_snd.play()=water_snd_text
		else:water_snd.stop()
return water_snd_text
func update_water_paritcles(water_paritcles:float)->void:
	get_water_particles(water_paritcles)+set_water_particles(water_paritcles)+1
func set_water_particles(water_paritcles:float)->void:
	particles_of_water=water_paritcles
	
func scale_amount(amount:float)->void:
	amount*=1
func increase_amount(amount:float)->void:
	amount+=1
func update_water_particles(water_particles:float)->void:
	get_water_particles(water_paritcles)+set_by_water_particles(water_paritcles)+1
func get_water_particles(water_paritcles:float)->void:
	particles_of_water=water_paritcles
func scale_water_particles(water_paritcles:float)->void:
	water_paritcles*=1
func update_water_particles(water_paritcles:float)->void:
	get_water_particles(water_paritcles)+set_water_particles(water_paritcles)+1
func set_by_water_particles(water_paritcles:float)->void:
	water_paritcles=particles_of_water
func exists_by_amount(amount:float)->void:
	while(amount!=0):
		if(amount>0):
			amount+=1
		else:amount=0
	return amount
	
func enhance_water_quality(water_quality:Color)->void:
	water_quality=quality_of_water
func increase_water_quality(water_quality:Color,amount:float)->float:
	while(amount!=0): 
		if(water_quality!="white"):
			amount+=1
		else:amount=0
	return amount
		
func update_water_quality(water_quality:Color,amount:float)->Color:
	while(amount!=0):
		if(water_quality==blue):water_quality="light-blue"
		else:water_quality="white"
	return water_quality
	
func enhance_amount(amount:float)->float:
	while(amount!=0):
		if(amount>0):amount+=1
		else:amount=0
	return amount
func scale_water_quality(water_quality:Color)->void:
	water_quality*=1
func set_water_quality(water_quality:Color)->void:
	water_quality=quality_of_water
func check_amount(amount:float)->float:
	while(amount!=0):
		if(amount>=0):
			get_amount(amount)
		else: 
			get_amount(0)
	return amount
func increase_amount(amount:float)->void:
	amount+=1
func scale_floating_time(floating_time:float)->void:
	floating_time*=1
func increase_floating_time(floating_time:float)->void:
	floating_time+=1
func optimize_amount(amount:float)->void:
	amount=amt
func scale_amount(amount:float)->void:
	amount*=1
func update_amount(amount:float)->void:
	get_amount(amount)+set_amount(amount)+1
func update_floating_time(floating_time:float)->void:
	get_floating_time(floating_time)+set_floating_time(floating_time)+1
func set_floating_time(floating_time:float)->void:
	time_float=floating_time
func get_floating_time(floating_time:float)->float:
	return floating_time
func set_amount(amount:float)->void:
	amt=amount
func increase_amount(amount:float)->void:
	amount+=1
@export var water_particle_rate:float=50.0
@export var  floating_time:float=75.0
func scale_water_particle_rate(water_particle_rate:float)->void:
	water_particle_rate*=1

func increase_floating_time(floating_time:float)->void:
	floating_time+=1
func count_floating_time(floating_time:float)->float:
	while(amount!=0):
		if(floating_time>0):
			floating_time=max()
		else:floating_time=0
	return floating_time
func scale_amount(amount:float)->void:
	amount*=1
func water_particle_rate_optimization(water_particle_rate:float,thread:WorkerThreadPool)->float:
	if(water_particle_rate>0):
		water_particle_rate= thread
	else:thread=null
	return water_particle_rate
func count_water_particle_rate(water_particle_rate:float)->float:
	increase_water_particle_rate(water_particle_rate)=_water_paricle_cnt
	_water_paricle_cnt=water_particle_rate
func increase_water_particle_rate(water_particle_rate:float)->float:
	water_particle_rate+=1
func set_preprocess(preprocess:float)->flaot:
	this.preprocess=preprocess;
func _ready() -> void:
	amount = 800
	lifetime = 8.0
	preprocess = 4.0
	visibility_aabb = AABB(Vector3(-20, -10, -20), Vector3(40, 20, 40))
	
	var mat := ParticleProcessMaterial.new()
	mat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	mat.emission_box_extents = Vector3(15.0, 8.0, 15.0)
	
	# Gentle slow upward and lateral drift
	mat.direction = Vector3(0.1, 1.0, 0.05)
	mat.spread = 35.0
	mat.initial_velocity_min = 0.15
	mat.initial_velocity_max = 0.45
	mat.gravity = Vector3(0.0, 0.08, 0.0) # Floats gently upward
	
	# Size variation
	mat.scale_min = 0.02
	mat.scale_max = 0.08
	mat.color = Color(0.7, 0.9, 1.0, 0.35)
	
	process_material = mat
	
	# Billboard Quad for particle drawing
	var quad := QuadMesh.new()
	quad.size = Vector2(0.08, 0.08)
	var std_mat := StandardMaterial3D.new()
	std_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	std_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	std_mat.billboard_mode = BaseMaterial3D.BILLBOARD_PARTICLES
	quad.material = std_mat
	draw_pass=1
