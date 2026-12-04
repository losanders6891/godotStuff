extends Node

var party = [ #hp, spd, mp, atk, #mananame, name, abilities/spells
	PartyMember.create(10, 2, 10, 3, "Inspiration", "Zane", []),
	PartyMember.create(15, 5, 5, 6, "Roenality", "Roen", []),
	PartyMember.create(8, 4, 15, 2, "Mana", "Louie", []),
	PartyMember.create(20, 3, 7, 5, "Resolve", "Rhett", [])
]

var mainCharacterStats = {
	"Level" : 1,
	"Health" : 10,
	"MaxHealth": 10,
}
var mainCharacterAttacks = {
	"punch": 2 ,
	"kick": 0
}

# target 0 = self, target 1 = enemy
var item_pos = 4
var playerInventory = [
	{
		"name": "the stick",
		"damage": -3,
		"target": 1,
		"pos" : 0,
		"battle_item" : true
	},
	{
		"name": "the stick 2",
		"damage": -4,
		"target": 1,
		"pos" : 1,
		"battle_item" : true
	},
	{
		"name": "potion",
		"damage": 5,
		"target": 0,
		"pos" : 2,
		"battle_item" : true
		
	},
	{
		"name": "the stick 3",
		"damage": -5,
		"target": 1,
		"pos" : 3,
		"battle_item" : true
	}
]
#maybe make AOE eventually
##creates a new item for use in battle.                  
## negative damage hurts, positive heals.            
## to target the party put 0, to target enemies put 1            
func add_battle_item(item_name: String,damage : int, target : int):
	playerInventory.append({"name": item_name, "battle_item" : true,"damage":damage,"target": target,"pos": item_pos})
	item_pos += 1
#main character stats
