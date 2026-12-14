extends CharacterBody2D

const speed = 25
var stateOfBeing = idle1
var beWalking = true
var beTalking = false
var player
var doesPlayerWantToTalk = false
var dirNPC = Vector2.RIGHT
var startForm

enum {
	idle1,
	NEWdir1,
	moving1
}

func _ready() -> void:
	randomize()
	startForm = position

func _process(delta):
	#if stateOfBeing == 0 || stateOfBeing == 0: 
		#animation 6:30
	#elif stateOfBeing == 2 and !beTalking:
		#animation 7:00
	#if beWalking:
		match stateOfBeing:
			idle1:
				pass
			NEWdir1:
				dirNPC = chooseTime([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN])
			#moving1:
				 #moveNPC(delta)
				
func chooseTime(array):
	array.shuffle()
	return array.front()
	
#func moveNPC(delta):
	#if !isTalking:
		#position += dir + speed * delta
		

func _on_chat_npc_1_area_area_entered(body):
	if body.has_method("player"):
		player = body
		doesPlayerWantToTalk = true
	#13:13
	
func _on_chat_npc_1_area_area_exited(body):
	$Timer.wait_time = chooseTime([0.5, 1, 1.5])
	stateOfBeing = chooseTime([idle1, NEWdir1, moving1])
	
