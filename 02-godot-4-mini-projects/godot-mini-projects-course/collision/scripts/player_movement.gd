extends RigidBody3D


@export var move_speed: float = 10.0

@onready var player_mesh: MeshInstance3D = %PlayerMesh

var red_surface = StandardMaterial3D.new()


func _ready() -> void:
	red_surface.albedo_color = Color("ff0000")

func _physics_process(delta: float) -> void:
	if Input.is_physical_key_pressed(KEY_LEFT):
		apply_force(Vector3.LEFT * move_speed)

	if Input.is_physical_key_pressed(KEY_RIGHT):
		apply_force(Vector3.RIGHT * move_speed)



func _on_body_entered(body: Node) -> void:
	print("Bateu")
	print(body.name)
	if body.is_in_group("Tree"):

		player_mesh.set_surface_override_material(0, red_surface)
		player_mesh.set_surface_override_material(1, red_surface)

		await get_tree().create_timer(2.0).timeout

		player_mesh.set_surface_override_material(0, null)
		player_mesh.set_surface_override_material(1, null)

		get_tree().reload_current_scene.call_deferred()
