extends Control

const BG_COLOR := Color("#101316")
const ACCENT_COLOR := Color("#70D9D0")
const TEXT_COLOR := Color("#D7DEDF")

func _ready() -> void:
	_build_screen()

func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = BG_COLOR
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var title := Label.new()
	title.text = "THE HOLLOW"
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", ACCENT_COLOR)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.set_anchors_preset(Control.PRESET_CENTER)
	title.position = Vector2(-220, -70)
	title.size = Vector2(440, 60)
	add_child(title)

	var subtitle := Label.new()
	subtitle.text = "A door is only a promise of somewhere."
	subtitle.add_theme_font_size_override("font_size", 16)
	subtitle.add_theme_color_override("font_color", TEXT_COLOR)
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.set_anchors_preset(Control.PRESET_CENTER)
	subtitle.position = Vector2(-260, 0)
	subtitle.size = Vector2(520, 36)
	add_child(subtitle)

	var status := Label.new()
	status.text = "INITIAL PROJECT SCAFFOLD"
	status.add_theme_font_size_override("font_size", 11)
	status.add_theme_color_override("font_color", Color("#7D898C"))
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status.set_anchors_preset(Control.PRESET_CENTER)
	status.position = Vector2(-180, 54)
	status.size = Vector2(360, 28)
	add_child(status)
