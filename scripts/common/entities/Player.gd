extends CharacterBody2D

class_name Player
var player_name: String
var avatar: Avatar
var team: Team
var appearance: Sprite2D
#var hit_box: CollisionShape2D

func _init(p_player_name: String,avatar_id: String):
	player_name = p_player_name
	avatar = AvatarFactory.create_avatar(avatar_id)
	avatar.Current_HP = avatar.HP
	avatar.Current_AP = avatar.AP
	avatar.Current_MP = avatar.MP
	set_up_collision()
	appearance = load_sprite_by_id(p_player_name,avatar_id)
	add_child(appearance)
	
func set_current_HP(hp: int):
	avatar.Current_HP = hp
	if avatar.Current_HP <= 0:
		queue_free()

func set_up_collision():
	var hit_box = CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 35.0
	collision_layer = 1
	collision_mask = 0
	hit_box.shape = circle
	add_child(hit_box)

static func load_sprite_by_id(player_name:String,avatar_id: String) -> Sprite2D:
	var sprite = Sprite2D.new()
	var sprite_path := "spr_main_%s_idle" % avatar_id
	if(player_name.contains("Enemy")):
		sprite_path = "spr_enemy_%s_idle" % avatar_id
	sprite.texture = load("res://sprites/avatars/%s/%s.png" % [sprite_path,sprite_path+"_0"])
	sprite.scale = Vector2(2,2)
	return sprite
