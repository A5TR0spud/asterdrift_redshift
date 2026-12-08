extends Control

@export var energy_parent: Control
@export var energy_label: Label
@export var energy_bar: ProgressBar
@export var energy_backup: ProgressBar

@export var solar_status: Control
@export var solar_parent: Control
@export var charger_status: Control
@export var charger_parent: Control

@export var energy_drain_parent: Control
@export var energy_drain_label: Label

@export var backup_power_parent: Control
@export var backup_power_bar: ProgressBar

@export var time_spent_parent: Control
@export var time_spent_label: Label

func _ready():
	energy_parent.visible = UpgradesManager.Load("StatusMonitor") > 0
	energy_drain_parent.visible = UpgradesManager.Load("ResourceChangelog") > 0
	backup_power_parent.visible = UpgradesManager.Load("BackupShield") > 0
	energy_bar.max_value = Utils.get_starting_energy()
	backup_power_bar.max_value = Utils.get_starting_backup()
	solar_parent.visible = UpgradesManager.Load("SolarPanel") > 0
	_refresh.call_deferred()

func _refresh():
	energy_bar.value = RunHandler.TimeLeft
	solar_status.visible = RunHandler.solar_cell_active
	charger_status.visible = RunHandler.reverse_charge_active
	
	var toDisplay : String = String.num(RunHandler.TimeLeft, 1).pad_decimals(1)
	energy_label.text = toDisplay
	time_spent_label.text = Utils.seconds_to_string(RunHandler.TimeSpent)
	energy_drain_label.text = String.num(-RunHandler.power_drain, 1).pad_decimals(1)
	
	backup_power_bar.value = RunHandler.BackupBattery
	charger_parent.visible = RunHandler.BackupBattery > 0 and UpgradesManager.Load("ReverseCharger") > 0
	if RunHandler.BackupBattery <= 0:
		backup_power_bar.hide()

func _physics_process(_delta):
	_refresh()
