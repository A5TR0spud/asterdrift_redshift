extends Panel
class_name Notification

@export var Duration: float = 3
var _timeLeft: float = 3

static var HydroponicTex := preload("uid://cuj3o7e7acbec")
static var FurnaceTex := preload("uid://cc5r121ta6sp3")
static var ComposterTex := preload("uid://d3co77d71fwlt")
static var RecyclerTex := preload("uid://c6ndxo4borumr")
static var SynthesizerTex := preload("uid://dij5wogx1t380")
static var UpcyclerTex := preload("uid://kv5qlp478v4p")
static var KilnTex := preload("uid://dv68arsrmso82")
static var ScrapperTex := preload("uid://81nu82cqlylw")
static var ForgeTex := preload("uid://cu8ms7ebsdoxm")
static var HephaestusTex := preload("uid://bv450k00ppwgd")
static var RTGTex := preload("uid://cn74d11hdi4on")
static var DemeterTex := preload("uid://y7v7rhgcoxgc")

enum Sources {
	HYDROPONIC,
	FURNACE,
	COMPOSTER,
	RECYCLER,
	SYNTHESIZER,
	UPCYCLER,
	KILN,
	SCRAPPER,
	FORGE,
	HEPHAESTUS,
	RTG,
	DEMETER,
}

func _ready():
	_reload()

func _reload():
	size.x = 1
	_timeLeft = Duration

func TurnSourceEnumToSprite(input: Sources) -> Texture2D:
	if input == Sources.HYDROPONIC:
		return HydroponicTex
	elif input == Sources.FURNACE:
		return FurnaceTex
	elif input == Sources.COMPOSTER:
		return ComposterTex
	elif input == Sources.SYNTHESIZER:
		return SynthesizerTex
	elif input == Sources.RECYCLER:
		return RecyclerTex
	elif input == Sources.UPCYCLER:
		return UpcyclerTex
	elif input == Sources.KILN:
		return KilnTex
	elif input == Sources.FORGE:
		return ForgeTex
	elif input == Sources.SCRAPPER:
		return ScrapperTex
	elif input == Sources.HEPHAESTUS:
		return HephaestusTex
	elif input == Sources.RTG:
		return RTGTex
	elif input == Sources.DEMETER:
		return DemeterTex
	return HydroponicTex
