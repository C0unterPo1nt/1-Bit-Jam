extends Control

signal start_game_pressed

@onready var start_game_button: Button = $TabContainer/Home/ButtonContainer/StartGameButton
@onready var credits_button: Button = $TabContainer/Home/ButtonContainer/CreditsButton
@onready var settings_button: Button = $TabContainer/Home/ButtonContainer/SettingsButton
@onready var tab_container: TabContainer = $TabContainer
@onready var credits_back_button: Button = $TabContainer/Credits/ButtonContainer/BackButton
@onready var settings_back_button: Button = $TabContainer/Settings/ButtonContainer/BackButton
@onready var dismiss_intro_popup: Button = $TabContainer/PreGameScreen/StartButton


func _ready() -> void:
	tab_container.current_tab = 3
	start_game_button.pressed.connect(start_game)
	credits_button.pressed.connect(switch_to_credits)
	settings_button.pressed.connect(switch_to_settings)
	credits_back_button.pressed.connect(switch_to_home)
	settings_back_button.pressed.connect(switch_to_home)
	dismiss_intro_popup.pressed.connect(switch_to_home)


func switch_to_home():
	tab_container.current_tab = 0


func switch_to_credits():
	tab_container.current_tab = 1


func switch_to_settings():
	tab_container.current_tab = 2


func start_game():
	start_game_pressed.emit()
