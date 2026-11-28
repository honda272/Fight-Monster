extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	
	if "on_ladder" in body:
		body.on_ladder = true

func _on_body_exited(body):
	
	if "on_ladder" in body:
		body.on_ladder = false
		body.is_climbing = false
