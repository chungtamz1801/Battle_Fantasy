extends CharacterBody2D

class_name Player

var player_name: String
var avatar: Avatar
var team: Team
var appearance: Sprite2D
var is_fainted: bool = false
var status_list: Dictionary[int,Array] = {}
#var hit_box: CollisionShape2D

var context: BattleContext

func _init(p_player_name: String,avatar_id: String):
	player_name = p_player_name
	avatar = AvatarFactory.create_avatar(avatar_id)
	avatar.Current_HP = avatar.HP
	avatar.Current_AP = avatar.AP
	avatar.Current_MP = avatar.MP
	_setup_collision()
	_setup_status_list()
	_setup_name_label()
	appearance = load_sprite_by_id(p_player_name,avatar_id)
	add_child(appearance)
	
func set_context(r_context: BattleContext):
	context = r_context
	
func set_current_HP(hp: int):
	avatar.Current_HP = hp
	if avatar.Current_HP <= 0:
		is_fainted = true
		visible = not is_fainted
	if is_fainted:
		log_message("%s is fainted" % player_name)
		if team.check_defeated():
			context.check_battle_end()
	else:
		log_message("HP of %s: %d" % [player_name,avatar.Current_HP])

func _setup_collision():
	var hit_box = CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 35.0
	collision_layer = 1
	collision_mask = 0
	hit_box.shape = circle
	add_child(hit_box)
	
#func trigger_status_on_start_turn():
	#_process_status(StatusType.ON_TURN_START, true)
	#_process_status(StatusType.ON_APPLY, false)

#func _setup_hover_area():
	#input_pickable = true
#
	#mouse_entered.connect(
		#func(): context.player_mouse_hovered.emit(self))
#
	#mouse_exited.connect(
		#func(): context.player_mouse_exited.emit())

func add_status(status: Status) -> bool:
	var list = status_list[status.status_type]
	for s in list:
		if s.id == status.id:
			s.duration += status.duration
			log_message("Applied on %s %s for %d turns" % [player_name, status.id, s.duration])
			return true
	status.set_target(self)
	list.append(status)
	log_message("Applied on %s %s for %d turns" % [player_name, status.id, status.duration])
	if status.status_type == StatusType.ON_APPLY:
		status.trigger()
	return false
	
func log_message(message: String):
	context.log_controller.add_log(message)

func _setup_status_list():
	for i in range(0,StatusType.count):
		status_list[i] = []
		
func process_status(status_type: int, trigger: bool):
	var statuses = status_list[status_type]

	for status in statuses.duplicate():
		if trigger:
			status.trigger()
		else:
			if status.reduce_duration():
				status.on_remove()
				statuses.erase(status)

func _setup_name_label():
	var name_label := Label.new()
	name_label.text = player_name
	name_label.position = Vector2(-28,-56)
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(name_label)

static func load_sprite_by_id(player_name:String,avatar_id: String) -> Sprite2D:
	var sprite = Sprite2D.new()
	var sprite_path := "spr_main_%s_idle" % avatar_id
	if(player_name.contains("Enemy")):
		sprite_path = "spr_enemy_%s_idle" % avatar_id
	sprite.texture = load("res://sprites/avatars/%s/%s.png" % [sprite_path,sprite_path+"_0"])
	sprite.scale = Vector2(2,2)
	return sprite
