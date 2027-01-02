#WID(2/1/2027)(Sarthak Mittal(DegamieSign)(AICharacter(perceptron)
extends Node3D

enum State{IDLE,WALK,RUN,DODGE,ATTACK,SPRINT,TALK}
@export var peceptronresp:String="Perceprton response"
@export_group("AI NPC Orchestrator")
@export var ochestrator:bool=true
@export var is_hostile:bool=true
@export var can_move:bool=true
func is_moving(can_move:bool)->void:
	can_move=move_toward(1,1,1)
func set_ochestrator(ochestrator:bool)->void:
	while(peceptronresp.length()!=0):
		if(ochestrator==true):
			peceptronresp="Perceptron response has been recieved "
		else:
			peceptronresp="Perceptron response yet be recieved"
	return peceptronresp
func can_hostile(is_hostile:bool)->void:
	is_hostile=true
func is_move(can_move:bool)->void:
	can_move=true
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
