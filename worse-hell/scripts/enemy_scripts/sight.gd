extends RayCast2D

func _process(_delta: float) -> void:
	force_raycast_update()
	if is_colliding():
		if get_parent().is_alive == true:
			#sets the battle scene stats and then starts the battle. be sure to add any variables to the enemy stats global as well
			EnemyStats.enemies = get_parent().enemies
			BattleFuncs._turn_order()
			BattleFuncs.battlestate = "battlestart"
			var tempvar = "You have encountered "
			for i in range(EnemyStats.enemies):
				if i < EnemyStats.enemies.size() - 1:
					tempvar = tempvar + (EnemyStats.enemies[i].name + ", ")
				else:
					tempvar = tempvar + (EnemyStats.enemies[i].name + ".")
			BattleLogue.currentText = tempvar
			BattleFuncs.currentturn = 0
			get_parent().is_alive = false
			
			#causes strange errpr where node paths are wrong
			#BattleGlobals.currentLevel = get_parent().current_scene
			BattleGlobals.save_scene()
			get_tree().change_scene_to_packed(get_parent().battle_Scene)

			
	if get_parent().is_alive == false:
		get_parent().queue_free()
