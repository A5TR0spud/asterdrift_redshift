extends ProgressBar

func _ready():
	if UpgradesManager.Load("StatusMonitor") < 1:
		hide()
		return
	show()
	$VBoxContainer/EnergyDrainLabel.visible = UpgradesManager.Load("ResourceChangelog") > 0
