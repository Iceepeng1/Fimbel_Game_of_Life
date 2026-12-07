extends Node3D
### variables to create the grid 
@export var grid_size: Vector3i = Vector3i(10, 10, 10)
@export var cell_spacing: float = 1.0
@export_range(0.0, 1.0) var initial_density: float = 0.2

### Variables for the birth and survivial rules
@export var birth_rules: Array[int] = [5]
@export var survival_rules: Array[int] = [4,5]

### Dictionary for cell colours to implement color survival rules.
const CELL_COLORS = {
	# Primary colours
	CellColor.RED: Color("#FF0000"),
	CellColor.YELLOW: Color("#FFFF00"),
	CellColor.BLUE: Color("#0000FF"),

	# Secondary colours
	CellColor.ORANGE: Color("c95002ff"),
	CellColor.GREEN: Color("#008000"),
	CellColor.PURPLE: Color("#800080"),

	# Tertiary colours
	CellColor.RED_ORANGE: Color("ff430fff"),
	CellColor.YELLOW_ORANGE: Color("f1782cff"),
	CellColor.YELLOW_GREEN: Color("#80BF00"),
	CellColor.BLUE_GREEN: Color("#008080"),
	CellColor.BLUE_PURPLE: Color("#4000BF"),
	CellColor.RED_PURPLE: Color("#BF0040"),

	# Additional colours
	CellColor.BROWN: Color("#79502F"),
	CellColor.BLACK: Color("#000000"),
	CellColor.WHITE: Color("#FFFFFF"),
	CellColor.PINK: Color("#FF80BF")
}

### Visual rules for shapes
enum CellType {CUBE, SPHERE, PYRAMID, CYLINDER, RANDOM}
enum CellColor {
	BLUE,
	RED,
	YELLOW,
	GREEN,
	PURPLE,
	ORANGE,
	RED_ORANGE,
	YELLOW_ORANGE,
	YELLOW_GREEN,
	BLUE_GREEN,
	BLUE_PURPLE,
	RED_PURPLE,
	BROWN,
	BLACK,
	WHITE,
	PINK,
	RANDOM
}

## choose the shape and color
@export var selected_shape: CellType = CellType.CUBE
@export var selected_color: CellColor = CellColor.BLUE


### Varibles for building cells and keeping them in the dictionary
var living_cells: Dictionary = {}
var generation: int = 0

### Add the cell
const CELL_SCENE = preload("res://scenes/cell.tscn")
# Called when the node enters the scene tree for the first time.

### shared visual resouces
var cube_mesh: BoxMesh = BoxMesh.new()
var sphere_mesh = SphereMesh.new()
var pyramid_mesh: CylinderMesh = CylinderMesh.new()
var cylinder_mesh:CylinderMesh = CylinderMesh.new()

var cell_material: Dictionary = {}

### material dictionary


@onready var cells_container: Node3D = $Cells 
### let the labe update with the game for generation
@onready var generation_label: Label = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/GenerationLabel
### Population update label
@onready var population_label: Label = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/PopulationLabel

### populate the UI drop downs for color and shapes for cells

@onready var shape_option: OptionButton = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/ShapeOption
@onready var color_option: OptionButton = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/ColorOption

### Connect settings sliders for population and speed

@onready var density_label: Label = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/DensityLabel

@onready var density_slider: HSlider = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/DensitySlider

@onready var speed_label: Label = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/SpeedLabel

@onready var speed_slider: HSlider = $CanvasLayer/UI/PanelContainer/MarginContainer/VBoxContainer/SpeedSlider

func _ready() -> void:
	setup_meshes()
	setup_materials()
	### set up UI options
	setup_options()
	setup_sliders()
	randomise_grid()
	## debug: print("living cells: ", living_cells.size())
	display_grid()
	## debug: print("Neighbour count: ", count_neighbours(Vector3i(5, 5, 5)))
	### testing
	### advance_generation()
	### print("generation: ", generation)
	###print("New population: ", living_cells.size())
	## moved to button $SimulationTimer.start()

# Called every frame. 'delta' is the elapsed time since the previous frame.
## deleted processfunction because was not being used
	
func randomise_grid() -> void:
	living_cells.clear()
	
	for x in range(grid_size.x):
		for y in range(grid_size.y):
			for z in range(grid_size.z):
				var coordinate = Vector3i(x,y,z)
				
				if randf() < initial_density:
					living_cells[coordinate] = create_cell_data()
					
		

func setup_meshes() -> void:
	var mesh_size = cell_spacing * 0.85
	
	cube_mesh.size = Vector3.ONE * mesh_size
	
	sphere_mesh.radius = mesh_size/2
	sphere_mesh.height = mesh_size
	
	pyramid_mesh.top_radius = 0.0
	pyramid_mesh.bottom_radius = mesh_size / 2
	pyramid_mesh.height = mesh_size
	pyramid_mesh.radial_segments = 4
	
	cylinder_mesh.top_radius = mesh_size / 2
	cylinder_mesh.bottom_radius = mesh_size / 2
	cylinder_mesh.height = mesh_size
	
	
func get_cell_mesh(cell_type :int) -> Mesh:
	match cell_type:
		CellType.CUBE:
			return cube_mesh
		CellType.SPHERE:
			return sphere_mesh
		CellType.PYRAMID:
			return pyramid_mesh
		CellType.CYLINDER:
			return cylinder_mesh
		_:
			return cube_mesh
func display_grid() -> void:
	clear_visual_grid()
	
	var offset = (Vector3(grid_size) - Vector3.ONE) * cell_spacing / 2.0
	
	for coordinate in living_cells:
		var cell_data = living_cells[coordinate]
		var cell = CELL_SCENE.instantiate()
		
		cells_container.add_child(cell)
		
		cell.position = Vector3(coordinate) * cell_spacing - offset
		cell.set_appearance(
			get_cell_mesh(cell_data["type"]),
			cell_material[cell_data["color"]]
		)
	update_label()
### create the Moore Neighbourhood by using three plains to find neighbours
func count_neighbours(coordinate: Vector3i) -> int:
	var count: int = 0
	
	for x in range (-1,2):
		for y in range (-1, 2):
			for z in range (-1,2):
				if x == 0 and y == 0 and z == 0:
					continue
				var neighbour = coordinate + Vector3i(x, y, z)
				
				if living_cells.has(neighbour):
					count += 1
	return count 	
	
### Evaluate neighbors to spawn next set of cells
func advance_generation() -> void:
	var next_generation: Dictionary = {}
	
	for x in range(grid_size.x):
		for y in range(grid_size.y):
			for z in range(grid_size.z):
				var coordinate = Vector3i(x, y, z)
				var neighbours = count_neighbours(coordinate)
				
				if living_cells.has(coordinate):
					if neighbours in survival_rules:
						next_generation[coordinate] = living_cells[coordinate]
						
				else:
					if neighbours in birth_rules:
						next_generation[coordinate] = create_cell_data()
						
	living_cells = next_generation
	generation += 1
func clear_visual_grid() -> void:
	for cell in cells_container.get_children():
		cells_container.remove_child(cell)
		cell.queue_free()


func _on_simulation_timer_timeout() -> void:
	advance_generation()
	display_grid()
	print("Generation: ", generation,
	" Population: ", living_cells.size())
	
### color and shape options for the shapes

func create_cell_data() -> Dictionary:
	var shape: int = selected_shape
	var color: int = selected_color
	
	if selected_shape == CellType.RANDOM:
		shape = randi_range(0, CellType.RANDOM - 1)
		
	if selected_color == CellColor.RANDOM:
		color = randi_range(0, CellColor.RANDOM -1)
		
	return {
		"type": shape,
		"color": color
	}
	
### set colors
func setup_materials() -> void:
	for color in CELL_COLORS:
		var material = StandardMaterial3D.new()
		material.albedo_color = CELL_COLORS[color]
		cell_material[color] = material
	


func _on_start_button_pressed() -> void:
	$SimulationTimer.start()


func _on_pause_button_pressed() -> void:
	$SimulationTimer.stop()
	



func _on_step_button_pressed() -> void:
	$SimulationTimer.stop()
	advance_generation()
	display_grid()


func _on_reset_button_pressed() -> void:
	$SimulationTimer.stop()
	generation = 0
	randomise_grid()
	display_grid()

## Fucntions for labels
func update_label() -> void:
	generation_label.text = "Generation: " + str(generation)
	population_label.text = "Population: " + str(living_cells.size())
	
### Function to populate the choices in color and shape for cells drop downs

func setup_options() -> void:
	shape_option.clear()
	color_option.clear()
	
	for shape in CellType.keys():
		shape_option.add_item(shape.capitalize(), CellType[shape])
		
	for color in CellColor.keys():
		color_option.add_item(color.capitalize(), CellColor[color])
		
	shape_option.select(shape_option.get_item_index(selected_shape))
	color_option.select(color_option.get_item_index(selected_color))


func _on_shape_option_item_selected(index: int) -> void:
	selected_shape = shape_option.get_item_id(index) as CellType


func _on_color_option_item_selected(index: int) -> void:
	selected_color = color_option.get_item_id(index) as CellColor


func _on_density_slider_value_changed(value: float) -> void:
	initial_density = value
	density_label.text = "Initial Density: " + str(roundi(value * 100)) + "%"


func _on_speed_slider_value_changed(value: float) -> void:
	$SimulationTimer.wait_time = 1.0 /value
	speed_label.text = "Speed: " + str(value) + " gen/s"
	
### make the sliders work in the actual game

func setup_sliders() -> void:
	density_slider.set_value_no_signal(initial_density)
	speed_slider.set_value_no_signal(1.0 / $SimulationTimer.wait_time)
	
	density_label.text = "Initial Density: " + str(roundi(initial_density * 100)) + "%"
	speed_label.text = "Speed: " + str(speed_slider.value) + " gen/s"
