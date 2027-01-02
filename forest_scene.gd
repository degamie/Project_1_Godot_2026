#WID(2/1/2027)(Sarthak Mittal(DegamieSign)(Forest Renovator))
extends Node3D

@export var wind_speed:float=10.0
@export var wind_time:float=90
@export var optimize_wind: bool = true
var speed_of_wind:float=1
var optimized_speed:float=8.0
var wind_variation:float=10.0
func wind_optimize_quality(optimize_wind: bool)->void:
	optimize_wind=check_wind_variation(wind_time)
func wind_sound(wind_snd:AudioEffect,wind_snd_txt:String)->void:
	while(wind_snd!=null):		
		if(wind_snd_txt=="wind"):
			wind_snd=Wind
		else:wind_snd=null
	
	return wind_snd
func wind_enhancement(wind_variation:float,optimized_speed:float)->void:
	scale_wind_variation(wind_variation)+=optimized_speed
func find_by_wind_variation(wind_variation:float)->void:
	if(wind_time>0):check_wind_variation(wind_variation)
	else: check_wind_variation(0)
func scale_wind_paricles(wind_particles:float)->void:
	wind_particles*=1
func check_wind_variation(wind_variation:float)->float:
	while(wind_variation!=0):
		if(wind_variation>0):
			wind_variation+=1
		else:wind_variation=0
	return wind_variation
	
func max_wind_speed(wind_speed:float)->flaot:
	while(wind_speed!=0):
		if(wind_speed>0):wind_speed+=100
		else:increase_speed_of_wind(0.0)	
	return wind_speed
	
func enhance_wind_time(wind_time:float)->void:
	wind_time+=time_of_wind
func optimized_wind_time(wind_time:float)->void:
	time_of_wind+=wind_time
func scale_wind_speed(speed_of_wind:float)->void:
	speed_of_wind*=1
func set_wind_variation(wind_variation:float)->void:
	variation_of_wind=wind_variation
func scale_wind_variation(wind_variation:float)->void:
	wind_variation*=1
func increase_wind_variation(wind_variation:float)->void:
	wind_variation+=1
func update_wind_speed(wind_speed:float)->void:
	get_wind_speed(wind_speed)+set_wind_speed(wind_speed)+1
func calculate_wind_speed(speed_of_wind:float)->void:
	increase_speed_of_wind(speed_of_wind)+=find_wind_time(wind_time) 
func increase_wind_variation(wind_variation:float)->void:
	wind_variation+=1
func _ready()->void:
	optimized_speed=speed_of_wind
func optimize_wind_speed(delta:float)->void:
	if not optimize_wind:
		return wind_speed
	optimized_speed=clampf(
			   target_wind_speed,
		min_wind_speed,
		max_wind_speed
	)

	# Add natural wind variation
	wind_variation = randf_range(
		-turbulence,
		turbulence
	)

	wind_speed = clampf(
		optimized_speed + wind_variation,
		min_wind_speed,
		max_wind_speed
	)

	return wind_speed


func _process(delta: float) -> void:
	optimize_wind_speed(delta)
func scale_speed_of_wind(speed_of_wind:float)->void:
	speed_of_wind*=1
func increase_speed_of_wind(speed_of_wind:float)->void:
	wind_speed+=1
func set_wind_time(wind_time:float)->void:
	time_of_wind=wind_time
func scale_wind_speed(wind_speed:float)->void:
	wind_speed*=1
func find_wind_time(wind_time:float,wind_speed:float)->float:
	while(wind_speed!=0):
		if(wind_time>0):
			wind_time+=1
		else:wind_time=0
	
	return wind_time
	
func set_wind_speed(wind_speed:float)->void:
	speed_of_wind=wind_speed
	
func scale_wind_speed(wind_speed:float)->void:
	wind_speed*=1
func increase_wind_speed(wind_speed:float)->void:
	wind_speed+=1
