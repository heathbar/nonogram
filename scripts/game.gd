extends Node2D

const CELL_SIZE = 48
const GRID_SIZE = 15

const grid_resource = preload("res://scenes/game_grid.tscn")

@onready var root = $"VBoxContainer"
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
	var grid_instance = grid_resource.instantiate()
	root.add_child(grid_instance)
	#root.move_child(grid_instance, 0)
	grid_instance.init(GRID_SIZE, CELL_SIZE)
