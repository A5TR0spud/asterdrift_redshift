class_name Utils

static func seconds_to_string(time: float) -> String:
	var minutes: int = floori(time / 60.0)
	var seconds: int = int(time) % 60
	var o: String = ""
	o += str(minutes)
	o += ":"
	o += str(seconds).pad_zeros(2)
	return o
