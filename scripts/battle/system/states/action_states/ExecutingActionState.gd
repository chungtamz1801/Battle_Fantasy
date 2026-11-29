extends ActionState

class_name ExecutingActionState

var combat_engine: CombatEngine

func _init(r_combat_engine):
	self._id = ActionStateID.EXECUTING_ACTION
	combat_engine = r_combat_engine

func enter(context: BattleContext):
	print("enter exe")
	combat_engine.execute_commands()
	
func exit(context: BattleContext):
	pass
	
func update(context: BattleContext, delta):
	pass
