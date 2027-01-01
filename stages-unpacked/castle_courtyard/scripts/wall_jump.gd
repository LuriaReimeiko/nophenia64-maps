extends Node3D

@export_range(0.0, 1.0, 0.01, "x") var gravity_mult: float = 0.4
@export var wall_push: float = 8.0
@export var jump_height_mult: float = 2.2
@export var xz_decay: float = 0.95

var _player: player
var _saved_gravity: float
var _saved_jump_height: float = 0.8
var _wall_riding: bool = false

func _process(delta: float) -> void:
	for child in game.active_stage.get_children():
		if not child is player: continue
		_player = child
		_saved_jump_height = _player._jump_height
		set_process(false)
		return

func _physics_process(delta: float) -> void:
	if not is_instance_valid(_player): return
	
	if _player.is_on_wall_only() and _player.velocity.y < 0.0:
		if not _wall_riding:
			_saved_gravity = _player.gravity
			_player.gravity = _saved_gravity * gravity_mult
			_wall_riding = true
		
		if Input.is_action_just_pressed("jump"):
			if (not _player.unconscious and not _player.is_sitting and not _player.is_paused):
				if not game.active_stage.anomaly_occurring:
					var jump_vel := Vector3(0, sqrt(4 * _saved_jump_height * jump_height_mult * _saved_gravity), 0)
					jump_vel += _player.get_wall_normal() * wall_push
					_player._jump_vel = jump_vel
					audio.play_snd_spatial(game.loadres("attention_jiggle"), _player.global_position, 6.0)
	
	elif _wall_riding:
		_player.gravity = _saved_gravity
		_wall_riding = false
	
