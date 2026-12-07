extends GridContainer
class_name CoreAssemblerClass

const INITIAL_TIME_PER_CORE: float = 180.0

var _timeLeft: float = INITIAL_TIME_PER_CORE

@onready var max_label: Label = $Max
@onready var time_label: Label = $Timeleft

func _ready():
	_reload()

func _seconds_to_string(time: float) -> String:
	var minutes: int = floori(time / 60.0)
	var seconds: int = int(time) % 60
	var o: String = ""
	o += str(minutes)
	o += ":"
	o += str(seconds).pad_zeros(2)
	return o

func _reload():
	visible = UpgradesManager.Load("CoreAssembler") > 0
	_timeLeft = DataManager.Load("coreAssemblyTimeLeft", GetTimePerCore())
	MaterialsManager.Load()
	if _timeLeft > GetTimePerCore():
		_timeLeft = GetTimePerCore()
	while _timeLeft <= 0.0:
		_timeLeft += GetTimePerCore()
		MaterialsManager.Mats.Components += 1
	DataManager.Save("coreAssemblyTimeLeft", _timeLeft)
	MaterialsManager.Save()
	max_label.text = _seconds_to_string(GetTimePerCore())
	time_label.text = _seconds_to_string(_timeLeft)

static func GetTimePerCore() -> float:
	var x: float = INITIAL_TIME_PER_CORE
	x -= 30.0 * UpgradesManager.Load("SwiftAssembly")
	if UpgradesManager.Load("CoreForge") > 0:
		x *= 0.75
	return x
