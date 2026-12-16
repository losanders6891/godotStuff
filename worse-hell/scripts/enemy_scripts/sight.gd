extends RayCast2D

func _process(_delta: float) -> void:
	force_raycast_update()
	if is_colliding():
		if get_parent().is_alive == true:
			#sets the battle scene stats and then starts the battle. be sure to add any variables to the enemy stats global as well
			for i in get_parent().enemyprops:
				print("hi")
				get_parent().enemies.append(Enemy._create(i["health"],i["attack"],i["name"],i["sprite"],i["speed"]))	
			EnemyStats.enemies = get_parent().enemies
			get_parent().is_alive = false
			#causes strange errpr where node paths are wrong
			#BattleGlobals.currentLevel = get_parent().current_scene
			BattleGlobals.save_scene()
			get_tree().change_scene_to_packed(get_parent().battle_Scene)
			BattleFuncs._start_battle()
	if get_parent().is_alive == false:
		get_parent().queue_free()
