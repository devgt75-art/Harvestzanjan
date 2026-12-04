extends Node2D

const SAVE_PATH := "user://harvest_zanjan_save.json"
const WORLD := Vector2(2200, 1600)
const SPEED := 190.0
const FARMER_TEXTURE = preload("res://assets/sprites/farmer.svg")
const VILLAGER_TEXTURE = preload("res://assets/sprites/villager.svg")
const WORLD_TILES_TEXTURE = preload("res://assets/kenney/roguelikeSheet_transparent.png")
const CHARACTER_TEXTURE = preload("res://assets/kenney/roguelikeChar_transparent.png")
const CHICKEN_TEXTURE = preload("res://assets/sprites/chicken.svg")
const COW_TEXTURE = preload("res://assets/sprites/cow.svg")
const SEASONS := ["Spring", "Summer", "Autumn", "Winter"]
const WEATHER := ["Sunny", "Cloudy", "Rainy"]
const CROP_DATA := {
	"Turnip":{"days":3,"season":[0,1],"sell":42,"color":Color("#e9d8bd")},
	"Potato":{"days":5,"season":[0,1,2],"sell":78,"color":Color("#c79a5b")},
	"Tomato":{"days":6,"season":[1,2],"sell":105,"color":Color("#d95c45")},
	"Pumpkin":{"days":8,"season":[2],"sell":180,"color":Color("#e98a32")}
}
const TOOL_NAMES := ["Hoe", "Watering Can", "Seeds", "Pickaxe"]
const RECIPES := [{"name":"Herb Vegetable Stew","ingredients":{"Turnip":1,"Potato":1,"Herb":1},"energy":45,"description":"A warming garden stew."},{"name":"River Fish Soup","ingredients":{"Fish":1,"Herb":1},"energy":40,"description":"Fresh river fish simmered with herbs."},{"name":"Country Omelet","ingredients":{"Egg":1,"Milk":1},"energy":35,"description":"A fluffy farm-fresh omelet."},{"name":"Roasted Pumpkin","ingredients":{"Pumpkin":1},"energy":30,"description":"Sweet roasted pumpkin."},{"name":"Tomato Turnip Salad","ingredients":{"Tomato":1,"Turnip":1},"energy":25,"description":"A crisp garden salad."}]
const PERSONAL_STORIES := {
	"Mina":"Mina confides that she kept the store open through the valley's hardest winter because she promised her grandmother nobody would go hungry.",
	"Reza":"Reza shows you his first handmade hammer. He hopes one day to teach a young apprentice the craft.",
	"Sara":"Sara reveals she is documenting the valley's forgotten remedies so the village can care for itself.",
	"Omid":"Omid tells you the river was where he learned to forgive his brother, and invites you to fish together someday.",
	"Yasmin":"Yasmin shares her dream of turning the restored school into a place where every village child can learn.",
	"Farhad":"Farhad admits he designed the bridge as a tribute to his father, who once connected the two riverbanks.",
	"Darya":"Darya shares her secret recipe for saffron bread, passed down through three generations.",
	"Kian":"Kian tells you he rescued his first lamb as a child and has cared for animals ever since.",
	"Laleh":"Laleh shows you a pressed flower collection documenting rare plants from every corner of Mehrgan Valley.",
	"Nima":"Nima admits he became a guard after failing to protect a friend, and now vows nobody will face danger alone.",
	"Parisa":"Parisa plays the melody she wrote for the valley, inspired by the kindness of its people.",
	"Arman":"Arman reveals a map of an abandoned mine and asks you to help preserve its history, not strip it bare.",
	"Homa":"Homa shares the final page of your grandfather's journal, describing his hope that the village would reunite.",
	"Saman":"Saman reads a letter from a family who returned to the valley because his deliveries kept their connection alive.",
	"Shirin":"Shirin gives you her community supper recipe and asks you to help make it a village tradition."
}
const NPCS := [
	{"name":"Mina","job":"Shopkeeper","pos":Vector2(510,410),"home":"General Store","line":"The valley is waking up again. Need seeds?","quest":"Bring me 3 fresh turnips and I'll share a rare seed."},
	{"name":"Reza","job":"Blacksmith","pos":Vector2(900,400),"home":"Forge","line":"A good tool is a farmer's best friend.","quest":"The old mine has iron hidden in its lower tunnels."},
	{"name":"Sara","job":"Healer","pos":Vector2(1320,480),"home":"Herbal House","line":"The mountain herbs are strongest after rain.","quest":"Find 2 herbs near the riverbank."},
	{"name":"Omid","job":"Fisher","pos":Vector2(1640,900),"home":"Riverside Hut","line":"The river is full of stories. And fish.","quest":"Bring me a fish from the quiet bend."},
	{"name":"Yasmin","job":"Teacher","pos":Vector2(700,900),"home":"Old School","line":"A village grows when people help each other.","quest":"Help restore the old community garden."},
	{"name":"Farhad","job":"Carpenter","pos":Vector2(1130,1130),"home":"Workshop","line":"Wood, patience, and a little imagination.","quest":"Collect 10 wood to repair the bridge."},
	{"name":"Darya","job":"Baker","pos":Vector2(340,590),"home":"Village Bakery","line":"Fresh bread makes every morning better.","quest":"Bring wheat to the bakery when the fields are ready."},
	{"name":"Kian","job":"Shepherd","pos":Vector2(1320,1000),"home":"Shepherd's Meadow","line":"The animals know when the weather will change.","quest":"Care for your chickens and cow for three mornings."},
	{"name":"Laleh","job":"Botanist","pos":Vector2(1450,300),"home":"Glasshouse","line":"Every flower has a story if you learn to listen.","quest":"Find wild herbs near the river and bring me two."},
	{"name":"Nima","job":"Town Guard","pos":Vector2(1020,560),"home":"Watch Post","line":"The old mountain path is safe again. Mostly.","quest":"Explore the northern trail and report what you find."},
	{"name":"Parisa","job":"Musician","pos":Vector2(820,1040),"home":"Town Square","line":"I am composing a song for the spring festival.","quest":"Bring a flower to the town square."},
	{"name":"Arman","job":"Miner","pos":Vector2(1900,1150),"home":"Mountain Mine","line":"There is more than stone beneath these hills.","quest":"Bring me three stones from the hillside."},
	{"name":"Homa","job":"Village Elder","pos":Vector2(990,930),"home":"Old Library","line":"Your grandfather believed this valley could bloom again.","quest":"Listen to the stories of six villagers."},
	{"name":"Saman","job":"Courier","pos":Vector2(560,1060),"home":"Post Office","line":"Letters connect people, even when roads are rough.","quest":"Deliver a parcel to the riverside hut."},
	{"name":"Shirin","job":"Cook","pos":Vector2(760,380),"home":"Tea House","line":"A good meal brings the whole village together.","quest":"Bring me an egg and a turnip for the community supper."}
]

var player_pos := Vector2(730, 780)
var facing := Vector2.DOWN
var velocity := Vector2.ZERO
var day := 1
var season_index := 0
var hour := 7.0
var gold := 180
var energy := 100.0
var selected_tool := 0
var selected_crop := "Turnip"
var tool_level := 0
var festival_claimed := {"Spring":false,"Summer":false,"Autumn":false,"Winter":false}
var weather := "Sunny"
var inventory := {"Turnip":2,"Potato":0,"Tomato":0,"Pumpkin":0,"Turnip Seeds":8,"Potato Seeds":0,"Tomato Seeds":0,"Pumpkin Seeds":0,"Wood":4,"Stone":2,"Herb":0,"Fish":0,"Milk":0,"Egg":0,"Hay":8,"Wool":0,"Goat Milk":0,"Cheese":0,"Copper Ore":0,"Iron Ore":0,"Coal":0,"Crystal":0,"Copper Bar":0,"Iron Bar":0}
var plots: Dictionary = {}
var animal_states := [{"kind":"Chicken","pos":Vector2(1390,830),"fed":false,"ready":true},{"kind":"Cow","pos":Vector2(1490,850),"fed":false,"ready":true},{"kind":"Chicken","pos":Vector2(1350,900),"fed":false,"ready":true}]
var resource_nodes := [
	{"kind":"Tree","pos":Vector2(260,960),"remaining":3},
	{"kind":"Tree","pos":Vector2(330,1020),"remaining":3},
	{"kind":"Tree","pos":Vector2(420,1040),"remaining":3},
	{"kind":"Stone","pos":Vector2(1900,1150),"remaining":2},
	{"kind":"Stone","pos":Vector2(1980,1210),"remaining":2},
	{"kind":"Herb","pos":Vector2(1590,480),"remaining":2},
	{"kind":"Herb","pos":Vector2(1650,530),"remaining":2}
]
var mine_nodes := [{"ore":"Copper Ore","pos":Vector2(310,330),"remaining":3},{"ore":"Copper Ore","pos":Vector2(850,300),"remaining":3},{"ore":"Coal","pos":Vector2(470,560),"remaining":2},{"ore":"Iron Ore","pos":Vector2(900,600),"remaining":2},{"ore":"Crystal","pos":Vector2(680,700),"remaining":1}]
var farm_buildings := {"coop":false,"barn":false,"greenhouse":false}
var cheese_press_built := false
var friendship := {"Mina":0,"Reza":0,"Sara":0,"Omid":0,"Yasmin":0,"Farhad":0,"Darya":0,"Kian":0,"Laleh":0,"Nima":0,"Parisa":0,"Arman":0,"Homa":0,"Saman":0,"Shirin":0}
var quest_flags := {"turnip_delivery":false,"bridge_wood":false,"garden_restore":false,"river_path_open":false}
var active_panel := ""
var interior_id := ""
var exterior_return_pos := Vector2(730,780)
var hud: CanvasLayer
var message := "Welcome home! Your grandfather's farm is yours now. Press E near things to interact."

func _ready() -> void:
	_make_hud()
	_load_game()
	queue_redraw()

func _make_hud() -> void:
	var script := load("res://scripts/hud.gd")
	hud = CanvasLayer.new()
	hud.set_script(script)
	add_child(hud)
	hud.action_pressed.connect(_on_hud_action)
	hud.tool_selected.connect(_select_tool)
	hud.set_message(message)
	hud.set_tool(selected_tool)

func _process(delta: float) -> void:
	if active_panel != "":
		_update_hud()
		return
	_handle_movement(delta)
	hour += delta * 0.018
	if hour >= 24.0:
		_end_day()
	_update_hud()
	queue_redraw()

func _unhandled_input(event: InputEvent) -> void:
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	match event.keycode:
		KEY_E, KEY_SPACE:
			if active_panel == "":
				_interact()
		KEY_K:
			if active_panel == "":
				_open_calendar()
		KEY_TAB:
			if active_panel == "":
				_open_inventory()
			else:
				_close_panel()
		KEY_ESCAPE:
			if active_panel != "":
				_close_panel()
			else:
				_open_pause()
		KEY_F5:
			_save_game()
			_say("Game saved safely.")
		KEY_B:
			if active_panel.begins_with("Mina") or (interior_id == "store" and active_panel == ""):
				_buy_seeds()
		KEY_U:
			if interior_id == "forge" and (active_panel.begins_with("Reza") or active_panel == ""):
				_upgrade_tools()
		KEY_C:
			if interior_id == "workshop" and (active_panel.begins_with("Farhad") or active_panel == ""):
				_craft_sprinkler()
		KEY_X:
			if interior_id == "workshop" and (active_panel.begins_with("Farhad") or active_panel == ""):
				_craft_cheese_press()
		KEY_Z:
			if interior_id == "workshop" and (active_panel.begins_with("Farhad") or active_panel == ""):
				_make_cheese()
		KEY_S:
			if interior_id == "forge" and (active_panel.begins_with("Reza") or active_panel == ""):
				_smelt_ore()
		KEY_Q:
			if active_panel.begins_with("Mina"):
				_mina_quest()
		KEY_G:
			if active_panel.contains(" • ") and not active_panel.ends_with("Gift received"):
				_give_npc_gift()
		KEY_V:
			if active_panel == "Farmhouse Kitchen":
				_cook_meal()
		KEY_H:
			_open_development()
		KEY_9:
			if active_panel == "Farm Development": _build_farm_structure("coop")
		KEY_0:
			if active_panel == "Farm Development": _build_farm_structure("barn")
		KEY_P:
			if active_panel == "Farm Development": _build_farm_structure("greenhouse")
		KEY_1:
			if active_panel == "Shepherd Market": _buy_farm_animal("Sheep")
		KEY_2:
			if active_panel == "Shepherd Market": _buy_farm_animal("Goat")
		KEY_3:
			if active_panel == "Shepherd Market": _buy_hay()
		KEY_R:
			if active_panel == "Farmhouse":
				_close_panel()
				_end_day()
		KEY_5: _select_crop("Turnip")
		KEY_6: _select_crop("Potato")
		KEY_7: _select_crop("Tomato")
		KEY_8: _select_crop("Pumpkin")

func _handle_movement(delta: float) -> void:
	var input := Vector2.ZERO
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W): input.y -= 1
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S): input.y += 1
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A): input.x -= 1
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D): input.x += 1
	if input.length() > 0:
		input = input.normalized()
		facing = input
		var next := player_pos + input * SPEED * delta
		if _walkable(next):
			player_pos = next
		$Camera2D.position = player_pos
	if Input.is_key_pressed(KEY_1): _select_tool(0)
	if Input.is_key_pressed(KEY_2): _select_tool(1)
	if Input.is_key_pressed(KEY_3): _select_tool(2)
	if Input.is_key_pressed(KEY_4): _select_tool(3)

func _walkable(p: Vector2) -> bool:
	if interior_id != "":
		return p.x >= 105 and p.x <= 1095 and p.y >= 105 and p.y <= 825
	if p.x < 70 or p.y < 70 or p.x > WORLD.x-70 or p.y > WORLD.y-70:
		return false
	if Rect2(1510, 200, 190, 500).has_point(p):
		return false
	if Rect2(100, 1120, 680, 170).has_point(p):
		return false
	if Rect2(1645, 390, 270, 920).has_point(p):
		if not quest_flags.river_path_open or not Rect2(1615, 660, 320, 95).has_point(p):
			return false
	return true

func _select_crop(crop: String) -> void:
	selected_crop = crop
	_say("Selected crop: %s. Use tool 3 on prepared soil." % crop)

func _select_tool(index: int) -> void:
	selected_tool = clampi(index,0,3)
	hud.set_tool(selected_tool)
	message = "Selected: " + TOOL_NAMES[selected_tool]
	hud.set_message(message)

func _on_hud_action(action: String) -> void:
	match action:
		"interact": _interact()
		"gift":
			if active_panel.contains(" • "): _give_npc_gift()
		"close_panel": _close_panel()
		"up": _move_touch(Vector2(0,-36))
		"down": _move_touch(Vector2(0,36))
		"left": _move_touch(Vector2(-36,0))
		"right": _move_touch(Vector2(36,0))

func _move_touch(offset: Vector2) -> void:
	var next := player_pos + offset
	if _walkable(next):
		player_pos = next
		$Camera2D.position = player_pos

func _interact() -> void:
	if interior_id != "":
		_interior_interact()
		return
	var target := player_pos + facing * 58.0
	var doors := [{"id":"farmhouse","pos":Vector2(678,710)},{"id":"store","pos":Vector2(437,410)},{"id":"forge","pos":Vector2(877,410)},{"id":"herbal","pos":Vector2(1302,500)},{"id":"school","pos":Vector2(673,950)},{"id":"workshop","pos":Vector2(1122,1200)},{"id":"hut","pos":Vector2(1635,980)},{"id":"mine","pos":Vector2(1900,260)},{"id":"coop","pos":Vector2(1165,770)},{"id":"barn","pos":Vector2(1380,770)},{"id":"greenhouse","pos":Vector2(1165,1050)}]
	for door in doors:
		if str(door.id) in farm_buildings and not bool(farm_buildings[str(door.id)]):
			continue
		if target.distance_to(door.pos) < 92:
			if str(door.id) == "greenhouse":
				_enter_building("greenhouse",door.pos)
			elif str(door.id) in ["coop","barn"]:
				_open_farm_structure(str(door.id))
			else:
				_enter_building(str(door.id),door.pos)
			return
	var nearest_npc := -1
	var best := 99999.0
	for i in range(NPCS.size()):
		var d: float = target.distance_to(NPCS[i].pos)
		if d < best:
			best = d
			nearest_npc = i
	if best < 105:
		if NPCS[nearest_npc].name == "Mina":
			_open_shop()
		elif NPCS[nearest_npc].name == "Kian":
			_open_animal_market()
		else:
			_talk_to_npc(nearest_npc)
		return
	for animal in animal_states:
		if target.distance_to(animal.pos) < 100:
			_animal_action(animal)
			return
	for i in range(resource_nodes.size()):
		if target.distance_to(resource_nodes[i].pos) < 85:
			_gather_resource(i)
			return
	if target.distance_to(Vector2(820,1040)) < 125 and day == 15:
		_join_festival()
		return
	if target.distance_to(Vector2(1735,700)) < 125:
		inventory["Fish"] = int(inventory.get("Fish",0)) + 1
		energy = maxf(0,energy-4)
		_say("You caught a river fish!")
		return
	if target.distance_to(Vector2(650,690)) < 110:
		_use_bed()
		return
	if target.distance_to(Vector2(480,410)) < 110:
		_open_shop()
		return
	if target.distance_to(Vector2(1030,690)) < 100:
		_open_shipping_bin()
		return
	_use_tool(target)


func _enter_building(id: String, door_pos: Vector2) -> void:
	exterior_return_pos = door_pos + Vector2(0, 62)
	interior_id = id
	player_pos = Vector2(600, 400)
	facing = Vector2.UP
	$Camera2D.position = player_pos
	_say("Entered %s. Explore the room and use the bottom doorway to leave." % id.capitalize())
	queue_redraw()

func _leave_building() -> void:
	interior_id = ""
	player_pos = exterior_return_pos
	facing = Vector2.DOWN
	$Camera2D.position = player_pos
	_say("Back outside in Mehrgan Valley.")
	queue_redraw()

func _interior_interact() -> void:
	if player_pos.y > 785 and absf(player_pos.x-600) < 120:
		_leave_building()
		return
	if interior_id == "farmhouse" and player_pos.distance_to(Vector2(600,665)) < 125:
		_use_bed()
		return
	if interior_id == "mine":
		var target := player_pos + facing * 58.0
		var nearest := -1
		var best := 99999.0
		for i in range(mine_nodes.size()):
			var distance: float = target.distance_to(mine_nodes[i].pos)
			if distance < best:
				best = distance
				nearest = i
		if nearest >= 0 and best < 105:
			_mine_ore(nearest)
			return
		_show_panel("Old Mountain Mine","Veins of copper, iron, coal and a rare crystal are embedded in the walls.\n\nSelect tool 4 (Pickaxe), face a deposit and press E to mine. Deposits recover after sleeping.")
		return
	if player_pos.y < 300:
		match interior_id:
			"store":
				_open_shop()
				return
			"forge":
				_open_forge()
				return
			"workshop":
				_open_workshop()
				return
			"farmhouse":
				_open_kitchen()
				return
	var details := {
		"farmhouse":"A warm fireplace, a family table, and your grandfather's old journal.",
		"store":"Shelves of seeds, jars, and seasonal goods. Mina keeps the valley supplied.",
		"forge":"A glowing furnace and a heavy anvil. Reza can improve tools here.",
		"herbal":"Bundles of dried herbs hang from the beams. Sara studies remedies here.",
		"school":"A quiet classroom with old maps of Mehrgan Valley. Yasmin plans the community garden here.",
		"workshop":"Timber, plans, and half-built furniture fill Farhad's workshop.",
		"hut":"Fishing nets and river maps cover the walls. Omid knows every bend in the water."
	}
	_show_panel("Building interior",str(details.get(interior_id,"A quiet room."))+"\n\nMove to the bottom doorway and press E to leave.")

func _festival_name() -> String:
	return ["Blossom Festival","Sunfire Harvest Fair","Golden Leaf Festival","Snowlight Gathering"][season_index]

func _open_calendar() -> void:
	var next_event := "%s — Day 15" % _festival_name() if day <= 15 else "%s — next season, Day 15" % [ ["Sunfire Harvest Fair","Golden Leaf Festival","Snowlight Gathering","Blossom Festival"][(season_index+1)%4] ]
	var body := "MEHRGAN VALLEY CALENDAR\n\nToday: Day %d • %s\nFestival: %s\n\nSeason length: 28 days\nA new season begins after Day 28.\n\nSeasonal festivals take place in the town square on Day 15. Join the villagers for rewards, friendship and seasonal celebrations.\n\nNext event: %s\n\nFestival prizes can only be collected once each season." % [day,SEASONS[season_index],_festival_name(),next_event]
	_show_panel("Village Calendar",body)

func _join_festival() -> void:
	var season_name: String = SEASONS[season_index]
	if bool(festival_claimed.get(season_name,false)):
		_say("You already celebrated this season. The villagers thank you for joining!")
		return
	festival_claimed[season_name] = true
	gold += 150
	friendship["Parisa"] = int(friendship.get("Parisa",0))+2
	friendship["Mina"] = int(friendship.get("Mina",0))+1
	inventory["Festival Keepsake"] = int(inventory.get("Festival Keepsake",0))+1
	_show_panel(_festival_name(),"The town square is alive with music, food and lanterns.\n\nYou joined the villagers in celebrating %s!\n\nREWARDS\n• 150 gold\n• 1 Festival Keepsake\n• Friendship increased with Parisa and Mina\n\nCome back next season for the next festival." % _festival_name())
	_save_game()

func _open_kitchen() -> void:
	var body := "FARMHOUSE KITCHEN\n\nPrepare a meal from ingredients in your backpack. Cooking restores energy immediately.\n\nAVAILABLE RECIPES\n"
	for recipe in RECIPES:
		var requirements := ""
		var ready := true
		for item in recipe.ingredients:
			if requirements != "": requirements += ", "
			requirements += "%s × %d" % [item,recipe.ingredients[item]]
			if int(inventory.get(item,0)) < int(recipe.ingredients[item]): ready = false
		body += ("[READY] " if ready else "[NEED] ") + recipe.name + " — " + requirements + " — +" + str(recipe.energy) + " energy\n"
	body += "\nPress V to cook the first available recipe.\nThe farmhouse bed is near the lower part of the room; press E there to rest."
	_show_panel("Farmhouse Kitchen",body)

func _cook_meal() -> void:
	for recipe in RECIPES:
		var ready := true
		for item in recipe.ingredients:
			if int(inventory.get(item,0)) < int(recipe.ingredients[item]):
				ready = false
				break
		if ready:
			for item in recipe.ingredients:
				inventory[item] = int(inventory.get(item,0))-int(recipe.ingredients[item])
			energy = minf(100.0,energy+float(recipe.energy))
			inventory[recipe.name] = int(inventory.get(recipe.name,0))+1
			_show_panel("Meal prepared", "You cooked %s!\n\n%s\n\nEnergy restored: +%d\nEnergy: %d / 100\n\nYour meal has been packed in your backpack." % [recipe.name,recipe.description,recipe.energy,int(energy)])
			_save_game()
			return
	_show_panel("Kitchen", "You do not have enough ingredients for any recipe yet. Grow crops, collect animal products, and fish by the river.")
func _open_forge() -> void:
	var next_level := tool_level + 1
	var cost := [0,250,650,1400][next_level]
	var requirement := ["None","2 Copper Bars","3 Iron Bars","5 Iron Bars + 2 Crystals"][next_level]
	var tier_names := ["Worn","Copper","Iron","Masterwork"]
	var status := "Your tools have reached Masterwork quality." if tool_level >= 3 else "%s → %s\nUpgrade: %d gold + %s\nPress U to upgrade." % [tier_names[tool_level],tier_names[next_level],cost,requirement]
	var smelting := "Copper Bar: 3 Copper Ore + 1 Coal\nIron Bar: 3 Iron Ore + 1 Coal\nPress S to smelt the first available bar."
	_show_panel("Reza's Forge","TOOL TIER: %s (%d / 3)\n\nEach tier reduces farming energy costs and improves hoe efficiency.\n%s\n\nSMELTING\n%s\n\nOre: %d copper • %d iron • %d coal • %d crystal\nBars: %d copper • %d iron\n\nGold: %d" % [tier_names[tool_level],tool_level,status,smelting,int(inventory.get("Copper Ore",0)),int(inventory.get("Iron Ore",0)),int(inventory.get("Coal",0)),int(inventory.get("Crystal",0)),int(inventory.get("Copper Bar",0)),int(inventory.get("Iron Bar",0)),gold])

func _smelt_ore() -> void:
	if int(inventory.get("Copper Ore",0)) >= 3 and int(inventory.get("Coal",0)) >= 1:
		inventory["Copper Ore"] = int(inventory["Copper Ore"])-3
		inventory["Coal"] = int(inventory["Coal"])-1
		inventory["Copper Bar"] = int(inventory.get("Copper Bar",0))+1
		_say("Smelted a Copper Bar. Reza nods approvingly.")
	elif int(inventory.get("Iron Ore",0)) >= 3 and int(inventory.get("Coal",0)) >= 1:
		inventory["Iron Ore"] = int(inventory["Iron Ore"])-3
		inventory["Coal"] = int(inventory["Coal"])-1
		inventory["Iron Bar"] = int(inventory.get("Iron Bar",0))+1
		_say("Smelted an Iron Bar. A fine piece of metalwork!")
	else:
		_say("Smelting needs 3 copper or iron ore and 1 coal.")
	_save_game()
	_open_forge()

func _mine_ore(index: int) -> void:
	if selected_tool != 3:
		_say("This deposit is solid rock. Select tool 4 — Pickaxe.")
		return
	var node: Dictionary = mine_nodes[index]
	if int(node.remaining) <= 0:
		_say("This vein is exhausted. It will recover after you sleep.")
		return
	if energy < 5:
		_say("You're too tired to mine. Rest at home to recover energy.")
		return
	node.remaining = int(node.remaining)-1
	mine_nodes[index] = node
	var ore := str(node.ore)
	inventory[ore] = int(inventory.get(ore,0))+1
	energy -= 5
	_say("Mined 1 %s. Backpack: %d. Energy: %d." % [ore,int(inventory[ore]),int(energy)])
	_save_game()
	queue_redraw()

func _upgrade_tools() -> void:
	if tool_level >= 3:
		_say("Your tools are already at Masterwork quality.")
		_open_forge()
		return
	var next_level := tool_level + 1
	var costs := [0,250,650,1400]
	var copper_needed := 2 if next_level == 1 else 0
	var iron_needed := 3 if next_level == 2 else (5 if next_level == 3 else 0)
	var crystal_needed := 2 if next_level == 3 else 0
	var cost: int = costs[next_level]
	var missing: Array[String] = []
	if gold < cost: missing.append("%d more gold" % (cost-gold))
	if int(inventory.get("Copper Bar",0)) < copper_needed: missing.append("%d Copper Bars" % (copper_needed-int(inventory.get("Copper Bar",0))))
	if int(inventory.get("Iron Bar",0)) < iron_needed: missing.append("%d Iron Bars" % (iron_needed-int(inventory.get("Iron Bar",0))))
	if int(inventory.get("Crystal",0)) < crystal_needed: missing.append("%d Crystals" % (crystal_needed-int(inventory.get("Crystal",0))))
	if not missing.is_empty():
		var missing_text := ""
		for item in missing:
			if missing_text != "":
				missing_text += ", "
			missing_text += item
		_say("Upgrade materials missing: " + missing_text + ".")
		_open_forge()
		return
	gold -= cost
	if copper_needed > 0: inventory["Copper Bar"] = int(inventory.get("Copper Bar",0))-copper_needed
	if iron_needed > 0: inventory["Iron Bar"] = int(inventory.get("Iron Bar",0))-iron_needed
	if crystal_needed > 0: inventory["Crystal"] = int(inventory.get("Crystal",0))-crystal_needed
	tool_level = next_level
	var tier_names := ["Worn","Copper","Iron","Masterwork"]
	_say("Reza finishes your %s tool set! Hoe work and watering now use less energy." % tier_names[tool_level])
	_save_game()
	_open_forge()

func _open_workshop() -> void:
	var has_materials := int(inventory.get("Wood",0)) >= 5 and int(inventory.get("Stone",0)) >= 3
	var press_materials := int(inventory.get("Wood",0)) >= 8 and int(inventory.get("Stone",0)) >= 5 and int(inventory.get("Copper Bar",0)) >= 2
	var body := "CRAFTING BENCH\n\nGarden Sprinkler — 5 wood + 3 stone\nAutomatically waters planted crops each morning. Press C.\n\nCHEESE PRESS — 8 wood + 5 stone + 2 Copper Bars\nBuild once, then use Z to turn Milk or Goat Milk into Cheese.\nStatus: %s\nMaterials: %d wood, %d stone, %d Copper Bars\n%s" % ["BUILT" if cheese_press_built else "Not built",int(inventory.get("Wood",0)),int(inventory.get("Stone",0)),int(inventory.get("Copper Bar",0)),"Ready to craft. Press X." if press_materials and not cheese_press_built else ("Already built." if cheese_press_built else "Gather more materials.")]
	_show_panel("Farhad's Workshop",body)

func _open_development() -> void:
	var body := "FARM EXPANSION\n\nBuild structures on your farm. Each structure unlocks a permanent feature.\n\n[9] Chicken Coop — 650 gold, 15 wood, 10 stone\nAdds a second chicken and daily egg production.\n\n[0] Barn — 900 gold, 20 wood, 15 stone\nAdds a second cow and daily milk production.\n\n[P] Greenhouse — 1200 gold, 15 wood, 20 stone, 3 Copper Bars\nCrops inside the greenhouse can grow in any season.\n\nBuilt: Coop %s • Barn %s • Greenhouse %s\n\nPress 9, 0 or P to build." % ["YES" if farm_buildings.coop else "NO","YES" if farm_buildings.barn else "NO","YES" if farm_buildings.greenhouse else "NO"]
	_show_panel("Farm Development",body)

func _build_farm_structure(kind: String) -> void:
	if bool(farm_buildings.get(kind,false)):
		_say("That farm building is already built.")
		return
	var costs := {"coop":{"gold":650,"wood":15,"stone":10,"bars":0},"barn":{"gold":900,"wood":20,"stone":15,"bars":0},"greenhouse":{"gold":1200,"wood":15,"stone":20,"bars":3}}
	var cost: Dictionary = costs[kind]
	if gold < int(cost.gold) or int(inventory.get("Wood",0)) < int(cost.wood) or int(inventory.get("Stone",0)) < int(cost.stone) or int(inventory.get("Copper Bar",0)) < int(cost.bars):
		_show_panel("Farm Development","Not enough materials for the %s.\n\nRequired: %d gold, %d wood, %d stone, %d Copper Bars.\n\nCurrent: %d gold, %d wood, %d stone, %d Copper Bars." % [kind.capitalize(),int(cost.gold),int(cost.wood),int(cost.stone),int(cost.bars),gold,int(inventory.get("Wood",0)),int(inventory.get("Stone",0)),int(inventory.get("Copper Bar",0))])
		return
	gold -= int(cost.gold)
	inventory["Wood"] = int(inventory.get("Wood",0))-int(cost.wood)
	inventory["Stone"] = int(inventory.get("Stone",0))-int(cost.stone)
	inventory["Copper Bar"] = int(inventory.get("Copper Bar",0))-int(cost.bars)
	farm_buildings[kind] = true
	if kind == "coop":
		animal_states.append({"kind":"Chicken","pos":Vector2(1190,835),"fed":false,"ready":true,"building_tag":"coop"})
	elif kind == "barn":
		animal_states.append({"kind":"Cow","pos":Vector2(1400,850),"fed":false,"ready":true,"building_tag":"barn"})
	_say("%s completed! Your farm has expanded." % kind.capitalize())
	_save_game()
	queue_redraw()
	_open_development()

func _open_animal_market() -> void:
	var sheep_count := 0
	var goat_count := 0
	for animal in animal_states:
		if animal.kind == "Sheep": sheep_count += 1
		elif animal.kind == "Goat": goat_count += 1
	var body := "KIAN'S LIVESTOCK MARKET\n\n[1] Sheep — 750 gold\nProduces wool after feeding. Owned: %d\n\n[2] Goat — 900 gold\nProduces goat milk after feeding. Owned: %d\n\n[3] Buy 5 Hay — 40 gold\nHay in backpack: %d\n\nRequires a built barn. Maximum livestock: 6.\nFeed animals with E. Their affection improves product quality." % [sheep_count,goat_count,int(inventory.get("Hay",0))]
	_show_panel("Shepherd Market",body)

func _buy_farm_animal(kind: String) -> void:
	if not bool(farm_buildings.barn):
		_show_panel("Shepherd Market","Build the barn first. Kian needs a safe place for livestock.")
		return
	if animal_states.size() >= 6:
		_show_panel("Shepherd Market","Your farm has reached its livestock limit of six animals.")
		return
	var cost := 750 if kind == "Sheep" else 900
	if gold < cost:
		_show_panel("Shepherd Market","A %s costs %d gold. You have %d." % [kind,cost,gold])
		return
	gold -= cost
	var slot := animal_states.size()
	var animal_pos := Vector2(1330+(slot%3)*62,880+(slot/3)*58)
	animal_states.append({"kind":kind,"pos":animal_pos,"fed":false,"ready":true,"building_tag":"barn","affection":0})
	_save_game()
	queue_redraw()
	_show_panel("Livestock purchased","Kian helps you bring home a %s.\n\nFeed it with Hay each day and return when its product is ready.\n\nRemaining gold: %d" % [kind,gold])

func _buy_hay() -> void:
	if gold < 40:
		_say("Five hay costs 40 gold. You do not have enough.")
		return
	gold -= 40
	inventory["Hay"] = int(inventory.get("Hay",0))+5
	_save_game()
	_open_animal_market()

func _open_farm_structure(kind: String) -> void:
	var title := {"coop":"Chicken Coop","barn":"Dairy Barn","greenhouse":"Greenhouse"}[kind]
	var body := ""
	if kind == "coop":
		body = "Your chickens live here. Feed each chicken by interacting with it, then collect eggs when they are ready.\n\nActive coop capacity: 2 chickens."
	elif kind == "barn":
		body = "Your cows live here. Feed each cow and collect fresh milk when it is ready.\n\nActive barn capacity: 2 cows."
	else:
		body = "A warm, protected growing space. Crops planted in the greenhouse remain safe through seasonal changes."
	_show_panel(title,body)

func _craft_cheese_press() -> void:
	if cheese_press_built:
		_say("Your cheese press is already installed.")
		return
	if int(inventory.get("Wood",0)) < 8 or int(inventory.get("Stone",0)) < 5 or int(inventory.get("Copper Bar",0)) < 2:
		_say("A cheese press needs 8 wood, 5 stone and 2 Copper Bars.")
		return
	inventory["Wood"] = int(inventory.get("Wood",0))-8
	inventory["Stone"] = int(inventory.get("Stone",0))-5
	inventory["Copper Bar"] = int(inventory.get("Copper Bar",0))-2
	cheese_press_built = true
	_save_game()
	_show_panel("Cheese Press Built","Farhad installs a sturdy cheese press in your workshop.\n\nPress Z here to process one Milk or Goat Milk into Cheese.")

func _make_cheese() -> void:
	if not cheese_press_built:
		_say("Build the Cheese Press first. Press X at Farhad's workbench.")
		return
	var source := ""
	var fine := false
	for candidate in ["Fine Milk","Fine Goat Milk","Milk","Goat Milk"]:
		if int(inventory.get(candidate,0)) > 0:
			source = candidate
			fine = candidate.begins_with("Fine ")
			break
	if source == "":
		_say("You need Milk or Goat Milk to make cheese.")
		return
	inventory[source] = int(inventory.get(source,0))-1
	var output := "Fine Cheese" if fine else "Cheese"
	inventory[output] = int(inventory.get(output,0))+1
	_save_game()
	_show_panel("Fresh Cheese","You turned one %s into %s.\n\nCheese can be sold at the shipping crate." % [source,output])

func _craft_sprinkler() -> void:
	if int(inventory.get("Wood",0)) < 5 or int(inventory.get("Stone",0)) < 3:
		_say("A sprinkler needs 5 wood and 3 stone.")
		return
	inventory["Wood"] = int(inventory.get("Wood",0))-5
	inventory["Stone"] = int(inventory.get("Stone",0))-3
	inventory["Garden Sprinkler"] = int(inventory.get("Garden Sprinkler",0))+1
	_say("Garden Sprinkler crafted! It will water your crops every morning.")
	_save_game()

func _draw_interior() -> void:
	var wall := Color("#725344")
	var floor := Color("#b58a61")
	match interior_id:
		"store": wall=Color("#76513c"); floor=Color("#c7a779")
		"forge": wall=Color("#3d4549"); floor=Color("#77756b")
		"herbal": wall=Color("#69764f"); floor=Color("#c9b88a")
		"school": wall=Color("#76553e"); floor=Color("#c2a17a")
		"workshop": wall=Color("#684a38"); floor=Color("#aa805b")
		"hut": wall=Color("#5d6658"); floor=Color("#b49a70")
		"mine": wall=Color("#252a30"); floor=Color("#55514b")
		"greenhouse": wall=Color("#789c85"); floor=Color("#b7d5b1")
	# Room shell, beams and richly patterned floor.
	draw_rect(Rect2(0,0,1200,900),Color("#242b27"))
	draw_rect(Rect2(28,28,1144,844),wall)
	draw_rect(Rect2(55,55,1090,790),floor)
	for x in range(67,1130,64):
		for y in range(67,835,64):
			var tile_color := floor.lightened(0.055) if ((x/64+y/64)%2)==0 else floor.darkened(0.035)
			draw_rect(Rect2(x,y,62,62),tile_color)
			draw_line(Vector2(x+5,y+5),Vector2(x+58,y+5),Color(1,1,1,0.08),1)
			draw_line(Vector2(x+5,y+5),Vector2(x+5,y+58),Color(1,1,1,0.06),1)
	# Heavy timber framing, skirting and window light.
	for x in [55,300,600,900,1119]:
		draw_rect(Rect2(x,55,12,790),wall.darkened(0.28))
	for y in [55,130,819]:
		draw_rect(Rect2(55,y,1090,13),wall.darkened(0.25))
	for wx in [145,905]:
		draw_rect(Rect2(wx-5,67,160,91),Color("#4d4036"))
		draw_rect(Rect2(wx,72,150,78),Color("#9bc8c5"))
		draw_rect(Rect2(wx+7,79,136,64),Color("#d7e8ce",0.42))
		draw_line(Vector2(wx+75,72),Vector2(wx+75,150),Color("#f3dfb7"),5)
		draw_line(Vector2(wx,111),Vector2(wx+150,111),Color("#f3dfb7"),5)
	# Room-specific furniture and props.
	match interior_id:
		"farmhouse":
			draw_rect(Rect2(420,118,360,104),Color("#573c2d"))
			draw_rect(Rect2(432,128,336,82),Color("#b47b4d"))
			draw_rect(Rect2(480,600,240,125),Color("#60432f"))
			draw_rect(Rect2(492,610,216,90),Color("#c19a69"))
			draw_rect(Rect2(500,620,200,12),Color("#e2c18a"))
			draw_rect(Rect2(540,310,120,75),Color("#704a34"))
			draw_rect(Rect2(525,295,150,18),Color("#d2b07c"))
			draw_rect(Rect2(180,420,120,90),Color("#76513b"))
			draw_circle(Vector2(240,450),24,Color("#d38c55"))
		"store":
			for x in [145,390,635,880]:
				draw_rect(Rect2(x,300,48,300),Color("#543a2b"))
				draw_rect(Rect2(x-8,294,64,14),Color("#d2aa70"))
				for y in [340,410,480,550]:
					draw_rect(Rect2(x+5,y,38,10),Color("#d8b66f"))
					for j in range(3):
						draw_circle(Vector2(x+12+j*12,y-8),6,[Color("#d66d4e"),Color("#7c9c65"),Color("#d7b56e")][j])
			draw_rect(Rect2(440,650,320,58),Color("#76513b"))
			draw_rect(Rect2(452,642,296,15),Color("#d1a66e"))
		"forge":
			draw_rect(Rect2(405,120,390,165),Color("#30373a"))
			draw_rect(Rect2(430,145,340,120),Color("#494b49"))
			draw_circle(Vector2(600,205),67,Color("#a94e2c"))
			draw_circle(Vector2(600,205),48,Color("#e68a3d"))
			draw_circle(Vector2(600,205),27,Color("#ffd477"))
			draw_rect(Rect2(385,620,430,75),Color("#494b49"))
			draw_rect(Rect2(450,590,300,40),Color("#73716b"))
			draw_rect(Rect2(500,570,200,24),Color("#a6a39a"))
		"herbal":
			for i in range(8):
				var x := 160+i*125
				draw_line(Vector2(x,330),Vector2(x+8,430),Color("#527c4a"),5)
				draw_circle(Vector2(x,325),15,Color("#d8a6bd"))
				draw_circle(Vector2(x+12,345),8,Color("#e5c27d"))
			draw_rect(Rect2(320,600,560,60),Color("#76513b"))
			for i in range(7):
				draw_rect(Rect2(350+i*72,575,30,25),Color("#c18c54"))
		"school":
			draw_rect(Rect2(350,140,500,130),Color("#31513e"))
			draw_rect(Rect2(365,155,470,100),Color("#4e7656"))
			for i in range(4):
				draw_rect(Rect2(155+i*230,580,150,68),Color("#805638"))
				draw_rect(Rect2(165+i*230,570,130,14),Color("#c18c54"))
			draw_rect(Rect2(470,330,260,90),Color("#76513b"))
			draw_rect(Rect2(490,345,220,60),Color("#e0c28d"))
		"workshop":
			for i in range(5):
				draw_rect(Rect2(125+i*195,620,140,85),Color("#76513b"))
				draw_rect(Rect2(135+i*195,610,120,14),Color("#c18c54"))
			draw_rect(Rect2(340,150,520,115),Color("#543b2e"))
			for i in range(6):
				draw_line(Vector2(370+i*82,165),Vector2(370+i*82,250),Color("#b68a58"),5)
		"hut":
			draw_rect(Rect2(410,600,380,90),Color("#624b38"))
			for i in range(6):
				draw_line(Vector2(440+i*60,610),Vector2(440+i*60,680),Color("#b28c5e"),3)
			draw_circle(Vector2(600,410),72,Color("#446c76"))
			draw_circle(Vector2(600,410),54,Color("#83b7b2"))
		"greenhouse":
			for x in range(220,980,110):
				draw_line(Vector2(x,190),Vector2(x,750),Color("#608c72"),6)
			for y in [220,430,640]:
				draw_line(Vector2(130,y),Vector2(1070,y),Color("#608c72"),5)
		"mine":
			for i in range(8):
				var px := 140+i*130
				draw_line(Vector2(px,180),Vector2(px+35,780),Color("#3a3b3d"),7)
				draw_circle(Vector2(px+35,260+(i%3)*130),18,Color("#74716a"))
	var labels := {"mine":"OLD MOUNTAIN MINE","farmhouse":"HOME • GRANDFATHER'S FARM","store":"MINA'S GENERAL STORE","forge":"REZA'S FORGE","herbal":"SARA'S HERBAL HOUSE","school":"OLD SCHOOL","workshop":"FARHAD'S WORKSHOP","hut":"OMID'S RIVERSIDE HUT","greenhouse":"MEHRGAN GREENHOUSE"}
	draw_rect(Rect2(370,88,460,34),Color("#382c26",0.82))
	draw_string(ThemeDB.fallback_font,Vector2(390,112),str(labels.get(interior_id,"MEHRGAN VALLEY")),HORIZONTAL_ALIGNMENT_CENTER,420,18,Color("#fff0cf"))
	if interior_id == "mine":
		for node in mine_nodes:
			_draw_ore_node(node)
	if interior_id == "greenhouse":
		for x in range(320,900,64):
			for y in range(250,650,64):
				var bed_key := str(roundi(x/64.0))+","+str(roundi(y/64.0))
				var bed: Dictionary = plots.get(bed_key,{})
				var bed_center := Vector2(roundi(x/64.0)*64,roundi(y/64.0)*64)
				draw_rect(Rect2(bed_center.x-26,bed_center.y-25,52,52),Color("#553b2e"))
				draw_rect(Rect2(bed_center.x-22,bed_center.y-21,44,44),Color("#8c6042") if not bed.is_empty() else Color("#bd9063"))
				if not bed.is_empty():
					if bed.state == "tilled":
						draw_line(bed_center+Vector2(-14,-7),bed_center+Vector2(14,-7),Color("#553b2e"),3)
					else:
						_draw_crop(bed_center,bed)
	# Exit mat, doorway and welcome lamp.
	draw_rect(Rect2(520,798,160,48),Color("#4c382b"))
	draw_rect(Rect2(532,804,136,34),Color("#b98b5b"))
	draw_rect(Rect2(535,805,130,5),Color("#e2c18a"))
	draw_string(ThemeDB.fallback_font,Vector2(570,828),"EXIT",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#fff0cf"))

func _use_tool(target: Vector2) -> void:
	var cell := Vector2i(roundi(target.x/64.0), roundi(target.y/64.0))
	var key := str(cell.x)+","+str(cell.y)
	var plot: Dictionary = plots.get(key,{})
	if selected_tool == 0:
		var hoe_cost := maxi(2,5-tool_level)
		if energy < hoe_cost: _say("You're exhausted. Sleep to restore your energy."); return
		energy -= hoe_cost
		if plot.is_empty():
			plots[key] = {"state":"tilled","crop":"","growth":0,"watered":false,"day_planted":day,"location":"greenhouse" if interior_id == "greenhouse" else "farm"}
			_say("Soil prepared. Select Seeds to plant something.")
		elif plot.state == "harvest":
			var crop: String = plot.crop
			inventory[crop] = int(inventory.get(crop,0))+1
			plots.erase(key)
			_say("Harvested %s! A fresh crop for the market." % crop)
		elif plot.state == "withered":
			plots.erase(key)
			_say("The withered crop was cleared. Prepare the soil again.")
		else:
			_say("This soil is already prepared.")
	elif selected_tool == 1:
		if plot.is_empty() or plot.state != "growing":
			_say("Water a planted crop, not bare ground.")
		else:
			plot.watered = true
			plots[key] = plot
			energy = maxf(0,energy-maxi(1,2-tool_level))
			_say("Crop watered. Keep it healthy!")
	elif selected_tool == 2:
		if plot.is_empty() or plot.state != "tilled":
			_say("Prepare a soil tile with the Hoe first.")
		elif int(inventory.get(selected_crop + " Seeds",0)) <= 0:
			_say("No %s seeds. Visit Mina's shop and press B." % selected_crop)
		elif not CROP_DATA[selected_crop].season.has(season_index) and str(plot.get("location","farm")) != "greenhouse":
			_say("%s cannot grow in %s outside the greenhouse. Choose a seasonal crop." % [selected_crop,SEASONS[season_index]])
		else:
			inventory[selected_crop + " Seeds"] -= 1
			plots[key] = {"state":"growing","crop":selected_crop,"growth":0,"watered":weather=="Rainy","day_planted":day,"location":str(plot.get("location","farm"))}
			_say("%s planted. Water it each day to help it grow." % selected_crop)
	else:
		_say("Nothing to collect here. Try the animals, villagers, or shipping bin.")

func _talk_to_npc(index: int) -> void:
	if index < 0: return
	var n: Dictionary = NPCS[index]
	var name: String = n.name
	friendship[name] = int(friendship.get(name,0))+1
	var hearts := int(friendship[name])
	var extra := ""
	if name == "Mina" and not quest_flags.turnip_delivery:
		extra = "\n\n[Quest] " + n.quest + "\nProgress: %d / 3 turnips" % int(inventory.get("Turnip",0))
		if int(inventory.get("Turnip",0)) >= 3:
			inventory["Turnip"] -= 3
			inventory["Turnip Seeds"] = int(inventory.get("Turnip Seeds",0)) + 12
			quest_flags.turnip_delivery = true
			gold += 100
			extra += "\n\n[Completed] Mina gave you 12 seeds and 100 gold!"
	elif name == "Farhad" and not quest_flags.bridge_wood:
		extra = "\n\n[Quest] " + n.quest + "\nProgress: %d / 10 wood" % int(inventory.get("Wood",0))
		if int(inventory.get("Wood",0)) >= 10:
			inventory["Wood"] -= 10
			quest_flags.bridge_wood = true
			quest_flags.river_path_open = true
			gold += 250
			extra += "\n\n[Completed] The bridge is repaired! The eastern riverbank is now accessible. Reward: 250 gold."
	elif name == "Yasmin" and not quest_flags.garden_restore:
		var harvest_total := int(inventory.get("Turnip",0)) + int(inventory.get("Potato",0)) + int(inventory.get("Tomato",0)) + int(inventory.get("Pumpkin",0))
		extra = "\n\n[Main Story] " + n.quest + "\nGarden supplies: %d / 5 crops, %d / 5 wood" % [harvest_total,int(inventory.get("Wood",0))]
		if harvest_total >= 5 and int(inventory.get("Wood",0)) >= 5:
			var needed := 5
			for crop in ["Turnip","Potato","Tomato","Pumpkin"]:
				var take := mini(needed,int(inventory.get(crop,0)))
				inventory[crop] = int(inventory.get(crop,0))-take
				needed -= take
			inventory["Wood"] = int(inventory.get("Wood",0))-5
			quest_flags.garden_restore = true
			gold += 200
			inventory["Turnip Seeds"] = int(inventory.get("Turnip Seeds",0))+4
			extra += "\n\n[Chapter complete] The community garden is restored! Reward: 200 gold and 4 turnip seeds."
	else:
		extra = "\n\n[Village request] " + str(n.quest)
	if hearts >= 10:
		extra += "\n\n[Personal story unlocked]\n" + str(PERSONAL_STORIES.get(name,"This villager considers you family."))
	elif hearts >= 5:
		extra += "\n\n[Friend] %s is beginning to consider you a true friend." % name
	extra += "\n\nFriendship: %d / 10 hearts" % mini(10,hearts)
	extra += "\nGift: press G while this conversation is open."
	_show_panel(name+" • "+n.job, n.line+extra+"\n\nThe villagers remember kindness. Press Esc to close.")
	_save_game()

func _give_npc_gift() -> void:
	var npc_name := active_panel.split(" • ")[0]
	var gift := ""
	var gift_value := 0
	var gift_choices := ["Pumpkin","Tomato","Potato","Turnip","Egg","Milk","Fish","Herb","Festival Keepsake"]
	for item in gift_choices:
		if int(inventory.get(item,0)) > 0:
			gift = item
			break
	if gift == "":
		_say("You don't have anything suitable to give. Harvest crops or collect farm goods first.")
		return
	inventory[gift] = int(inventory[gift])-1
	gift_value = 2 if gift in ["Turnip","Potato"] else (3 if gift in ["Tomato","Egg","Fish","Herb"] else 4)
	if gift == "Festival Keepsake":
		gift_value = 5
	var birthday_days := {"Mina":4,"Reza":8,"Sara":11,"Omid":17,"Yasmin":21,"Farhad":25,"Darya":6,"Kian":13,"Laleh":19,"Nima":23,"Parisa":15,"Arman":27,"Homa":10,"Saman":3,"Shirin":24}
	var birthday_today := ((day-1)%28)+1 == int(birthday_days.get(npc_name,0))
	if birthday_today:
		gift_value *= 2
	friendship[npc_name] = mini(10,int(friendship.get(npc_name,0))+gift_value)
	var response := "%s happily accepts your %s. Friendship +%d." % [npc_name,gift,gift_value]
	if birthday_today:
		response += "\nIt's their birthday! Your gift means twice as much."
	if int(friendship[npc_name]) >= 10:
		response += "\nYou've reached the highest friendship level. Their story: " + str(PERSONAL_STORIES.get(npc_name,"You have become close friends."))
	_show_panel(npc_name+" • Gift received",response+"\n\nYour bond: %d / 10 hearts." % int(friendship[npc_name]))
	_save_game()

func _gather_resource(index: int) -> void:
	var node: Dictionary = resource_nodes[index]
	if int(node.remaining) <= 0:
		_say("This resource will return after a few days.")
		return
	node.remaining = int(node.remaining)-1
	resource_nodes[index] = node
	var item := "Wood" if node.kind == "Tree" else ("Stone" if node.kind == "Stone" else "Herb")
	inventory[item] = int(inventory.get(item,0))+1
	energy = maxf(0,energy-3)
	_say("Collected 1 %s. Total: %d" % [item,int(inventory[item])])

func _animal_action(animal: Dictionary) -> void:
	if not animal.fed:
		if int(inventory.get("Hay",0)) <= 0:
			_say("You need Hay to feed livestock. Visit Kian to buy five bales for 40 gold.")
			return
		inventory["Hay"] = int(inventory.get("Hay",0))-1
		animal.fed = true
		animal.affection = mini(10,int(animal.get("affection",0))+1)
		_say("%s fed with fresh hay. Affection: %d / 10." % [animal.kind,int(animal.affection)])
	elif animal.ready:
		var product := "Egg" if animal.kind == "Chicken" else ("Milk" if animal.kind == "Cow" else ("Wool" if animal.kind == "Sheep" else "Goat Milk"))
		if int(animal.get("affection",0)) >= 5:
			product = "Fine " + product
		inventory[product] = int(inventory.get(product,0))+1
		animal.ready = false
		_say("Collected %s from your %s!" % [product,animal.kind])
	else:
		_say("This animal is content. Come back tomorrow for another product.")
	_save_game()
	queue_redraw()

func _open_shop() -> void:
	var crop_info: Dictionary = CROP_DATA[selected_crop]
	var cost := int(crop_info.sell * 1.15)
	_show_panel("Mina's General Store","[b]SEEDS & SUPPLIES[/b]\nSelected: %s\nBundle of 5 seeds — %dg\nGrowing time: %d watered days\nSeason: %s\n\nPress [b]B[/b] to buy. Change crop with keys 5–8.\nBalance: %d gold" % [selected_crop,cost,int(crop_info.days),str(crop_info.season.map(func(s): return SEASONS[s])),gold])

func _buy_seeds() -> void:
	var cost := int(CROP_DATA[selected_crop].sell * 1.15)
	if gold < cost:
		_say("You need %d gold for %s seeds." % [cost,selected_crop])
		return
	gold -= cost
	var seed_key := selected_crop + " Seeds"
	inventory[seed_key] = int(inventory.get(seed_key,0)) + 5
	_show_panel("Purchase complete","Bought 5 %s seeds for %d gold.\nSeed stock: %d\nGold remaining: %d" % [selected_crop,cost,inventory[seed_key],gold])

func _mina_quest() -> void:
	if quest_flags.turnip_delivery:
		_show_panel("Mina's Request","Thank you again for helping the shop. The valley needs more people like you.")
	elif int(inventory.get("Turnip",0)) >= 3:
		inventory["Turnip"] -= 3
		inventory["Turnip Seeds"] = int(inventory.get("Turnip Seeds",0)) + 12
		gold += 100
		quest_flags.turnip_delivery = true
		_show_panel("Request completed","Mina smiles. You delivered 3 turnips and received 12 seeds plus 100 gold.")
	else:
		_show_panel("Mina's Request","Bring Mina 3 turnips.\nProgress: %d / 3\nReward: 12 seeds + 100 gold." % int(inventory.get("Turnip",0)))

func _open_shipping_bin() -> void:
	var total := 0
	for crop in CROP_DATA:
		var amount := int(inventory.get(crop,0))
		total += amount * int(CROP_DATA[crop].sell)
		inventory[crop] = 0
	total += int(inventory.get("Egg",0))*35 + int(inventory.get("Milk",0))*80 + int(inventory.get("Fish",0))*55
	total += int(inventory.get("Wool",0))*95 + int(inventory.get("Goat Milk",0))*105 + int(inventory.get("Cheese",0))*180
	total += int(inventory.get("Fine Egg",0))*60 + int(inventory.get("Fine Milk",0))*125 + int(inventory.get("Fine Wool",0))*150 + int(inventory.get("Fine Goat Milk",0))*145 + int(inventory.get("Fine Cheese",0))*260
	for product in ["Egg","Milk","Fish","Wool","Goat Milk","Cheese","Fine Egg","Fine Milk","Fine Wool","Fine Goat Milk","Fine Cheese"]:
		inventory[product] = 0
	gold += total
	_show_panel("Shipping Crate","Sold your farm goods for [color=gold]%d gold[/color].\n\nYour new balance: %d gold.\nThe market pays more for seasonal produce." % [total,gold])

func _use_bed() -> void:
	_show_panel("Farmhouse","The old wooden house is quiet and warm.\n\n[b]Rest until morning?[/b]\nPress [b]R[/b] to sleep, restore energy, and grow your crops.")

func _end_day() -> void:
	day += 1
	hour = 6.0
	energy = 100.0
	weather = WEATHER[randi_range(0,2)]
	if day % 29 == 0:
		season_index = (season_index+1)%4
	for key in plots:
		var p: Dictionary = plots[key]
		if p.state == "growing":
			if int(inventory.get("Garden Sprinkler",0)) > 0:
				p.watered = true
			var is_greenhouse_crop := bool(farm_buildings.greenhouse) and str(p.get("location","farm")) == "greenhouse"
			if not is_greenhouse_crop and not CROP_DATA[p.crop].season.has(season_index):
				p.state = "withered"
			elif p.watered or weather == "Rainy":
				p.growth = int(p.growth)+1
				if p.growth >= int(CROP_DATA[p.crop].days):
					p.state = "harvest"
			p.watered = false
		plots[key] = p
	for a in animal_states:
		a.fed = false
		a.ready = true
	for node in resource_nodes:
		node.remaining = 3 if node.kind == "Tree" else 2
	for node in mine_nodes:
		node.remaining = 3 if node.ore == "Copper Ore" else (2 if node.ore in ["Iron Ore","Coal"] else 1)
	_save_game()
	_say("A new day begins. The valley is full of possibility.")

func _show_panel(title: String, body: String) -> void:
	active_panel = title
	hud.show_panel(title,body)

func _close_panel() -> void:
	active_panel = ""
	hud.hide_panel()

func _open_inventory() -> void:
	var body := "[b]BACKPACK[/b]\nSelected crop: %s (keys 5–8)\n" % selected_crop
	for item in inventory:
		body += "%s  ×  %d\n" % [item, int(inventory[item])]
	body += "\n[b]STORY JOURNAL[/b]\n• Mina: Deliver 3 turnips — %s\n• Yasmin: Restore garden (5 crops + 5 wood) — %s\n• Farhad: Repair bridge (10 wood) — %s\n• Eastern riverbank — %s" % ["Complete" if quest_flags.turnip_delivery else "In progress","Complete" if quest_flags.garden_restore else "In progress","Complete" if quest_flags.bridge_wood else "In progress","Unlocked" if quest_flags.river_path_open else "Blocked"]
	_show_panel("Backpack & Journal",body)

func _open_pause() -> void:
	_show_panel("Paused","[b]HARVEST ZANJAN[/b]\nA valley rebuilt one season at a time.\n\nWASD / arrows — Move\nE / Space — Interact / use tool\n1–4 — Select tool\n5–8 — Select crop\nTab — Backpack & journal\nEsc — Close\n\nF5 — Save game")

func _say(value: String) -> void:
	message = value
	hud.set_message(message)

func _update_hud() -> void:
	var h := int(floor(hour)) % 24
	var m := int((hour-floor(hour))*60)
	var clock := "%02d:%02d" % [h,m]
	hud.update_status(day,SEASONS[season_index],clock,gold,energy,weather)

func _draw() -> void:
	_draw_world()
	_draw_player()
	_draw_foreground_details()

func _draw_world() -> void:
	if interior_id != "":
		_draw_interior()
		return
	# Kenney CC0 pixel-art grass tiles replace the flat placeholder meadow.
	var grass_cells := [Vector2i(9,28),Vector2i(10,28),Vector2i(9,29),Vector2i(10,29)]
	for x in range(0,int(WORLD.x),64):
		for y in range(0,int(WORLD.y),64):
			var variant := abs(hash(Vector2i(x / 64,y / 64))) % grass_cells.size()
			_draw_atlas_tile(Rect2(x,y,64,64),grass_cells[variant])
	# paths
	draw_rect(Rect2(0,690,WORLD.x,112),Color("#c6a879"))
	draw_rect(Rect2(430,0,100,1200),Color("#c6a879"))
	draw_rect(Rect2(430,730,1050,32),Color("#d8bd91"))
	# farm plots and farmhouse
	_draw_building(Rect2(570,530,250,180),"HOME",Color("#b96f48"))
	_draw_building(Rect2(360,270,180,140),"GENERAL STORE",Color("#b7794d"))
	_draw_building(Rect2(800,270,180,140),"FORGE",Color("#666b70"))
	_draw_building(Rect2(1220,350,190,150),"HERBAL HOUSE",Color("#d1b27b"))
	_draw_building(Rect2(600,820,170,130),"OLD SCHOOL",Color("#bd8958"))
	_draw_building(Rect2(1040,1050,190,150),"WORKSHOP",Color("#8b6650"))
	_draw_building(Rect2(1550,850,170,130),"FISHER HUT",Color("#9b7650"))
	if farm_buildings.coop:
		_draw_building(Rect2(1080,620,170,140),"CHICKEN COOP",Color("#bd8958"))
	if farm_buildings.barn:
		_draw_building(Rect2(1300,620,190,150),"DAIRY BARN",Color("#9b7650"))
	if farm_buildings.greenhouse:
		_draw_greenhouse(Rect2(1080,900,190,145))
	# shipping crate and farm details
	if day == 15:
		_draw_festival_decor()
	draw_rect(Rect2(1000,660,54,42),Color("#8b5a35"))
	draw_rect(Rect2(1004,664,46,34),Color("#b47a45"))
	draw_line(Vector2(1006,680),Vector2(1048,680),Color("#6b432c"),4)
	draw_string(ThemeDB.fallback_font,Vector2(985,650),"SHIPPING",HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#fff0cf"))
	# garden soil
	for x in range(560,930,64):
		for y in range(740,1000,64):
			var key := str(roundi(x/64.0))+","+str(roundi(y/64.0))
			var p: Dictionary = plots.get(key,{})
			var center := Vector2(roundi(x/64.0)*64,roundi(y/64.0)*64)
			draw_rect(Rect2(center.x-23,center.y-23,46,46),Color("#76503a") if not p.is_empty() else Color("#a8784f"))
			draw_rect(Rect2(center.x-20,center.y-20,40,40),Color("#8c6042") if not p.is_empty() else Color("#bd9063"))
			if not p.is_empty():
				if p.state == "tilled":
					draw_line(center+Vector2(-14,-7),center+Vector2(14,-7),Color("#553b2e"),3)
					draw_line(center+Vector2(-14,3),center+Vector2(14,3),Color("#553b2e"),3)
				else:
					_draw_crop(center,p)
		# river
	draw_polygon(PackedVector2Array([Vector2(1730,0),Vector2(1860,0),Vector2(1800,390),Vector2(1910,710),Vector2(1790,1040),Vector2(1890,1300),Vector2(1780,1600),Vector2(1640,1600),Vector2(1730,1280),Vector2(1640,1030),Vector2(1740,710),Vector2(1630,400)]),Color("#4e9eaf"))
	for i in range(18):
		var yy := float(i)*85+25
		draw_line(Vector2(1690,yy),Vector2(1800,yy+22),Color("#9bd3d0",0.55),3)
	_draw_river_bridge()
	# fences and orchard
	for x in range(1260,1580,48):
		draw_rect(Rect2(x,760,8,90),Color("#745038"))
		draw_line(Vector2(x-4,785),Vector2(x+14,785),Color("#c59a65"),5)
		draw_line(Vector2(x-4,820),Vector2(x+14,820),Color("#c59a65"),5)
	_draw_mine_entrance()
	for pos in [Vector2(260,960),Vector2(330,1020),Vector2(420,1040),Vector2(1800,260),Vector2(1940,360),Vector2(2000,520)]:
		_draw_tree(pos)
	# signs and flower clusters
	_draw_sign(Vector2(560,690),"FARM")
	_draw_sign(Vector2(480,455),"SHOP")
	for i in range(28):
		var px := 100 + (i*173)%2050
		var py := 80 + (i*97)%1400
		if not Rect2(550,720,400,310).has_point(Vector2(px,py)):
			draw_circle(Vector2(px,py),3,Color("#f4d28a"))
			draw_circle(Vector2(px+4,py+2),2,Color("#d98285"))

func _draw_ore_node(node: Dictionary) -> void:
	var p: Vector2 = node.pos
	var ore := str(node.ore)
	if int(node.remaining) <= 0:
		draw_polygon(PackedVector2Array([p+Vector2(-25,13),p+Vector2(-18,-12),p+Vector2(3,-21),p+Vector2(27,-7),p+Vector2(20,17)]),Color("#45484a"))
		return
	var mineral := Color("#c47b50")
	if ore == "Iron Ore": mineral=Color("#aeb8bf")
	elif ore == "Coal": mineral=Color("#282b30")
	elif ore == "Crystal": mineral=Color("#7ed7d0")
	draw_polygon(PackedVector2Array([p+Vector2(-30,12),p+Vector2(-24,-15),p+Vector2(-5,-28),p+Vector2(23,-18),p+Vector2(31,9),p+Vector2(12,25),p+Vector2(-19,22)]),Color("#777d80"))
	for offset in [Vector2(-10,-8),Vector2(9,-12),Vector2(12,8)]:
		draw_circle(p+offset,5,mineral)
	draw_string(ThemeDB.fallback_font,p+Vector2(-35,42),ore.replace(" Ore",""),HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#fff0cf"))

func _draw_mine_entrance() -> void:
	var center := Vector2(1900,260)
	draw_polygon(PackedVector2Array([center+Vector2(-58,35),center+Vector2(-48,-12),center+Vector2(-20,-48),center+Vector2(18,-52),center+Vector2(52,-18),center+Vector2(60,35)]),Color("#56514a"))
	draw_polygon(PackedVector2Array([center+Vector2(-29,34),center+Vector2(-25,-8),center+Vector2(0,-29),center+Vector2(27,-5),center+Vector2(31,34)]),Color("#17191c"))
	draw_rect(Rect2(center+Vector2(-38,34),Vector2(76,8)),Color("#765039"))
	draw_string(ThemeDB.fallback_font,center+Vector2(-48,60),"OLD MINE",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#fff0cf"))

func _draw_festival_decor() -> void:
	var banner_colors := [Color("#e9a1a1"),Color("#e9b65e"),Color("#c98b55"),Color("#a8c8d8")]
	var festival_color: Color = banner_colors[season_index]
	for x in range(690,960,54):
		draw_line(Vector2(x,990),Vector2(x+22,1025),festival_color,5)
		draw_circle(Vector2(x+22,1025),7,festival_color.lightened(0.15))
	for i in range(6):
		var p := Vector2(700+(i%3)*115,1060+(i/3)*35)
		draw_circle(p,12,Color("#e9c46a"))
		draw_circle(p+Vector2(0,-7),5,Color("#fff0cf"))

func _draw_greenhouse(r: Rect2) -> void:
	_draw_ellipse(r.position+Vector2(r.size.x*0.5,r.size.y+7),Vector2(r.size.x*0.58,15),Color(0,0,0,0.22))
	draw_rect(Rect2(r.position.x-5,r.position.y+15,r.size.x+10,r.size.y-5),Color("#476b55"))
	draw_rect(r,Color("#7fae91"))
	draw_rect(Rect2(r.position+Vector2(8,12),r.size-Vector2(16,20)),Color("#b9ded0",0.76))
	# Glass panes, metal ribs and reflective highlights.
	for x in range(0,5):
		var px := r.position.x+18+x*39
		draw_line(Vector2(px,r.position.y+13),Vector2(px,r.position.y+r.size.y-12),Color("#527c68"),4)
		draw_line(Vector2(px+4,r.position.y+20),Vector2(px+4,r.position.y+r.size.y-22),Color("#e4f2dc",0.36),2)
	for y in [38,82]:
		draw_line(Vector2(r.position.x+12,r.position.y+y),Vector2(r.end.x-12,r.position.y+y),Color("#527c68"),3)
	for x in range(0,4):
		var px := r.position.x+28+x*40
		draw_line(Vector2(px,r.position.y+65),Vector2(px-3,r.position.y+112),Color("#4c8b4e"),3)
		draw_circle(Vector2(px,r.position.y+61),8,Color("#e0a05a"))
		draw_circle(Vector2(px-7,r.position.y+58),5,Color("#e7bd72"))
	draw_rect(Rect2(r.position.x+r.size.x*0.43,r.position.y+r.size.y-55,38,55),Color("#5a4030"))
	draw_rect(Rect2(r.position.x+r.size.x*0.43+5,r.position.y+r.size.y-50,28,45),Color("#8a6040"))
	draw_string(ThemeDB.fallback_font,r.position+Vector2(12,r.size.y+20),"GREENHOUSE",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#fff0cf"))

func _draw_building(r: Rect2, label: String, wall: Color) -> void:
	# Layered timber-and-stone village architecture.
	var shadow := Rect2(r.position + Vector2(10,14),r.size + Vector2(2,2))
	draw_rect(shadow,Color(0.035,0.055,0.045,0.32))
	draw_rect(Rect2(r.position.x-5,r.position.y+24,r.size.x+10,r.size.y-18),Color("#554536"))
	draw_rect(Rect2(r.position.x,r.position.y+28,r.size.x,r.size.y-28),wall)
	draw_rect(Rect2(r.position.x+7,r.position.y+35,r.size.x-14,r.size.y-44),wall.lightened(0.12))
	# Roof with layered shingles and a clear silhouette.
	var roof := PackedVector2Array([Vector2(r.position.x-22,r.position.y+34),Vector2(r.position.x+r.size.x*0.5,r.position.y-48),Vector2(r.position.x+r.size.x+22,r.position.y+34)])
	draw_colored_polygon(roof,wall.darkened(0.48))
	draw_colored_polygon(PackedVector2Array([roof[0]+Vector2(0,8),roof[1]+Vector2(0,8),roof[2]+Vector2(0,8)]),wall.darkened(0.30))
	for row in range(3):
		var yy := r.position.y-7+row*13
		draw_line(Vector2(r.position.x+18+row*7,yy),Vector2(r.position.x+r.size.x-18-row*7,yy),wall.lightened(0.10),2)
	draw_line(roof[0],roof[1],wall.lightened(0.24),4)
	draw_line(roof[1],roof[2],wall.lightened(0.24),4)
	# Stone foundation and timber framing.
	draw_rect(Rect2(r.position.x+4,r.position.y+r.size.y-18,r.size.x-8,15),Color("#77756a"))
	for x in range(0,int(r.size.x),28):
		draw_line(Vector2(r.position.x+x,r.position.y+40),Vector2(r.position.x+x,r.position.y+r.size.y-20),wall.darkened(0.20),2)
	draw_line(Vector2(r.position.x+8,r.position.y+45),Vector2(r.position.x+r.size.x-8,r.position.y+45),wall.lightened(0.22),3)
	# Windows, warm light and crossbars.
	for wx in [r.position.x+22,r.position.x+r.size.x-62]:
		var wr := Rect2(wx,r.position.y+62,39,39)
		draw_rect(wr.grow(5),Color("#493b32"))
		draw_rect(wr,Color("#8ec4c2"))
		draw_rect(Rect2(wr.position+Vector2(4,4),wr.size-Vector2(8,8)),Color("#c5e0c8",0.55))
		draw_line(Vector2(wx+19.5,wr.position.y),Vector2(wx+19.5,wr.end.y),Color("#f2dfb6"),3)
		draw_line(Vector2(wx,wr.position.y+19.5),Vector2(wr.end.x,wr.position.y+19.5),Color("#f2dfb6"),3)
	# Recessed entrance, step and brass handle.
	var door := Rect2(r.position.x+r.size.x*0.43,r.position.y+r.size.y-67,42,67)
	draw_rect(door.grow(4),Color("#4b3428"))
	draw_rect(door,Color("#795039"))
	draw_line(door.position+Vector2(7,8),door.position+Vector2(7,door.size.y-8),Color("#a77a4e"),2)
	draw_line(door.position+Vector2(door.size.x-7,8),door.position+Vector2(door.size.x-7,door.size.y-8),Color("#a77a4e"),2)
	draw_circle(door.position+Vector2(32,34),3,Color("#e8c77d"))
	draw_rect(Rect2(door.position.x-7,door.end.y,56,8),Color("#b28a5d"))
	# Hanging sign and chimney.
	draw_rect(Rect2(r.position.x+r.size.x-38,r.position.y-58,13,28),Color("#685044"))
	draw_rect(Rect2(r.position.x+r.size.x-42,r.position.y-61,21,7),Color("#a18a70"))
	draw_rect(Rect2(r.position.x+r.size.x*0.5-40,r.position.y+31,80,19),Color("#4d392d"))
	draw_string(ThemeDB.fallback_font,Vector2(r.position.x+r.size.x*0.5-36,r.position.y+45),label,HORIZONTAL_ALIGNMENT_LEFT,74,9,Color("#fff0cf"))
	draw_string(ThemeDB.fallback_font,Vector2(r.position.x+4,r.position.y+r.size.y+23),label,HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#fff0cf"))

func _draw_tree(p: Vector2) -> void:
	_draw_ellipse(p+Vector2(5,35),Vector2(35,12),Color(0,0,0,0.22))
	# Trunk and branching limbs.
	draw_rect(Rect2(p.x-8,p.y-5,16,50),Color("#68452f"))
	draw_rect(Rect2(p.x-4,p.y+2,5,39),Color("#9a6a43"))
	draw_line(p+Vector2(0,10),p+Vector2(-20,-18),Color("#68452f"),7)
	draw_line(p+Vector2(2,2),p+Vector2(22,-25),Color("#68452f"),7)
	# Three foliage layers with highlights.
	draw_circle(p+Vector2(0,-29),34,Color("#285a3c"))
	draw_circle(p+Vector2(-22,-18),25,Color("#39764a"))
	draw_circle(p+Vector2(22,-17),25,Color("#43864e"))
	draw_circle(p+Vector2(-7,-47),19,Color("#5c9955"))
	draw_circle(p+Vector2(16,-39),15,Color("#73a85a"))
	draw_circle(p+Vector2(-19,-8),10,Color("#6da45b"))
	for berry in [Vector2(-18,-31),Vector2(18,-29),Vector2(3,-53)]:
		draw_circle(p+berry,3,Color("#e4b66b"))

func _draw_sign(p: Vector2, text: String) -> void:
	draw_rect(Rect2(p.x-4,p.y+2,8,42),Color("#513a2b"))
	draw_rect(Rect2(p.x-34,p.y-20,68,31),Color("#5b402e"))
	draw_rect(Rect2(p.x-31,p.y-17,62,25),Color("#b58a54"))
	draw_line(Vector2(p.x-27,p.y-13),Vector2(p.x+27,p.y-13),Color("#e0bd7d"),2)
	draw_string(ThemeDB.fallback_font,p+Vector2(-27,1),text,HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#fff0d3"))

func _draw_crop(p: Vector2, plot: Dictionary) -> void:
	var growth := int(plot.growth)
	var crop_name := str(plot.get("crop","Turnip"))
	if plot.state == "harvest":
		# Mature crops have visible stems, leaves and produce silhouettes.
		for j in range(3):
			var dx := (j-1)*11
			draw_line(p+Vector2(dx,13),p+Vector2(dx-2,-15),Color("#367747"),4)
			draw_ellipse(p+Vector2(dx-7,-11),Vector2(8,4),Color("#5e9d50"))
			draw_ellipse(p+Vector2(dx+6,-17),Vector2(8,4),Color("#70ad57"))
		var produce := Color(str(CROP_DATA.get(crop_name,{}).get("color","#e9d8bd")))
		if crop_name == "Pumpkin":
			draw_ellipse(p+Vector2(0,-8),Vector2(17,12),produce)
			draw_line(p+Vector2(0,-19),p+Vector2(1,-25),Color("#547d3e"),3)
			for dx in [-7,0,7]:
				draw_arc(p+Vector2(dx,-8),10,-1.2,1.2,12,produce.darkened(0.18),1.5)
		elif crop_name == "Tomato":
			for dx in [-9,5]:
				draw_circle(p+Vector2(dx,-10),8,produce)
				draw_line(p+Vector2(dx,-18),p+Vector2(dx+2,-22),Color("#39784a"),2)
		elif crop_name == "Potato":
			draw_ellipse(p+Vector2(-7,-8),Vector2(8,6),produce)
			draw_ellipse(p+Vector2(8,-5),Vector2(8,6),produce)
		else:
			draw_ellipse(p+Vector2(0,-8),Vector2(10,9),produce)
			draw_ellipse(p+Vector2(-8,-4),Vector2(7,6),Color("#f5ead7"))
	else:
		var height := 7+growth*5
		draw_line(p+Vector2(0,13),p+Vector2(0,13-height),Color("#367747"),4)
		draw_line(p+Vector2(0,3),p+Vector2(-12,-5-height),Color("#4f9149"),4)
		draw_line(p+Vector2(0,3),p+Vector2(12,-5-height),Color("#5d9d4e"),4)
		draw_ellipse(p+Vector2(-9,-5-height),Vector2(8,4),Color("#6eaa58"))
		draw_ellipse(p+Vector2(10,-5-height),Vector2(8,4),Color("#78b45d"))
		if growth >= 2:
			draw_circle(p+Vector2(0,-height-5),5,Color("#f0c86c"))

func _draw_atlas_tile(destination: Rect2, cell: Vector2i) -> void:
	var source := Rect2((cell.x - 1) * 17,(cell.y - 1) * 17,16,16)
	draw_texture_rect_region(WORLD_TILES_TEXTURE,destination,source)

func _draw_character_part(cell: Vector2i, destination: Rect2, tint: Color = Color.WHITE) -> void:
	var source := Rect2((cell.x - 1) * 17,(cell.y - 1) * 17,16,16)
	draw_texture_rect_region(CHARACTER_TEXTURE,destination,source,false,tint)

func _draw_modular_character(position: Vector2, variant: int, size: Vector2) -> void:
	var destination := Rect2(position - size * 0.5,size)
	# Kenney's modular 16px character parts are layered into a complete villager.
	_draw_character_part(Vector2i(1 + variant % 2,1 + variant % 4),destination)
	_draw_character_part(Vector2i(7 + variant % 6,1 + (variant / 6) % 3),destination)
	_draw_character_part(Vector2i(4,1 + variant % 4),destination)
	_draw_character_part(Vector2i(5,1 + variant % 10),destination)
	_draw_character_part(Vector2i(20 + variant % 8,1 + (variant / 8) % 8),destination)

func _draw_player() -> void:
	_draw_ellipse(player_pos+Vector2(0,20),Vector2(17,7),Color(0,0,0,0.25))
	_draw_modular_character(player_pos,0,Vector2(64,64))

func _draw_foreground_details() -> void:
	if interior_id != "":
		return
	# Gatherable resources use distinct silhouettes and readable highlights.
	for node in resource_nodes:
		var rp: Vector2 = node.pos
		match str(node.kind):
			"Stone":
				_draw_ellipse(rp+Vector2(0,8),Vector2(18,9),Color(0,0,0,0.18))
				draw_colored_polygon(PackedVector2Array([rp+Vector2(-16,5),rp+Vector2(-11,-9),rp+Vector2(0,-17),rp+Vector2(15,-7),rp+Vector2(18,6)]),Color("#8b9691"))
				draw_line(rp+Vector2(-8,-7),rp+Vector2(0,-14),Color("#d2d8ca"),3)
			"Herb":
				for j in range(3):
					var stem := rp+Vector2((j-1)*7,8)
					draw_line(stem,stem+Vector2((j-1)*4,-19),Color("#3d7545"),3)
					draw_circle(stem+Vector2((j-1)*4,-19),4,Color("#d9b4ce"))
					draw_circle(stem+Vector2((j-1)*4+4,-13),3,Color("#f0d18a"))
	var tick := float(Time.get_ticks_msec())/1000.0
	for i in range(NPCS.size()):
		var n: Dictionary = NPCS[i]
		var p: Vector2 = n.pos
		var bob := sin(tick*2.2+float(i))*1.6
		_draw_ellipse(p+Vector2(0,19),Vector2(15,6),Color(0,0,0,0.22))
		_draw_modular_character(p+Vector2(0,bob),i+1,Vector2(60,60))
		# NPC nameplate with dark backing for readability.
		var name_size := ThemeDB.fallback_font.get_string_size(str(n.name),HORIZONTAL_ALIGNMENT_LEFT,-1,11)
		draw_rect(Rect2(p.x-name_size.x*0.5-5,p.y-52,name_size.x+10,17),Color("#25372e",0.82))
		draw_string(ThemeDB.fallback_font,Vector2(p.x-name_size.x*0.5,p.y-39),str(n.name),HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#fff0cf"))
	for i in range(animal_states.size()):
		_draw_livestock(animal_states[i],i,tick)


func _draw_livestock(animal: Dictionary, index: int, tick: float) -> void:
	var p: Vector2 = animal.pos
	var bob := sin(tick*3.0+float(index)*1.7)*1.8
	var kind := str(animal.kind)
	_draw_ellipse(p+Vector2(0,14),Vector2(23,8),Color(0,0,0,0.20))
	if kind == "Chicken":
		# Small hen: feather body, wing, comb, beak and feet.
		draw_ellipse(p+Vector2(0,bob),Vector2(20,14),Color("#f0e5c9"))
		draw_ellipse(p+Vector2(-5,-2+bob),Vector2(11,9),Color("#fff4dc"))
		draw_circle(p+Vector2(13,-9+bob),8,Color("#f4e7ca"))
		draw_circle(p+Vector2(10,-17+bob),3,Color("#c94e45"))
		draw_colored_polygon(PackedVector2Array([p+Vector2(20,-10+bob),p+Vector2(29,-7+bob),p+Vector2(20,-4+bob)]),Color("#e59a43"))
		draw_circle(p+Vector2(15,-11+bob),1.8,Color("#292b28"))
		draw_line(p+Vector2(-5,10+bob),p+Vector2(-6,17+bob),Color("#bd8242"),2)
		draw_line(p+Vector2(7,10+bob),p+Vector2(8,17+bob),Color("#bd8242"),2)
	elif kind == "Cow":
		# Broad dairy cow with patches, muzzle, horns and four legs.
		draw_ellipse(p+Vector2(0,bob),Vector2(30,18),Color("#f0eadc"))
		draw_ellipse(p+Vector2(-12,-4+bob),Vector2(10,8),Color("#62534a"))
		draw_ellipse(p+Vector2(12,5+bob),Vector2(9,7),Color("#62534a"))
		draw_ellipse(p+Vector2(25,-5+bob),Vector2(12,11),Color("#f0eadc"))
		draw_ellipse(p+Vector2(33,0+bob),Vector2(8,6),Color("#d58f83"))
		draw_line(p+Vector2(19,-13+bob),p+Vector2(15,-21+bob),Color("#d5c7a6"),3)
		draw_line(p+Vector2(29,-14+bob),p+Vector2(33,-21+bob),Color("#d5c7a6"),3)
		for lx in [-18,-5,12,22]:
			draw_line(p+Vector2(lx,12+bob),p+Vector2(lx,24+bob),Color("#e8dfd0"),5)
			draw_line(p+Vector2(lx,22+bob),p+Vector2(lx,25+bob),Color("#62534a"),3)
		draw_circle(p+Vector2(28,-8+bob),1.8,Color("#252724"))
	elif kind == "Sheep":
		# Fleece built from overlapping wool puffs, dark face and hooves.
		for puff in [Vector2(-18,0),Vector2(-8,-8),Vector2(5,-9),Vector2(17,-2),Vector2(9,8),Vector2(-7,9),Vector2(0,0)]:
			draw_circle(p+puff+Vector2(0,bob),10,Color("#f1eadb"))
			draw_arc(p+puff+Vector2(0,bob),8,0.2,5.4,12,Color("#cfc6b5"),1.4)
		draw_ellipse(p+Vector2(23,-3+bob),Vector2(8,10),Color("#514b48"))
		draw_circle(p+Vector2(26,-7+bob),1.5,Color("#fff4dc"))
		for lx in [-12,9]:
			draw_line(p+Vector2(lx,10+bob),p+Vector2(lx,20+bob),Color("#5b5148"),3)
	elif kind == "Goat":
		# Lean goat with long ears, short horns and a small beard.
		draw_ellipse(p+Vector2(0,bob),Vector2(25,13),Color("#b79a76"))
		draw_ellipse(p+Vector2(23,-7+bob),Vector2(9,11),Color("#c6ad8c"))
		draw_line(p+Vector2(18,-15+bob),p+Vector2(14,-25+bob),Color("#6b5744"),3)
		draw_line(p+Vector2(27,-15+bob),p+Vector2(31,-24+bob),Color("#6b5744"),3)
		draw_line(p+Vector2(18,-6+bob),p+Vector2(8,-18+bob),Color("#8b6b52"),4)
		draw_line(p+Vector2(28,-6+bob),p+Vector2(39,-16+bob),Color("#8b6b52"),4)
		draw_colored_polygon(PackedVector2Array([p+Vector2(20,2+bob),p+Vector2(25,14+bob),p+Vector2(29,2+bob)]),Color("#8b6b52"))
		draw_circle(p+Vector2(26,-10+bob),1.6,Color("#292724"))
		for lx in [-13,10]:
			draw_line(p+Vector2(lx,8+bob),p+Vector2(lx,21+bob),Color("#7b624b"),4)
	else:
		draw_ellipse(p+Vector2(0,bob),Vector2(20,13),Color("#c8b99c"))
	if int(animal.get("affection",0)) >= 5:
		draw_string(ThemeDB.fallback_font,p+Vector2(17,-29+bob),"♥",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#e98b9c"))
	if bool(animal.get("ready",false)):
		draw_circle(p+Vector2(0,-34+bob),4,Color("#f4d36c"))

func draw_ellipse_placeholder(center: Vector2) -> void:
	_draw_ellipse(center+Vector2(0,7),Vector2(17,9),Color("#858b88"))
	draw_polygon(PackedVector2Array([center+Vector2(-14,4),center+Vector2(-5,-10),center+Vector2(7,-13),center+Vector2(16,3)]),Color("#aeb6ae"))
	draw_line(center+Vector2(-7,-3),center+Vector2(6,-6),Color("#d6dbd0"),2)

func _draw_ellipse(center: Vector2, radius: Vector2, color: Color) -> void:
	draw_set_transform(center,0,radius)
	draw_circle(Vector2.ZERO,1,color)
	draw_set_transform(Vector2.ZERO,0,Vector2.ONE)

func _draw_river_bridge() -> void:
	var bridge_color := Color("#9b7049") if quest_flags.river_path_open else Color("#67503d")
	draw_rect(Rect2(1610,670,340,78),Color("#493b30",0.45))
	for i in range(10):
		var x := 1618 + i*35
		if not quest_flags.river_path_open and i in [3,4,5,6]:
			continue
		draw_rect(Rect2(x,674,29,69),bridge_color)
		draw_line(Vector2(x+2,685),Vector2(x+26,685),Color("#c59b6b",0.65),2)
		draw_line(Vector2(x+2,731),Vector2(x+26,731),Color("#5e422f"),2)
	for y in [666,750]:
		draw_line(Vector2(1618,y),Vector2(1940,y),Color("#694a32"),7)
	for x in range(1625,1940,48):
		draw_rect(Rect2(x,658,8,18),Color("#694a32"))
		draw_rect(Rect2(x,742,8,18),Color("#694a32"))
	if not quest_flags.river_path_open:
		draw_string(ThemeDB.fallback_font,Vector2(1690,650),"BRIDGE CLOSED • 10 WOOD",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#fff0cf"))
	else:
		draw_string(ThemeDB.fallback_font,Vector2(1710,650),"EASTERN TRAIL OPEN",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#fff0cf"))

func _save_game() -> void:
	var mine_remaining: Array = []
	for node in mine_nodes:
		mine_remaining.append(int(node.remaining))
	var animal_save: Array = []
	for animal in animal_states:
		animal_save.append({"kind":animal.kind,"pos":[animal.pos.x,animal.pos.y],"fed":animal.fed,"ready":animal.ready,"building_tag":str(animal.get("building_tag","")),"affection":int(animal.get("affection",0))})
	var data := {"player_pos":[player_pos.x,player_pos.y],"day":day,"season":season_index,"hour":hour,"gold":gold,"energy":energy,"weather":weather,"inventory":inventory,"plots":plots,"friendship":friendship,"quest_flags":quest_flags,"tool_level":tool_level,"festival_claimed":festival_claimed,"mine_nodes":mine_remaining,"farm_buildings":farm_buildings,"animals":animal_save,"cheese_press_built":cheese_press_built}
	var f := FileAccess.open(SAVE_PATH,FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(data))
		f.close()

func _load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH): return
	var f := FileAccess.open(SAVE_PATH,FileAccess.READ)
	if not f: return
	var parsed = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(parsed) != TYPE_DICTIONARY: return
	player_pos = Vector2(parsed.get("player_pos",[730,780])[0],parsed.get("player_pos",[730,780])[1])
	day = int(parsed.get("day",1))
	season_index = int(parsed.get("season",0))
	hour = float(parsed.get("hour",7.0))
	gold = int(parsed.get("gold",180))
	energy = float(parsed.get("energy",100))
	weather = str(parsed.get("weather","Sunny"))
	inventory = parsed.get("inventory",inventory)
	plots = parsed.get("plots",{})
	friendship = parsed.get("friendship",friendship)
	tool_level = clampi(int(parsed.get("tool_level",0)),0,3)
	farm_buildings = parsed.get("farm_buildings",farm_buildings)
	cheese_press_built = bool(parsed.get("cheese_press_built",false))
	var saved_animals: Array = parsed.get("animals",[])
	if not saved_animals.is_empty():
		animal_states.clear()
		for animal_data in saved_animals:
			var animal_pos: Array = animal_data.get("pos",[1390,830])
			animal_states.append({"kind":str(animal_data.get("kind","Chicken")),"pos":Vector2(float(animal_pos[0]),float(animal_pos[1])),"fed":bool(animal_data.get("fed",false)),"ready":bool(animal_data.get("ready",true)),"building_tag":str(animal_data.get("building_tag","")),"affection":int(animal_data.get("affection",0))})
	var saved_mine: Array = parsed.get("mine_nodes",[])
	for i in range(mini(saved_mine.size(),mine_nodes.size())):
		mine_nodes[i].remaining = int(saved_mine[i])
	var saved_festivals: Dictionary = parsed.get("festival_claimed",{})
	for season_name in festival_claimed.keys():
		festival_claimed[season_name] = bool(saved_festivals.get(season_name,false))
	var loaded_flags: Dictionary = parsed.get("quest_flags",{})
	for flag in quest_flags.keys():
		quest_flags[flag] = bool(loaded_flags.get(flag,quest_flags[flag]))
	if has_node("Camera2D"): $Camera2D.position = player_pos
