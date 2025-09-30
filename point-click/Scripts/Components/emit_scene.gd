extends Node

signal level_changed(level_name)
@export var level_name = "level"
		
func _on_change_scene_pressed() -> void: 
	emit_signal("level_changed", level_name)
