class_name EnemyOverworld extends CharacterBody2D

#INFO:
#HOW TO CREATE AN ENCOUNTER:
#EDIT THE NODE INSTANCE'S BATTLE STATS
#ADD A DICTIONARY FOR EACH ENEMY IN THE ENCOUNTER
#ADD STRING KEYS WITH "attack", "speed", "name", "sprite" VALUES IN EACH DICTIONARY
#ATTACK IS INT
#SPEED IS INT
#NAME IS STRING
#SPRITE IS path name?
#HEALTH IS INT
@export_category("battle stats")
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var ray2player: RayCast2D = $EyeSight
@export var offsetOfCollider:int = 10
@export var enemies:Array
var roSpeed: float = 5.0
var is_alive = true
var speed:int = 20
var direction:Vector2
var seePlayer:bool = false
var lookPlayer:bool = false
var player = null
var xpAmount: float = 4.0
##DANGER: this is hard coded right now, you may have to manually change it
@export_category("neccessary info")
@export var battle_Scene:PackedScene = preload("res://scenes/battlescenes/battle.tscn")
@export var current_scene: PackedScene = preload("res://scenes/levels/demoLevel.tscn")

func _ready() -> void:
	if !self in get_tree().get_nodes_in_group("Persist"):
		add_to_group("Persist")
	if is_alive == false:
		free()
	if seePlayer:
		position += (player.position - position)/speed
		
	direction = decideTime([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN])
	
func _process(delta: float) -> void:
	if get_parent() is PathFollow2D:
		speed = 20
		get_parent().progress += speed * delta
		
func _physics_process(_delta: float) -> void:
	if not get_parent() is PathFollow2D:
		if seePlayer and player != null:
			ray2player.target_position = ray2player.to_local(player.global_position)
			ray2player.force_raycast_update()
			#Adjust the raycast2D in order to point directly to the middle of the player, not the top-left
			if not ray2player.is_colliding():
				var Endir = global_position.direction_to(player.global_position)
				velocity = Endir * speed
			
				var tarAngle = global_position.angle_to_point(player.global_position) - deg_to_rad(180)
				#rotation = lerp_angle(rotation, tarAngle, roSpeed * delta)
				rotation = rotate_toward(rotation, tarAngle, roSpeed * _delta) 
			else:
				moveRandom(_delta)
		else:
			moveRandom(_delta)
		move_and_slide()
		
		# New fun stuff that will be implemented when ZG finishes his stats for the party memeber
		# Note: Acquire the information from the enemy that its health is less than or equal to zero,
		# then ensure that you can acess the stat of XP for the player and add it to the playerXP
		# Information about patry XP added as a whole will be added later.
#func bestowXP():
	#if EnemyStats.enemyOneStats["Health"] <= 0:
		
func moveRandom(delta):
	var depth_Ray = 25
	$DepthPerception.target_position = to_local(global_position + direction * depth_Ray)
	$DepthPerception.force_raycast_update()
	if $DepthPerception.is_colliding():
		var collider = $DepthPerception.get_collider()
		if collider is StaticBody2D :
			var turnThyAngles = [PI / 2, -PI / 2]
			direction = direction.rotated(decideTime(turnThyAngles)).round()
			$DepthPerception.force_raycast_update()
			
			$DepthPerception.target_position = to_local(global_position + direction * depth_Ray)
			$DepthPerception.force_raycast_update()
			if $DepthPerception.is_colliding():
				direction = -direction # Turn 180 degrees if both sides/front are blocked
	#velocity = direction * speed
	#var TargetEAngle = direction.angle() - PI
	#rotation = rotate_toward(rotation, TargetEAngle, roSpeed * delta)
		
	if !seePlayer:
		velocity = direction * speed  
		var TargetEAngle = direction.angle() - PI
		rotation = rotate_toward(rotation, TargetEAngle, roSpeed * delta)
			#elif direction == decideTime([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN]):
				#direction = decideTime(Vector2.RIGHT)
	#else :
		#velocity = Vector2.ZERO
	#move_and_slide()

func save():
	var save_dict = {
		"filename" : get_scene_file_path(),
		"parent" : get_parent().get_path(),
		"pos_x" : position.x, # Vector2 is not supported by JSON
		"pos_y" : position.y,
		"scale_x":scale.x,
		"scale_y":scale.y,
		"rot": rotation,
		"is_alive" : is_alive,
		"enemies": enemies
		}
	return save_dict


func _on_area_2d_body_entered(body: Node2D) -> void:
	player = body
	seePlayer = true

func _on_area_2d_body_exited(_body: Node2D) -> void:
	player = null
	seePlayer = false
	
func _on_search_direction_time_timeout() -> void:
	$SearchDirectionTime.wait_time = decideTime([1.5, 2.0, 2.5])
	if not seePlayer:
		direction = decideTime([Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN])
		
func decideTime(array):
	array.shuffle()
	return array.front()
	
