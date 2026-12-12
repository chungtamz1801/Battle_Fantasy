@abstract
class_name TargetingStrategy

var target_mode: int #may be will be deleted
var is_valid: bool = true
var target_result: Variant
var targeting_temp_area: Area2D
var targeting_object: Player
#var actor: Player
var position: Vector2

func _init(p_target_mode: int):
	_init_targeting_area()
	target_mode = p_target_mode

func update(mouse_position: Vector2):
	targeting_temp_area.position = mouse_position

@abstract
func draw_area(canvas: Node2D)
	
func is_redraw_required()->bool:
	return false

@abstract
func _set_target_result()
	
@abstract
func _is_valid()

func get_target() -> Variant:
	return self.target_result
	
func _on_area_entered(object: Node2D) -> void:
	var flag = TargetMode.POSITION
	if not target_mode == TargetMode.POSITION:
		if object is Player:
			print(object.player_name)
			if object.team.team_type == Team.TeamType.MAIN:
				flag = TargetMode.ALLY
			elif object.team.team_type == Team.TeamType.ENEMY:
				flag = TargetMode.ENEMY
	is_valid = (target_mode == flag || target_mode == TargetMode.NONE)
	if is_valid:
		targeting_object = object

func _on_area_exited(body: Node2D) -> void:
	is_valid = (target_mode == TargetMode.POSITION || target_mode == TargetMode.NONE)
	targeting_object = null
	
func _init_targeting_area():
	targeting_temp_area = Area2D.new()
	targeting_temp_area.collision_layer = 10
	targeting_temp_area.collision_mask = 1
	targeting_temp_area.monitoring = true
	targeting_temp_area.monitorable = false
	
	var collision_shape = CollisionShape2D.new()

	var circle := CircleShape2D.new()
	circle.radius = 10

	collision_shape.shape = circle
	targeting_temp_area.add_child(collision_shape)
	targeting_temp_area.body_entered.connect(_on_area_entered)
	targeting_temp_area.body_exited.connect(_on_area_exited)
	
func convert_target_into_position() -> Vector2:
	return target_result as Vector2
	
func convert_target_into_player() -> Player:
	return target_result as Player
	
#ko kế thừa
func submit() -> bool:
	if not _is_valid():
		return false
	_set_target_result()
	return true

func ai_submit(p_target: Variant):
	target_result = p_target

#ko kế thừa
func on_exit():
	targeting_temp_area.queue_free()

#func _on_set_actor():
	#pass
#
#func set_actor(r_actor: Player):
	#if r_actor != null:
		#actor = r_actor
		#position = actor.global_position
		#_on_set_actor()
	#else:
		#push_error("Target is actor null")
