class_name AttackButton extends Button
@export var attack: String


func _ready() -> void:
	pressed.connect(_basic_attack)


func _basic_attack():
	#TODO: incorporate the enemy targetting system
	#also make attack damage correlate with what party member is attacking
	EnemyStats.enemyOneStats["Health"]-= PartyStats.mainCharacterAttacks[attack]
	BattleLogue.currentText = "You dealt " + str(PartyStats.mainCharacterAttacks[attack]) + " damage."
	BattleFuncs._is_dead();
	await(BattleFuncs._enemy_turn())
	BattleFuncs._is_dead();
			
