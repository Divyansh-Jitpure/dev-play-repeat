extends Area2D

@export var target_scene: String = "res://scenes/zones/DevArea.tscn"

@onready var prompt_label: Label = $Label

var player_inside: bool = false

func _ready() -> void:
	prompt_label.visible = false

func _on_body_entered(body: Node) -> void:
	if body.name == "Player":
		player_inside = true
		prompt_label.visible = true

func _on_body_exited(body: Node) -> void:
	if body.name == "Player":
		player_inside = false
		prompt_label.visible = false

func _process(_delta: float) -> void:
	if player_inside and Input.is_action_just_pressed("interact"):
		get_tree().change_scene_to_file(target_scene)