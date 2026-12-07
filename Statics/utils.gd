class_name Utils

static func seconds_to_string(time: float) -> String:
	var minutes: int = floori(time / 60.0)
	@warning_ignore("integer_division")
	var hours: int = minutes / 60
	minutes %= 60
	var seconds: int = int(time) % 60
	var o: String = ""
	if hours > 0:
		o += str(hours)
		o += ":"
		o += str(minutes).pad_zeros(2)
		o += ":"
	else:
		o += str(minutes)
		o += ":"
	o += str(seconds).pad_zeros(2)
	return o

static func get_starting_energy() -> float:
	var s: float = 30
	s += UpgradesManager.Load("ShipBattery")
	return s

static func get_max_energy() -> float:
	var s: float = get_starting_energy()
	s += 30.0 * UpgradesManager.Load("Overcharge")
	return s

static func get_starting_backup() -> float:
	var v: float = 0
	if UpgradesManager.Load("BackupShield"):
		v = 15
	else:
		v = 0
	return v

static func get_max_backup() -> float:
	var v: float = 0
	if UpgradesManager.Load("BackupShield"):
		v = 20
	else:
		v = 5
	return v

static func get_power_drain_ramp_time() -> float:
	var s: float = get_starting_energy()
	s += UpgradesManager.Load("Calibration") * 15.0
	s += UpgradesManager.Load("SolarPanel") * 3.0
	s += UpgradesManager.Load("RTG")
	return s
