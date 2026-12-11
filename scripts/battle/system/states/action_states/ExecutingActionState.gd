extends ActionState

class_name ExecutingActionState

var combat_resolver: CombatResolver

func _init(r_combat_resolver):
	self._id = ActionStateID.EXECUTING_ACTION
	combat_resolver = r_combat_resolver

func enter(context: BattleContext):
	combat_resolver.resolve()
	
func exit(context: BattleContext):
	pass
	
func update(context: BattleContext, delta):
	pass
