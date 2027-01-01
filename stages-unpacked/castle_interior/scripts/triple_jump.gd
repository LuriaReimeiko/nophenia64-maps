extends Node3D
# note: make sure if using a stat modifier,
# that this current script has a higher
# priority than the stat modifier
# this file is also 64 lines long :thumb:
@export_range(0.0, 1.0, 0.01, "suffix:seconds") var chain_window: float = 0.2
@export var double_height: float = 1.4
@export var triple_height: float = 2.0
@export var wag_speed: float = 1.8

var _player: player
var _normal_height: float
var _normal_wag: float
var _jump_count: int = 0
var _ground_time: float = 0.0
var _last_jump_y: float = 0.0
var _wag_modified: bool = false

func _process(delta: float) -> void:
	for child in game.active_stage.get_children():
		if not child is player: continue
		_player = child
		_normal_height = _player._jump_height
		_wag_modified = false
		set_process(false)
		return

func _physics_process(delta: float) -> void:
	if not is_instance_valid(_player): return
	
	var jump_y: float = _player._jump_vel.y
	if jump_y > 0.0 and jump_y > _last_jump_y:
		_on_jump()
		_ground_time = 0.0
	elif _player.is_on_floor():
		_ground_time += delta
		if _ground_time > chain_window: _reset_chain()
	elif _ground_time > 0.0: _reset_chain()
	_last_jump_y = jump_y

func _on_jump() -> void:
	_restore_wag()
	_jump_count += 1
	
	match _jump_count:
		1: _player._jump_height = double_height
		2: _player._jump_height = triple_height
		_:
			_normal_wag = _player._puppy_excitement_value
			_player._puppy_excitement_value = wag_speed
			_wag_modified = true
			_player._jump_height = _normal_height
			_jump_count = 0

func _reset_chain() -> void:
	if _jump_count == 0 and not _wag_modified: return
	_restore_wag()
	_jump_count = 0
	_player._jump_height = _normal_height

func _restore_wag() -> void:
	if _wag_modified:
		_player._puppy_excitement_value = _normal_wag
		_wag_modified = false
