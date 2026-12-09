extends Control

const BG := Color("#0B0E12")
const PANEL := Color("#171D23")
const PANEL_EDGE := Color("#34434A")
const TEXT := Color("#D9E1E2")
const MUTED := Color("#8C9A9D")
const TEAL := Color("#71D8CF")
const ROOM_NAMES := ["ВЕСТИБЮЛЬ", "АРХИВ", "ВЫХОД"]

var current_room := 0
var door_a_target := 1
var has_key := false
var completed := false

var room_label: Label
var description_label: Label
var status_label: Label
var route_label: Label
var door_button: Button
var engine_button: Button
var key_button: Button
var reset_button: Button

func _ready() -> void:
	_build_interface()
	_refresh()

func _draw() -> void:
	var viewport_size: Vector2 = get_viewport_rect().size
	draw_rect(Rect2(Vector2.ZERO, viewport_size), BG)
	var center: Vector2 = Vector2(viewport_size.x * 0.5, viewport_size.y * 0.28)
	var w := minf(size.x * 0.24, 112.0)
	var h := w * 0.48
	var depth := h * 0.72
	var offsets: Array[Vector2] = [Vector2(-w * 1.12, 0), Vector2(0, -depth * 0.8), Vector2(w * 1.12, 0)]
	for i in range(3):
		var p: Vector2 = center + offsets[i]
		var top := PackedVector2Array([
			p + Vector2(0, -h),
			p + Vector2(w, -h * 0.5),
			p + Vector2(0, 0),
			p + Vector2(-w, -h * 0.5)
		])
		var side_left := PackedVector2Array([
			p + Vector2(-w, -h * 0.5),
			p,
			p + Vector2(0, depth),
			p + Vector2(-w, depth * 0.5)
		])
		var side_right := PackedVector2Array([
			p,
			p + Vector2(w, -h * 0.5),
			p + Vector2(w, depth * 0.5),
			p + Vector2(0, depth)
		])
		var active := i == current_room
		draw_colored_polygon(side_left, Color("#202B31") if active else Color("#151B20"))
		draw_colored_polygon(side_right, Color("#182127") if active else Color("#11171C"))
		draw_colored_polygon(top, Color("#29363D") if active else Color("#1B242A"))
		draw_polyline(top, TEAL if active else PANEL_EDGE, 2.5, true)
		var door_color := TEAL if (i == 0 and door_a_target == 1) or (i == 1 and has_key) else MUTED
		draw_line(p + Vector2(0, -h * 0.55), p + Vector2(0, -h * 0.12), door_color, 3.0, true)
		var room_text: String = ["A", "B", "C"][i]
		draw_string(ThemeDB.fallback_font, p + Vector2(-5, -h * 0.15), room_text, HORIZONTAL_ALIGNMENT_CENTER, -1, 18, TEXT if active else MUTED)

func _build_interface() -> void:
	var layout := VBoxContainer.new()
	layout.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layout.add_theme_constant_override("separation", 12)
	layout.offset_left = 22
	layout.offset_top = 18
	layout.offset_right = -22
	layout.offset_bottom = -18
	add_child(layout)

	var heading := Label.new()
	heading.text = "THE HOLLOW"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 30)
	heading.add_theme_color_override("font_color", TEAL)
	layout.add_child(heading)

	var subtitle := Label.new()
	subtitle.text = "ПРОТОТИП 01  •  DOOR LINK SYSTEM"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 11)
	subtitle.add_theme_color_override("font_color", MUTED)
	layout.add_child(subtitle)

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 230
	layout.add_child(spacer)

	room_label = Label.new()
	room_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	room_label.add_theme_font_size_override("font_size", 23)
	room_label.add_theme_color_override("font_color", TEXT)
	layout.add_child(room_label)

	description_label = Label.new()
	description_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description_label.custom_minimum_size.y = 66
	description_label.add_theme_font_size_override("font_size", 15)
	description_label.add_theme_color_override("font_color", MUTED)
	layout.add_child(description_label)

	route_label = Label.new()
	route_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	route_label.add_theme_font_size_override("font_size", 13)
	route_label.add_theme_color_override("font_color", TEAL)
	layout.add_child(route_label)

	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	status_label.custom_minimum_size.y = 48
	status_label.add_theme_font_size_override("font_size", 13)
	status_label.add_theme_color_override("font_color", TEXT)
	layout.add_child(status_label)

	var controls := VBoxContainer.new()
	controls.add_theme_constant_override("separation", 9)
	layout.add_child(controls)

	door_button = _make_button("ИСПОЛЬЗОВАТЬ ДВЕРЬ")
	door_button.pressed.connect(_use_door)
	controls.add_child(door_button)

	engine_button = _make_button("LINK ENGINE: ПЕРЕНАПРАВИТЬ")
	engine_button.pressed.connect(_toggle_link)
	controls.add_child(engine_button)

	key_button = _make_button("ОСМОТРЕТЬ АРХИВ")
	key_button.pressed.connect(_collect_key)
	controls.add_child(key_button)

	reset_button = _make_button("НАЧАТЬ ЗАНОВО")
	reset_button.pressed.connect(_reset)
	controls.add_child(reset_button)

	var footer := Label.new()
	footer.text = "ТРИ КОМНАТЫ. ОДНА СВЯЗЬ. НЕ ДОВЕРЯЙ ДВЕРЯМ."
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 10)
	footer.add_theme_color_override("font_color", MUTED)
	layout.add_child(footer)

func _make_button(caption: String) -> Button:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(0, 54)
	button.add_theme_font_size_override("font_size", 14)
	button.add_theme_color_override("font_color", TEXT)
	var normal := StyleBoxFlat.new()
	normal.bg_color = PANEL
	normal.border_color = PANEL_EDGE
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(7)
	normal.content_margin_left = 12
	normal.content_margin_right = 12
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#202D32")
	hover.border_color = TEAL
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	button.add_theme_stylebox_override("disabled", normal)
	return button

func _refresh() -> void:
	queue_redraw()
	room_label.text = ROOM_NAMES[current_room]
	match current_room:
		0:
			description_label.text = "Пыльный вестибюль. На стене закреплён Link Engine — устройство управления дверными связями."
		1:
			description_label.text = "Архив забытого сооружения. Среди бумаг спрятан ключ с холодным бирюзовым отблеском."
		2:
			description_label.text = "Тяжёлая дверь ведёт в темноту. Механизм ждёт подтверждения доступа."
	route_label.text = "ДВЕРЬ A → " + ROOM_NAMES[door_a_target] if current_room == 0 else "ДВЕРЬ B → ВЕСТИБЮЛЬ" if current_room == 1 else "ДОСТУП: " + ("ОТКРЫТ" if has_key else "ЗАБЛОКИРОВАН")
	status_label.text = "КЛЮЧ: НАЙДЕН" if has_key else "КЛЮЧ: НЕ НАЙДЕН"
	if completed:
		status_label.text = "СВЯЗЬ УСТАНОВЛЕНА. ПЕРВЫЙ МАРШРУТ ПРОЙДЕН."
		room_label.text = "ВЫХОД НАЙДЕН"
		engine_button.disabled = true
		key_button.disabled = true
		door_button.disabled = true
		return
	engine_button.disabled = current_room != 0
	key_button.visible = current_room == 1 and not has_key
	key_button.disabled = current_room != 1 or has_key
	door_button.disabled = false
	if current_room == 2 and not has_key:
		door_button.text = "ВЕРНУТЬСЯ В ВЕСТИБЮЛЬ"
	else:
		door_button.text = "ИСПОЛЬЗОВАТЬ ДВЕРЬ"

func _toggle_link() -> void:
	if current_room != 0 or completed:
		return
	door_a_target = 2 if door_a_target == 1 else 1
	status_label.text = "LINK ENGINE: СВЯЗЬ ИЗМЕНЕНА."
	_refresh()

func _use_door() -> void:
	if completed:
		return
	if current_room == 0:
		current_room = door_a_target
	elif current_room == 1:
		current_room = 0
	elif current_room == 2:
		if has_key:
			completed = true
		else:
			current_room = 0
	_refresh()

func _collect_key() -> void:
	if current_room != 1 or has_key:
		return
	has_key = true
	status_label.text = "НАЙДЕН КЛЮЧ АРХИВА. ВЕРНИСЬ В ВЕСТИБЮЛЬ."
	_refresh()

func _reset() -> void:
	current_room = 0
	door_a_target = 1
	has_key = false
	completed = false
	_refresh()
