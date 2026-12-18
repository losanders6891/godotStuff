class_name Enemy extends Node

#TODO: ENEMY CLASS; NO MORE ENEMY DICTIONARIES.

var maxHP: int
var hp: int
var attack: int
var speed: int
var ename: String
var sprite: String

var isdead = false

static func _create(maxHP: int, attack: int, ename: String, sprite: String, speed: int) -> Enemy:
	var instance = Enemy.new()
	
	instance.maxHP = maxHP
	instance.attack = attack
	instance.ename = ename
	instance.sprite = sprite
	instance.speed = speed
	
	instance.hp = maxHP
	
	return instance
