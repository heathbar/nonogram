extends Node2D

const CELL_SIZE = 48
const GRID_SIZE = 15

const grid_resource = preload("res://scenes/game_grid.tscn")
var grid_instance

@onready var root = $"VBoxContainer"
@onready var btn_clear = $"VBoxContainer/CenterContainer/HBoxContainer/clear"
@onready var btn_fill = $"VBoxContainer/CenterContainer/HBoxContainer/fill"
#
#@onready var top_clues = $"CenterContainer/VBox/TopClues"
#@onready var left_clues = $"CenterContainer/VBox/HBox/LeftClues"
#@onready var grid:GridContainer = $"CenterContainer/VBox/HBox/GridContainer"
#@onready var input_mode_toggle_button = $"CenterContainer/VBox/CheckButton"
#
#
#var input_mode:bool = true;
#
## Called when the node enters the scene tree for the first time.
func _ready() -> void:
	grid_instance = grid_resource.instantiate()
	root.add_child(grid_instance)
	#root.move_child(grid_instance, 0)
	grid_instance.init(GRID_SIZE, CELL_SIZE)

func _on_clear_toggled(toggled_on: bool) -> void:
	if toggled_on:
		btn_fill.button_pressed = !toggled_on
		grid_instance.toggle_input(false)


func _on_fill_toggled(toggled_on: bool) -> void:
	if toggled_on:
		btn_clear.button_pressed = !toggled_on
		grid_instance.toggle_input(true)
