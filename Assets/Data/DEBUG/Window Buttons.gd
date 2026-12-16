extends Node

@onready var Tabs: TabContainer = %Menus


func help() -> void:
	Tabs.current_tab = 0

func drop() -> void:
	Tabs.current_tab = 1

func animation() -> void:
	Tabs.current_tab = 2

func Inventory() -> void:
	Tabs.current_tab = 3
