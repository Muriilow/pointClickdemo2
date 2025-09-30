extends Node

@export var scene_manager: Node2D
@export var node: Node2D
signal on_click(emissor, node: Node2D)

# Conectando os sinais
func _ready() -> void: 
	self.input_event.connect(self.on_self_clicked)
	self.on_click.connect(scene_manager.on_node_clicked)
	
# _ no viewport e shape_idx pois sao argumento obrigatorios na funcao 
# mas nao iremos utiliza-los
func on_self_clicked(_viewport, event, _shape_idx) -> void: 
	if event.is_action_pressed("Select"):
		on_click.emit(self, node)
