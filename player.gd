extends CharacterBody2D

@export var walk_speed = 120.0
@export var climb_speed = 150.0
@export var gravity = 980.0
@export var max_health = 200

var current_health = 200
var is_attacking = false
var is_dead = false

@onready var anim = get_node_or_null("AnimatedSprite2D")
@onready var attack_area = get_node_or_null("AttackArea")
@onready var health_bar = get_node_or_null("PlayerHealthBar")

func _ready():
	add_to_group("player")
	current_health = max_health
	if health_bar != null:
		health_bar.max_value = max_health
		health_bar.value = current_health

func _physics_process(delta):
	if is_dead or anim == null:
		return

	var vertical_dir = 0
	if Input.is_physical_key_pressed(KEY_UP) or Input.is_physical_key_pressed(KEY_W):
		vertical_dir = -1
	elif Input.is_physical_key_pressed(KEY_DOWN) or Input.is_physical_key_pressed(KEY_S):
		vertical_dir = 1

	var touching_ladder = false
	var ladder_node = get_parent().get_node_or_null("Ladder")
	if ladder_node != null and ladder_node.overlaps_body(self):
		touching_ladder = true

	if touching_ladder and vertical_dir != 0:
		velocity.y = vertical_dir * climb_speed
	elif touching_ladder and vertical_dir == 0 and not is_on_floor():
		velocity.y = 0
	else:
		if not is_on_floor():
			velocity.y += gravity * delta
		elif velocity.y > 0:
			velocity.y = 0

	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * walk_speed
	move_and_slide()
	
	for child in get_parent().get_children():
		if child != self and ("health" in child.name.to_lower() or "pickup" in child.name.to_lower()):
			if abs(child.position.x - position.x) < 120 and abs(child.position.y - position.y) < 160:
				current_health = min(current_health + 100, max_health)
				if health_bar != null:
					health_bar.value = current_health
				child.queue_free()
		
		
		elif child != self and "win" in child.name.to_lower():
			if abs(child.position.x - position.x) < 120 and abs(child.position.y - position.y) < 160:
				get_tree().change_scene_to_file("res://win_scence.tscn")
		

	
	for child in get_parent().get_children():
		if child != self and ("health" in child.name.to_lower() or "pickup" in child.name.to_lower()):
			if abs(child.position.x - position.x) < 120 and abs(child.position.y - position.y) < 160:
				current_health = min(current_health + 100, max_health)
				if health_bar != null:
					health_bar.value = current_health
				child.queue_free()

	if direction > 0:
		anim.flip_h = false
		if attack_area != null:
			attack_area.scale.x = 1
	elif direction < 0:
		anim.flip_h = true
		if attack_area != null:
			attack_area.scale.x = -1

	if not is_attacking:
		if direction != 0 or (touching_ladder and vertical_dir != 0):
			anim.play("walk")
		else:
			anim.play("default")

	if not is_attacking:
		if Input.is_action_just_pressed("ui_accept"):
			perform_attack("attack", 25)
		elif Input.is_physical_key_pressed(KEY_V):
			perform_attack("attack_2", 40)
		elif Input.is_physical_key_pressed(KEY_B):
			perform_attack("attack_3", 60)

func perform_attack(anim_name: String, dmg: int):
	is_attacking = true
	if anim.sprite_frames.has_animation(anim_name):
		anim.sprite_frames.set_animation_loop(anim_name, false)
		anim.play(anim_name)

	var facing = -1 if anim.flip_h else 1
	for node in get_tree().root.find_children("*", "CharacterBody2D", true, false):
		if node != self and node.has_method("take_damage"):
			var diff_x = node.global_position.x - global_position.x
			var diff_y = abs(node.global_position.y - global_position.y)
			if diff_y < 150 and abs(diff_x) <= 90 and (diff_x * facing >= -20):
				node.take_damage(dmg)

	await get_tree().create_timer(0.35).timeout
	is_attacking = false

func take_damage(amount: int):
	if is_dead:
		return
	current_health -= amount
	if health_bar != null:
		health_bar.value = current_health
		
	modulate = Color(1, 0.3, 0.3)
	await get_tree().create_timer(0.1).timeout
	modulate = Color(1, 1, 1)
	
	if current_health <= 0:
		is_dead = true
		if anim.sprite_frames.has_animation("dead"):
			anim.sprite_frames.set_animation_loop("dead", false)
			anim.play("dead")
	if current_health <= 0:
		is_dead = true
		if anim.sprite_frames.has_animation("dead"):
			anim.play("dead")
			await get_tree().create_timer(3.0).timeout
			get_tree().change_scene_to_file("res://dead_button.tscn")

func _on_tree_exited() -> void:
	
	pass 
