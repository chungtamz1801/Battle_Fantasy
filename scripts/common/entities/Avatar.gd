extends RefCounted

class_name Avatar
var Name: String
var HP: int
var Current_HP: int
var ATK: int
var DEF: int
var MAG: int
var RES: int
var SPD: int
var MP: int
var Current_MP: int
var MRG: int
var CRIT: int
var Actions: Array[ActionData]
var Skills: Array[SkillData]
var Passives: Array[StringName]

var AP: int
var Current_AP: int
var Move_Budget: int

func get_action_by_id(id: StringName) -> ActionData:
	for action in Actions:
		if action.id == id:
			return action
	return null 
