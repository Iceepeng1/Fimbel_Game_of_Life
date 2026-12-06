extends Node3D

@onready var cell_mesh: MeshInstance3D = $CellMesh

func set_appearance(shape: Mesh, material: Material) -> void:
	cell_mesh.mesh = shape 
	cell_mesh.material_override = material 
