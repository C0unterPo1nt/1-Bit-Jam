extends Control

signal start_game_pressed

@onready var start_game_button: Button = $TabContainer/Home/ButtonContainer/StartGameButton
@onready var credits_button: Button = $TabContainer/Home/ButtonContainer/CreditsButton
@onready var tab_container: TabContainer = $TabContainer
@onready var back_button: Button = $TabContainer/Credits/ButtonContainer/BackButton


func _ready() -> void:
	start_game_button.pressed.connect(start_game)
	credits_button.pressed.connect(switch_to_credits)
	back_button.pressed.connect(switch_to_home)


func switch_to_home():
	tab_container.current_tab = 0


func switch_to_credits():
	tab_container.current_tab = 1


func start_game():
	start_game_pressed.emit()
