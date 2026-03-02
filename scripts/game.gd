extends Node2D

@onready var bg = $"CenterContainer/ColorRect"
@onready var top_clues = $"CenterContainer/VBox/TopClues"
@onready var left_clues = $"CenterContainer/VBox/HBox/LeftClues"
@onready var grid:GridContainer = $"CenterContainer/VBox/HBox/GridContainer"
@onready var input_mode_toggle_button = $"CenterContainer/VBox/CheckButton"

const CELL_SIZE = 64
const GRID_SIZE = 10
var game_grid = []

const main_theme = preload("res://primary_theme.tres")
const fill_icon = preload("res://assets/icons/fill-icon.png")
const close_icon = preload("res://assets/icons/close-icon.png")

var input_mode:bool = true;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	init_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func init_game():
	input_mode_toggle_button.toggled.connect(_on_toggle_toggled)
	input_mode_toggle_button.button_pressed = true
	_populate_grid()
	
func _populate_grid():
	grid.columns = GRID_SIZE
	bg.custom_minimum_size = Vector2(CELL_SIZE * (GRID_SIZE + 3), CELL_SIZE * (GRID_SIZE + 3))
	top_clues.add_spacer(true)
	game_grid = []
	
	# Clues
	for i in range(GRID_SIZE):
		# Top Clues
		var vbox = VBoxContainer.new()
		vbox.custom_minimum_size = Vector2(CELL_SIZE, 2 * CELL_SIZE)
		vbox.alignment = BoxContainer.ALIGNMENT_END
		vbox.add_child(_create_clue_label(str(i*2)))
		top_clues.add_child(vbox)
		
		# Left Clues
		var hbox = HBoxContainer.new()
		hbox.custom_minimum_size = Vector2(2 * CELL_SIZE, CELL_SIZE)
		hbox.alignment = BoxContainer.ALIGNMENT_END
		hbox.add_child(_create_clue_label(str(i)))
		left_clues.add_child(hbox)

		# Game Grid
		var row = []
		for j in range(GRID_SIZE):
			row.append(_create_button(Vector2(i, j)))
		game_grid.append(row)
		
	for i in grid.get_child_count():
		var child = grid.get_child(i)
		var row = i / GRID_SIZE
		var col = i % GRID_SIZE
		var extra_y = (row / 5) * 5 # Add margin every nth row
		child.position = Vector2(col * CELL_SIZE, (row * CELL_SIZE) + extra_y)


func _create_clue_label(text: String):
	var lbl = Label.new()
	lbl.custom_minimum_size = Vector2(CELL_SIZE / 2 , CELL_SIZE / 2)
	lbl.text = text
	lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return lbl

func _create_button(position: Vector2):
	var button  = Button.new()
	button.theme = main_theme
	button.add_theme_font_size_override("default", CELL_SIZE / 2)
	button.custom_minimum_size = Vector2(CELL_SIZE, CELL_SIZE)
	button.size = Vector2(CELL_SIZE, CELL_SIZE)
	button.expand_icon = true
	
	
	button.pressed.connect(_on_button_pressed.bind(button, position))
	grid.add_child(button)
	return button
	
func _on_button_pressed(button: Button, position: Vector2):
	print(position)
	button.disabled = true
	
	if input_mode:
		button.icon = fill_icon
	else:
		button.icon = close_icon
	
func _on_toggle_toggled(state):
	input_mode = state
