class_name kill_area
extends Area3D

@export var manual_usage: bool = false ## Removes all automatic setup, if enabled, you must set your own collision mask and connect signals

func _ready() -> void:
	if manual_usage: return
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)
	monitorable = false
	collision_mask = (1 << 2) | (1 << 9) # sets `1 << i-1`, so 3 and 10
	collision_layer = 0

func _on_body_entered(body: Node3D) -> void:
	if body is player:
		body.respawn()
