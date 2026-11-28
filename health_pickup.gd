extends Node2D

@export var heal_amount = 100
@export var pickup_range = 100.0

func _physics_process(_delta):
	for node in get_tree().root.find_children("*", "CharacterBody2D", true, false):
		if node.get("max_health") != null and node.get("walk_speed") != null:
			if global_position.distance_to(node.global_position) <= pickup_range:
				node.current_health = min(node.current_health + heal_amount, node.max_health)
				if node.get("health_bar") != null:
					node.health_bar.value = node.current_health
				queue_free()
				return


func _on_body_entered(body: Node2D) -> void:
	
	if body.has_method("take_damage") and not body.is_in_group("enemies"):
		body.current_health = min(body.current_health + 100, body.max_health)
		if body.health_bar != null:
			body.health_bar.value = body.current_health
		queue_free()
	pass 
