extends CanvasLayer

signal action_pressed(action: String)
signal tool_selected(index: int)

var game: Node
var root: Control
var top_label: Label
var message_label: Label
var panel: PanelContainer
var panel_title: Label
var panel_body: RichTextLabel
var action_button: Button
var gift_button: Button
var tool_buttons: Array[Button] = []
var touch_pad: Control

func _ready() -> void:
	root = Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(root)
	_build_top_bar()
	_build_tools()
	_build_message()
	_build_action_button()
	_build_touch_pad()
	_build_panel()

func _panel_style(color: Color, border: Color) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = color
	s.border_color = border
	s.set_border_width_all(2)
	s.set_corner_radius_all(10)
	s.content_margin_left = 12
	s.content_margin_right = 12
	s.content_margin_top = 8
	s.content_margin_bottom = 8
	return s

func _build_top_bar() -> void:
	var bar := PanelContainer.new()
	bar.position = Vector2(14, 12)
	bar.size = Vector2(390, 58)
	bar.add_theme_stylebox_override("panel", _panel_style(Color(0.10,0.16,0.13,0.94), Color(0.78,0.68,0.43)))
	root.add_child(bar)
	top_label = Label.new()
	top_label.add_theme_color_override("font_color", Color(0.98,0.91,0.72))
	top_label.add_theme_font_size_override("font_size", 17)
	bar.add_child(top_label)

func _build_tools() -> void:
	var box := HBoxContainer.new()
	box.position = Vector2(14, 82)
	box.add_theme_constant_override("separation", 6)
	root.add_child(box)
	var names := ["1  Hoe", "2  Water", "3  Seeds", "4  Pickaxe"]
	for i in range(names.size()):
		var b := Button.new()
		b.text = names[i]
		b.custom_minimum_size = Vector2(92, 38)
		b.add_theme_font_size_override("font_size", 13)
		b.add_theme_stylebox_override("normal", _panel_style(Color(0.13,0.20,0.16,0.94), Color(0.55,0.62,0.43)))
		b.pressed.connect(func(): tool_selected.emit(i))
		box.add_child(b)
		tool_buttons.append(b)

func _build_message() -> void:
	var wrap := PanelContainer.new()
	wrap.anchor_left = 0.5
	wrap.anchor_right = 0.5
	wrap.anchor_top = 1.0
	wrap.anchor_bottom = 1.0
	wrap.offset_left = -260
	wrap.offset_right = 260
	wrap.offset_top = -76
	wrap.offset_bottom = -18
	wrap.add_theme_stylebox_override("panel", _panel_style(Color(0.08,0.12,0.10,0.91), Color(0.70,0.60,0.38)))
	root.add_child(wrap)
	message_label = Label.new()
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_label.add_theme_color_override("font_color", Color(1.0,0.94,0.79))
	message_label.add_theme_font_size_override("font_size", 15)
	wrap.add_child(message_label)

func _build_action_button() -> void:
	action_button = Button.new()
	action_button.text = "Interact  [E]"
	action_button.anchor_left = 1.0
	action_button.anchor_right = 1.0
	action_button.anchor_top = 1.0
	action_button.anchor_bottom = 1.0
	action_button.offset_left = -160
	action_button.offset_right = -18
	action_button.offset_top = -142
	action_button.offset_bottom = -88
	action_button.add_theme_font_size_override("font_size", 15)
	action_button.add_theme_stylebox_override("normal", _panel_style(Color(0.48,0.29,0.15,0.96), Color(0.95,0.78,0.43)))
	action_button.pressed.connect(func(): action_pressed.emit("interact"))
	root.add_child(action_button)

func _build_touch_pad() -> void:
	touch_pad = Control.new()
	touch_pad.position = Vector2(18, -174)
	touch_pad.anchor_top = 1.0
	touch_pad.anchor_bottom = 1.0
	touch_pad.size = Vector2(160, 160)
	touch_pad.mouse_filter = Control.MOUSE_FILTER_PASS
	touch_pad.draw.connect(_draw_pad.bind(touch_pad))
	touch_pad.gui_input.connect(_on_pad_input)
	root.add_child(touch_pad)

func _draw_pad(c: Control) -> void:
	var center := Vector2(80,80)
	c.draw_circle(center, 62, Color(0.06,0.10,0.08,0.58))
	c.draw_circle(center, 42, Color(0.72,0.66,0.47,0.24))
	c.draw_string(ThemeDB.fallback_font, Vector2(72,29), "▲", HORIZONTAL_ALIGNMENT_LEFT, -1, 23, Color(1,0.95,0.8))
	c.draw_string(ThemeDB.fallback_font, Vector2(72,145), "▼", HORIZONTAL_ALIGNMENT_LEFT, -1, 23, Color(1,0.95,0.8))
	c.draw_string(ThemeDB.fallback_font, Vector2(18,87), "◀", HORIZONTAL_ALIGNMENT_LEFT, -1, 23, Color(1,0.95,0.8))
	c.draw_string(ThemeDB.fallback_font, Vector2(130,87), "▶", HORIZONTAL_ALIGNMENT_LEFT, -1, 23, Color(1,0.95,0.8))

func _on_pad_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.pressed:
		_pad_direction(event.position)
	elif event is InputEventMouseButton and event.pressed:
		_pad_direction(event.position)

func _pad_direction(p: Vector2) -> void:
	var d := p - Vector2(80,80)
	if d.length() < 12:
		return
	if absf(d.x) > absf(d.y):
		action_pressed.emit("right" if d.x > 0 else "left")
	else:
		action_pressed.emit("down" if d.y > 0 else "up")

func _build_panel() -> void:
	panel = PanelContainer.new()
	panel.anchor_left = 0.5
	panel.anchor_right = 0.5
	panel.anchor_top = 0.5
	panel.anchor_bottom = 0.5
	panel.offset_left = -250
	panel.offset_right = 250
	panel.offset_top = -190
	panel.offset_bottom = 190
	panel.visible = false
	panel.add_theme_stylebox_override("panel", _panel_style(Color(0.08,0.13,0.10,0.98), Color(0.83,0.69,0.40)))
	root.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 10)
	panel.add_child(col)
	panel_title = Label.new()
	panel_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	panel_title.add_theme_font_size_override("font_size", 24)
	panel_title.add_theme_color_override("font_color", Color(1.0,0.86,0.56))
	col.add_child(panel_title)
	panel_body = RichTextLabel.new()
	panel_body.bbcode_enabled = true
	panel_body.fit_content = true
	panel_body.scroll_active = true
	panel_body.custom_minimum_size = Vector2(450, 260)
	panel_body.add_theme_font_size_override("normal_font_size", 16)
	panel_body.add_theme_color_override("default_color", Color(0.95,0.93,0.82))
	col.add_child(panel_body)
	gift_button = Button.new()
	gift_button.text = "Give Gift  [G]"
	gift_button.visible = false
	gift_button.pressed.connect(func(): action_pressed.emit("gift"))
	col.add_child(gift_button)
	var close := Button.new()
	close.text = "Close  [Tab / Esc]"
	close.pressed.connect(func(): action_pressed.emit("close_panel"))
	col.add_child(close)

func update_status(day: int, season: String, clock: String, gold: int, stamina: float, weather: String) -> void:
	top_label.text = "Day %d  •  %s  •  %s  •  %s\nGold: %d   Energy: %d%%" % [day, season, clock, weather, gold, int(stamina)]

func set_message(value: String) -> void:
	message_label.text = value

func set_tool(index: int) -> void:
	for i in range(tool_buttons.size()):
		tool_buttons[i].modulate = Color(1.0,0.88,0.60) if i == index else Color.WHITE

func show_panel(title: String, body: String) -> void:
	panel_title.text = title
	panel_body.text = body
	gift_button.visible = title.contains(" • ")
	panel.visible = true

func hide_panel() -> void:
	panel.visible = false
