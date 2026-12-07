extends Node3D

@export var rotation_speed: float = 0.005
@export var zoom_speed: float = 1.5
@export var min_zoom: float = 5.0
@export var max_zoom: float = 50.0

# variables for finger pinch zoom
@export var pinch_speed: float = 0.02

var active_touches: Dictionary ={}

@onready var camera: Camera3D = $Camera3D

### camera rotation
func rotate_camera(movement: Vector2) -> void:
	rotation.y -= movement.x * rotation_speed
	rotation.x -= movement.y* rotation_speed
	
	rotation.x = clamp(rotation.x,
		deg_to_rad(-89),
		deg_to_rad(89))
### zoom the camera, note that clamp is a built in gd script function you can add a letter to discribe the varibles clampi() int or clampf() for folat		
func zoom_camera(amount: float) -> void:
	camera.position.z = clampf(
	camera.position.z + amount,
	min_zoom,
	max_zoom
	)
	
## connect the mouse input
func _unhandled_input(event: InputEvent) -> void:
	# debug print(event)
	if event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
			## debug print(event.relative)
			rotate_camera(event.relative)
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_camera(-zoom_speed)
			
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_camera(zoom_speed)
	if event is InputEventScreenDrag:
		if not active_touches.has(event.index):
			return
		
		if active_touches.size() == 1:
			rotate_camera(event.relative)
			active_touches[event.index] = event.position
			
		elif active_touches.size() == 2:
			var positions = active_touches.values()
			var old_distance = positions[0].distance_to(position[1])
			
			active_touches[event.index] = event.position
			
			positions = active_touches.values()
			var new_distance = positions[0].distance_to(position[1])
			
			zoom_camera((old_distance - new_distance) * pinch_speed)
		
	if event is InputEventScreenTouch:
		if event.pressed:
			active_touches[event.index] = event.position
		else:
			active_touches.erase(event.index)
		
