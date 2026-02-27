extends CharacterBody2D

@export var walk_speed = 200
@export var gravity = 500.0
@export var jump_speed = -300
var has_double_jumped = false

@export var dash_speed = 1000      
@export var dash_duration = 0.2   
var double_tap_window = 250       

var is_dashing = false
var dash_timer = 0.0
var dash_direction = 0

var last_left_tap = 0
var last_right_tap = 0

var is_dash_jumping = false

@onready var anim = $AnimatedSprite2D 

func _physics_process(delta):
	if not is_dashing:
		velocity.y += delta * gravity
		
	if is_on_floor():
		has_double_jumped = false
		is_dash_jumping = false

	if Input.is_action_just_pressed('ui_up'):
		if is_dashing:
			is_dashing = false
			is_dash_jumping = true
			velocity.y = jump_speed
			velocity.x = dash_direction * dash_speed
		elif is_on_floor():
			velocity.y = jump_speed
		elif !has_double_jumped:
			velocity.y = jump_speed
			has_double_jumped = true

	if is_dashing:
		dash_timer -= delta
		velocity.y = 0 
		velocity.x = dash_direction * dash_speed
		
		if dash_timer <= 0:
			is_dashing = false 
	else:
		var current_time = Time.get_ticks_msec()
		
		if Input.is_action_just_pressed("ui_left"):
			if current_time - last_left_tap < double_tap_window:
				start_dash(-1) 
			last_left_tap = current_time
			
		if Input.is_action_just_pressed("ui_right"):
			if current_time - last_right_tap < double_tap_window:
				start_dash(1) 
			last_right_tap = current_time
			
		var active_speed = dash_speed if is_dash_jumping else walk_speed
		
		if Input.is_action_pressed("ui_left"):
			velocity.x = -active_speed
			anim.flip_h = true
		elif Input.is_action_pressed("ui_right"):
			velocity.x =  active_speed
			anim.flip_h = false
		else:
			velocity.x = 0
				
	if is_dashing:
		anim.play("dash")
	elif not is_on_floor():
		anim.play("jump")
	else:
		if velocity.x != 0:
			anim.play("walk")
		else:
			anim.play("idle")
			
	move_and_slide()

func start_dash(dir):
	is_dashing = true
	dash_timer = dash_duration
	dash_direction = dir
	
	if dir == -1:
		anim.flip_h = true
	else:
		anim.flip_h = false
