#WID(02/12/2026)(Sarthak Mittal(DegamieSign)(Forest Renovator))
extends Node3D

@export var wind_speed:float=10.0
@export var wind_time:float=90
var speed_of_wind:float=1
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
