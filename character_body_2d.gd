extends CharacterBody2D

@export var max_health = 100
@export var attack_damage = 30 
@export var walk_speed = 65.0
@export var gravity = 980.0
@export var patrol_distance = 120.0
@export var attack_range = 55.0 

var current_health = 100
var is_dead = false
var is_attacking = false
var start_x = 0.0
var direction = 1
var player_node = null

@onready var anim = get_node_or_null("AnimatedSprite2D")
@onready var health_bar = get_node_or_null("HealthBar")

func _ready():
	start_x = global_position.x
	current_health = max_health
	if health_bar != null:
		health_bar.max_value = max_health
		health_bar.value = current_health
	add_to_group("enemies")

func _physics_process(delta):
	if is_dead or anim == null:
		return

	if not is_on_floor():
		velocity.y += gravity * delta

	if is_attacking:
		velocity.x = 0
		move_and_slide()
		return

	
	if player_node == null:
		for node in get_tree().root.find_children("*", "CharacterBody2D", true, false):
			if "player" in node.name.to_lower():
				player_node = node
				break

	if player_node != null and not player_node.get("is_dead"):
		var dist_x = abs(player_node.global_position.x - global_position.x)
		var dist_y = abs(player_node.global_position.y - global_position.y)

		
		if dist_y < 70 and dist_x <= attack_range:
			direction = 1 if player_node.global_position.x > global_position.x else -1
			anim.flip_h = (direction < 0)
			attack_player(player_node)
			return

		
		if dist_y < 70 and dist_x < 280:
			direction = 1 if player_node.global_position.x > global_position.x else -1
			velocity.x = direction * (walk_speed * 1.4)
			move_and_slide()
			anim.flip_h = (direction < 0)
			if anim.sprite_frames.has_animation("walk"):
				anim.play("walk")
			return

	
	velocity.x = direction * walk_speed
	move_and_slide()

	if global_position.x > start_x + patrol_distance:
		direction = -1
	elif global_position.x < start_x - patrol_distance:
		direction = 1

	anim.flip_h = (direction < 0)
	if anim.sprite_frames.has_animation("walk"):
		anim.play("walk")

func attack_player(player):
	is_attacking = true
	if anim.sprite_frames.has_animation("attack"):
		anim.sprite_frames.set_animation_loop("attack", false)
		anim.play("attack")

	
	await get_tree().create_timer(0.3).timeout

	
	if not is_dead and player != null:
		var dist_x = abs(player.global_position.x - global_position.x)
		var dist_y = abs(player.global_position.y - global_position.y)
		if dist_y < 70 and dist_x <= attack_range + 25 and player.has_method("take_damage"):
			player.take_damage(attack_damage)

	
	await get_tree().create_timer(0.7).timeout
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
		die()

func die():
	is_dead = true
	if health_bar != null:
		health_bar.visible = false
	if anim != null and anim.sprite_frames.has_animation("dead"):
		anim.sprite_frames.set_animation_loop("dead", false)
		anim.play("dead")
		await anim.animation_finished
	queue_free()
