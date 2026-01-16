extends StaticBody3D
@onready var obstaclecoll_area: Area3D = $obstaclecoll_area

func _ready() -> void:
	obstaclecoll_area.body_entered.connect(on_body_entered)

func on_body_entered(body):
	if body is Player:
		body.death()
