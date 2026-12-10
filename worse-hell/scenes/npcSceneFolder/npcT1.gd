extends CharacterBody2D

const speed = 25
#var stateOfBeing = idle
var beWalking = true
var beTalking = false
var player
var doesPlayerWantToTalk = false
var dirNPC = Vector2.RIGHT
var startForm

func _ready() -> void:
	randomize()
	startForm = position
