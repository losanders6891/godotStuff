extends CharacterBody2D

const speed = 25
const maxRange = 100.0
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
	if stateOfBeing == 0 || stateOfBeing == 0: 
		pass
		#animation 6:30
	elif stateOfBeing == 2 and !beTalking:
		pass
		#animation 7:00
	if beWalking:
		match stateOfBeing:
			idle1:
				pass
			NEWdir1:
				dirNPC = chooseTime([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN])
			moving1:
				moveNPC(delta)

	if Input.is_action_just_pressed("interact") and doesPlayerWantToTalk:
		print("Bwah bwah bwah bwah.")
		beWalking = false
		beTalking = true
		#Animation
		
func chooseTime(array):
	array.shuffle()
	return array.front()
	
func moveNPC(delta):
	if beTalking == false:
		var nextPost = position + dirNPC * speed * delta
		if nextPost.distance_to(startForm) > maxRange:
			position = startForm + startForm.direction_to(position) * maxRange
			dirNPC = position.direction_to(startForm)
			stateOfBeing = 1
			$Timer.start(1.0)
		else:
			position = nextPost
		#position += dirNPC * speed * delta

func _on_chat_npc_1_area_body_entered(body: Node2D) -> void:
	player = body
	doesPlayerWantToTalk = true
	beWalking = false
	stateOfBeing = idle1
	$Timer.stop()
	#13:13
	
func _on_chat_npc_1_area_body_exited(body: Node2D) -> void:
	doesPlayerWantToTalk = false
	beTalking = false
	beWalking = true
	$Timer.start()
	
func _on_timer_timeout() -> void:
	$Timer.wait_time = chooseTime([0.5, 1, 1.5])
	stateOfBeing = chooseTime([idle1, NEWdir1, moving1])	
