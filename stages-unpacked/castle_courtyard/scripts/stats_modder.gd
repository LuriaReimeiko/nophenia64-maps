extends Node3D

@export var jump_height: float = 0.8
@export var walk_speed: float = 2.0
@export var acceleration: float = 42.0
@export var max_zoom: float = 5.0
@export var min_zoom: float = 1.2
var done: bool = false

func _process(delta: float) -> void:
	if done: return
	for _player in game.active_stage.get_children():
		if _player is player:
			_player._jump_height = jump_height
			_player._walk_speed = walk_speed
			_player._acceleration = acceleration
			_player._max_zoom = max_zoom
			_player._min_zoom = min_zoom
			done = true
