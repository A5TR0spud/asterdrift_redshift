extends GridContainer
class_name CoreAssemblerClass

const INITIAL_TIME_PER_CORE: float = 180.0

var _timeLeft: float = INITIAL_TIME_PER_CORE

@onready var core_asm_parent: Control = $CoreASM
@onready var core_asm_max: Label = $CoreASM/Max
@onready var core_asm_left: Label = $CoreASM/Timeleft
@onready var core_up_parent: Control = $CoreUpcycle
@onready var core_up_max: Label = $CoreUpcycle/Max
@onready var core_up_left: Label = $CoreUpcycle/Timeleft

func _ready():
	_reload()

func _reload():
	core_asm_parent.visible = UpgradesManager.Load("CoreAssembler") > 0
	_timeLeft = DataManager.Load("coreAssemblyTimeLeft", GetTimePerCore())
	MaterialsManager.Load()
	if _timeLeft > GetTimePerCore():
		_timeLeft = GetTimePerCore()
	if _timeLeft <= 0.0:
		var t: float = absf(_timeLeft)
		var amt: int = int(t / GetTimePerCore()) + 1
		MaterialsManager.Mats.Components += amt
		_timeLeft += GetTimePerCore() * amt
	#while _timeLeft <= 0.0:
	#	_timeLeft += GetTimePerCore()
	#	MaterialsManager.Mats.Components += 1
	DataManager.Save("coreAssemblyTimeLeft", _timeLeft)
	MaterialsManager.Save()
	core_asm_max.text = Utils.seconds_to_string(GetTimePerCore())
	core_asm_left.text = Utils.seconds_to_string(_timeLeft)
	
	core_up_parent.visible = UpgradesManager.Load("Upcycler") > 0
	core_up_max.text = str(get_upcycles_per_core())
	core_up_left.text = str(get_upcycles_per_core() - int(DataManager.Load("UpcyclerCount", 0)))

static func GetTimePerCore() -> float:
	var x: float = INITIAL_TIME_PER_CORE
	x -= 30.0 * UpgradesManager.Load("SwiftAssembly")
	if UpgradesManager.Load("CoreForge") > 0:
		x *= 0.75
	return x

static func get_upcycles_per_core() -> int:
	return 200
