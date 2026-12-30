extends Node3D

var done: bool = false

func _process(delta: float) -> void:
	if done: return
	for _player in game.active_stage.get_children():
		if _player is player:
			_player._jump_height = 1
			done = true 
