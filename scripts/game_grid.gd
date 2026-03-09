extends CenterContainer

const BLOCK_SPACING = 1

const main_theme = preload("res://primary_theme.tres")
const fill_icon = preload("res://assets/icons/fill-icon.png")
const close_icon = preload("res://assets/icons/close-icon.png")

@onready var bg = $BackgroundColor
@onready var root_vbox = $VBoxContainer

var input_mode:bool = true
var CELL_SIZE = 0
var GRID_SIZE = 0

var is_dragging = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func init(grid_size, cell_size):
	GRID_SIZE = grid_size
	CELL_SIZE = cell_size
	
	bg.custom_minimum_size = Vector2(CELL_SIZE * (GRID_SIZE + 3)+24, CELL_SIZE * (GRID_SIZE + 3)+24)
	
	var hspacer = Control.new()
	hspacer.custom_minimum_size = Vector2(BLOCK_SPACING, 0)
	var vspacer = Control.new()
	vspacer.custom_minimum_size = Vector2(0, BLOCK_SPACING)
	
	#root_vbox.add_child(spacer.duplicate())
	root_vbox.add_theme_constant_override("separation", 2)
	
	# Top Clues
	var top_clues = HBoxContainer.new()
	top_clues.add_theme_constant_override("separation", 2)
	top_clues.add_child(hspacer.duplicate())

	var corner = ColorRect.new()
	corner.color = Color.WHITE
	corner.custom_minimum_size = Vector2(2 * CELL_SIZE, 2 * CELL_SIZE)
	
	top_clues.add_child(corner)
	
	root_vbox.add_child(top_clues)

	var sb = StyleBoxFlat.new()
	sb.bg_color = Color.WHITE	

	for col in range(GRID_SIZE):
		if col % 5 == 0:
			top_clues.add_child(hspacer.duplicate())

		var white_panel = Panel.new()
		white_panel.add_theme_stylebox_override("panel", sb)
		white_panel.custom_minimum_size = Vector2(CELL_SIZE, 2 * CELL_SIZE)
		
		var vbox = VBoxContainer.new()
		vbox.custom_minimum_size = Vector2(CELL_SIZE, 2 * CELL_SIZE)
		vbox.alignment = BoxContainer.ALIGNMENT_END
		vbox.add_child(_create_clue_label(str(col * 2)))
		
		if col % 4 == 0:
			vbox.add_child(_create_clue_label(str(6)))
			vbox.add_child(_create_clue_label(str(2)))
			
		vbox.add_child(vspacer.duplicate())
		
		white_panel.add_child(vbox)
		top_clues.add_child(white_panel)

	
	# Grid
	for row in range(GRID_SIZE):
		if row % 5 == 0:
			root_vbox.add_child(vspacer.duplicate())
			
		var row_box = HBoxContainer.new()
		row_box.add_theme_constant_override("separation", 2)
		row_box.add_child(hspacer.duplicate())

		# Left Clues
		var white_panel = Panel.new()
		white_panel.add_theme_stylebox_override("panel", sb)
		white_panel.custom_minimum_size = Vector2(2 * CELL_SIZE, CELL_SIZE)
		
		var left_clue = HBoxContainer.new()
		left_clue.custom_minimum_size = Vector2(2 * CELL_SIZE, CELL_SIZE)
		left_clue.alignment = BoxContainer.ALIGNMENT_END
		left_clue.add_child(_create_clue_label(str(row)))
		
		if row % 3 == 0:
			left_clue.add_child(_create_clue_label(str(1)))
			left_clue.add_child(_create_clue_label(str(4)))
			
		left_clue.add_child(hspacer.duplicate())
		
		white_panel.add_child(left_clue)
		row_box.add_child(white_panel)
		
		for col in range(GRID_SIZE):
			if col % 5 == 0:
				row_box.add_child(hspacer.duplicate())
			row_box.add_child(_create_button(Vector2(row, col)))
			#
			#if col % 5 == 0:
				#row_box.add_child(spacer)
		row_box.add_child(hspacer.duplicate())	
		root_vbox.add_child(row_box)
		
	root_vbox.add_child(vspacer.duplicate())
	root_vbox.gui_input.connect(_gui_input)



func _create_clue_label(text: String):
	var lbl = Label.new()
	lbl.custom_minimum_size = Vector2(CELL_SIZE / 4 * text.length() , CELL_SIZE / 4 * text.length())
	lbl.theme = main_theme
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
	button.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS
	#button.pressed.connect(_on_button_pressed.bind(button, position))
	#button.mouse_entered.connect(_on_button_mouse_entered.bind(button))
	#button.button_up.connect(_on_button_up.bind(button))
	#button.gui_input.connect(_on_button_gui_input.bind(button))
	
	return button

#func _on_button_pressed(button: Button, position: Vector2):
	#button.disabled = true
#
	#if input_mode:
		#button.icon = fill_icon
	#else:
		#button.icon = close_icon

#func _on_button_gui_input(event, button: Button):
	#if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		#if event.pressed:
			#is_dragging = true
			#button.disabled = true
#
			#if input_mode:
				#button.icon = fill_icon
			#else:
				#button.icon = close_icon


func _gui_input(event):
	# Stop painting when drag is released
	if event is InputEventScreenTouch or (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT):
		if event.pressed:
			print('is dragging')
			is_dragging = true
			_is_button_at_position(event.position)
		else:
			is_dragging = false
		
	if event is InputEventScreenDrag or (event is InputEventMouseMotion and is_dragging):
		_is_button_at_position(event.position)

#func _on_button_mouse_entered(button: Button):
	#if is_dragging:
		#button.disabled = true
		#if input_mode:
			#button.icon = fill_icon
		#else:
			#button.icon = close_icon

func _is_button_at_position(pos: Vector2):
	for hbox in root_vbox.get_children():
		for child in hbox.get_children():
			print(child)
			if child is Button:
				if not child.has_meta("was_dragged_over"):
					child.button_disabled = true
					child.set_meta("was_dragged_over", true)
				else:
					child.remove_meta("was_dragged_over")

func _input(event):
	if event is InputEventScreenTouch and not event.pressed:
		is_dragging = false
		for hbox in root_vbox:
			for child in hbox.get_children():
				if child is Button:
					child.remove_meta("was_dragged_over")
	
func toggle_input(state):
	input_mode = state
