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
	s.set_corner_radius_all(12)
	s.content_margin_left = 14
	s.content_margin_right = 14
	s.content_margin_top = 10
	s.content_margin_bottom = 10
	s.shadow_color = Color(0,0,0,0.28)
	s.shadow_size = 7
	s.shadow_offset = Vector2(0,3)
	return s

func _build_top_bar() -> void:
	var bar := PanelContainer.new()
	bar.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	bar.offset_left = 14
	bar.offset_right = -14
	bar.offset_top = 12
	bar.offset_bottom = 88
	bar.add_theme_stylebox_override("panel", _panel_style(Color(0.075,0.12,0.095,0.96), Color("#d5b875")))
	root.add_child(bar)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation",12)
	bar.add_child(row)
	var emblem := Label.new()
	emblem.text = "✦"
	emblem.add_theme_font_size_override("font_size",30)
	emblem.add_theme_color_override("font_color",Color("#e7bd72"))
	row.add_child(emblem)
	top_label = Label.new()
	top_label.add_theme_color_override("font_color", Color("#fff0cf"))
	top_label.add_theme_font_size_override("font_size", 16)
	top_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(top_label)

func _build_tools() -> void:
	var wrap := PanelContainer.new()
	wrap.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	wrap.offset_left = 14
	wrap.offset_right = -14
	wrap.offset_top = 96
	wrap.offset_bottom = 150
	wrap.add_theme_stylebox_override("panel",_panel_style(Color(0.055,0.09,0.075,0.88),Color("#8e8057")))
	root.add_child(wrap)
	var box := HBoxContainer.new()
	box.add_theme_constant_override("separation",6)
	wrap.add_child(box)
	var names := ["1  Hoe","2  Water","3  Seeds","4  Pickaxe"]
	for i in range(names.size()):
		var b := Button.new()
		b.text = names[i]
		b.custom_minimum_size = Vector2(0,40)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.add_theme_font_size_override("font_size",12)
		b.add_theme_color_override("font_color",Color("#f8efd9"))
		b.add_theme_color_override("font_hover_color",Color("#fff7df"))
		b.add_theme_stylebox_override("normal",_panel_style(Color("#263c30"),Color("#697c57")))
		b.add_theme_stylebox_override("hover",_panel_style(Color("#3d5941"),Color("#e0c17a")))
		b.add_theme_stylebox_override("pressed",_panel_style(Color("#76563a"),Color("#f2d18a")))
		b.add_theme_stylebox_override("focus",_panel_style(Color("#263c30"),Color("#e0c17a")))
		b.pressed.connect(func(): tool_selected.emit(i))
		box.add_child(b)
		tool_buttons.append(b)

func _build_message() -> void:
	var wrap := PanelContainer.new()
	wrap.anchor_left = 0.5
	wrap.anchor_right = 0.5
	wrap.anchor_top = 1.0
	wrap.anchor_bottom = 1.0
	wrap.offset_left = 14
	wrap.offset_right = -14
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
	action_button.text = "✦  INTERACT  [E]"
	action_button.anchor_left = 1.0
	action_button.anchor_right = 1.0
	action_button.anchor_top = 1.0
	action_button.anchor_bottom = 1.0
	action_button.offset_left = -176
	action_button.offset_right = -18
	action_button.offset_top = -148
	action_button.offset_bottom = -88
	action_button.add_theme_font_size_override("font_size",15)
	action_button.add_theme_color_override("font_color",Color("#fff0cf"))
	action_button.add_theme_stylebox_override("normal",_panel_style(Color("#62452d",0.97),Color("#edc879")))
	action_button.add_theme_stylebox_override("hover",_panel_style(Color("#805a37",0.98),Color("#ffe3a2")))
	action_button.add_theme_stylebox_override("pressed",_panel_style(Color("#3f5b42",0.98),Color("#d5e0a7")))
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
	panel.offset_left = 16
	panel.offset_right = -16
	panel.offset_top = -205
	panel.offset_bottom = 205
	panel.visible = false
	panel.add_theme_stylebox_override("panel", _panel_style(Color(0.08,0.13,0.10,0.98), Color(0.83,0.69,0.40)))
	root.add_child(panel)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 12)
	panel.add_child(col)
	panel_title = Label.new()
	panel_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	panel_title.add_theme_font_size_override("font_size", 22)
	panel_title.add_theme_color_override("font_color", Color(1.0,0.86,0.56))
	panel_title.add_theme_color_override("font_shadow_color", Color(0.12,0.07,0.04,0.9))
	panel_title.add_theme_constant_override("shadow_offset_x", 1)
	panel_title.add_theme_constant_override("shadow_offset_y", 2)
	col.add_child(panel_title)
	var rule := ColorRect.new()
	rule.custom_minimum_size = Vector2(0,2)
	rule.color = Color("#b9985e")
	col.add_child(rule)
	panel_body = RichTextLabel.new()
	panel_body.bbcode_enabled = true
	panel_body.fit_content = true
	panel_body.scroll_active = true
	panel_body.custom_minimum_size = Vector2(0, 250)
	panel_body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel_body.add_theme_font_size_override("normal_font_size", 16)
	panel_body.add_theme_color_override("font_selected_color", Color("#fff0c8"))
	panel_body.add_theme_color_override("default_color", Color(0.95,0.93,0.82))
	col.add_child(panel_body)
	gift_button = Button.new()
	gift_button.text = "Give Gift  [G]"
	gift_button.visible = false
	_style_action_button(gift_button, Color("#476b48"))
	gift_button.pressed.connect(func(): action_pressed.emit("gift"))
	col.add_child(gift_button)
	var close := Button.new()
	close.text = "CLOSE  •  [TAB / ESC]"
	_style_action_button(close, Color("#594332"))
	close.pressed.connect(func(): action_pressed.emit("close_panel"))
	col.add_child(close)

func _style_action_button(button: Button, base: Color) -> void:
	button.custom_minimum_size = Vector2(0, 44)
	button.add_theme_font_size_override("font_size", 14)
	button.add_theme_color_override("font_color", Color("#fff0cf"))
	button.add_theme_color_override("font_hover_color", Color("#fff8df"))
	button.add_theme_stylebox_override("normal", _panel_style(base, Color("#c6a66b")))
	button.add_theme_stylebox_override("hover", _panel_style(base.lightened(0.16), Color("#f0d18a")))
	button.add_theme_stylebox_override("pressed", _panel_style(base.darkened(0.16), Color("#e7c47b")))
	button.add_theme_stylebox_override("focus", _panel_style(base, Color("#f0d18a")))

func update_status(day: int, season: String, clock: String, gold: int, stamina: float, weather: String) -> void:
	top_label.text = "Day %d  •  %s  •  %s  •  %s\nGold: %d   Energy: %d%%" % [day, season, clock, weather, gold, int(stamina)]

func set_message(value: String) -> void:
	message_label.text = value

func set_tool(index: int) -> void:
	for i in range(tool_buttons.size()):
		tool_buttons[i].modulate = Color(1.0,0.88,0.60) if i == index else Color.WHITE

func show_panel(title: String, body: String) -> void:
	panel_title.text = "✦  " + title + "  ✦"
	panel_body.text = body
	gift_button.visible = title.contains(" • ")
	panel.visible = true

func hide_panel() -> void:
	panel.visible = false
