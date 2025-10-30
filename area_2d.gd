extends Area2D

@onready var label: Label = $"../../InterfaceLayer/Label"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.visible=false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_Area2D_body_entered(body):
	if body.is_in_group("player"):  # أسهل من استخدام الاسم
		print("لقد فزت!")
		label.visible= true
		# أو: get_tree().change_scene("res://win_scene.tscn")
