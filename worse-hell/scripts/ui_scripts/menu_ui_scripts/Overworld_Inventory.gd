extends ItemList
var current_inv = []
var paused = false
const popup = preload("res://scenes/uiscenes/inventory_popup.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update()

func sort():
	pass
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("menu") or Input.is_action_just_pressed("inventory"):
		update()
		
	

func update():
	for i in PartyStats.playerInventory:
		if i not in current_inv:
			var idx = add_item("",preload("res://sprites/misc/icon.svg"),true)
			set_item_tooltip(idx,i["name"])
			set_item_metadata(0, i["battle_item"])
			current_inv.append(i)
			
	for x in range(current_inv.size()):
		if current_inv[x] not in PartyStats.playerInventory:
			current_inv.remove_at(x)
			remove_item(x)
			
func _on_item_clicked(index: int, _at_position: Vector2, mouse_button_index: int) -> void:
	for i in get_children():
		remove_child(i)
	if mouse_button_index == 2:
		var poped:Control = popup.instantiate();
		var e:Rect2 = get_item_rect(index) 
		poped.scale = scale
		poped.position = Vector2(e.position.x - 65,e.position.y-30)
		add_child(poped)

	
	
