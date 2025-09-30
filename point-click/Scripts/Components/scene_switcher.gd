extends Node2D

var next_level = null
@onready var current_level = $CryptographyRoom
@onready var anim = $AnimationPlayer

func _ready() -> void: 
	current_level.connect("level_changed", Callable(self, "handle_level_changed"))
	
func handle_level_changed(level_name: String) -> void:

	next_level = load("res://Scenes/" + level_name + "Scene.tscn").instantiate()
	#next_level.z_index = -1
	add_child(next_level)
	anim.play("fade_in")
	
	next_level.connect("level_changed", Callable(self, "handle_level_changed"))
	

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	match anim_name: 
		"fade_in": 	
			current_level.queue_free()
			current_level = next_level 
			#current_level.z_index = 1
			next_level = null
			anim.play("fade_out")
