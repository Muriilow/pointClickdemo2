extends Node
class_name Scene_Manager

@onready var is_active: bool = false
@onready var active_node: Node2D = null
@export var close_button: Node2D
@export var background: Node2D

func on_node_clicked(emissor, node) -> void: 
	desactivate_node()
		
	if node: # Se nao tem nodo ativo entao vamos ativar algo 
		is_active = true
		node.visible = true
		close_button.visible = true
		background.visible = true
		active_node = node

		
	print(emissor.name)

func on_node_closed() -> void: 
	desactivate_node()

func desactivate_node() -> void: 
	if !is_active:
		return
	
	is_active = false
	active_node.visible = false
	close_button.visible = false
	background.visible = false
	active_node = null
