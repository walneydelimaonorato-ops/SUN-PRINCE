extends RichTextLabel

func _ready() -> void:
	self.text = str("[color=gold]SUN[color=tomato]SET PRI[color=gold]NCE[color=white]", "\nVER:", ProjectSettings.get_setting("application/config/version"))
