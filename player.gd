extends CharacterBody2D

var velocidad = 100
var Fsalto = 200
var Fgravedad = 400

func _physics_process(_delta):
	velocity.y += Fgravedad*_delta

	if Input.is_action_pressed("Right"):
		velocity.x = velocidad
		
	elif Input.is_action_pressed("Left"):
		velocity.x = -velocidad
		
	else:
		velocity.x = 0
		
	if is_on_floor():
		if Input.is_action_just_pressed("Jump"):
			velocity.y = -Fsalto
	  
	
	move_and_slide()
	animaciones()

func _input(_event):
	if Input.is_action_just_pressed("atacar") and is_on_floor():
		set_physics_process(false)
		$AnimationPlayer.play("attack1")
		await $AnimationPlayer.animation_finished
		set_physics_process(true)




func animaciones():
	if velocity.x > 0:
		$Sprite2D.flip_h=false
		$AnimationPlayer.play("run")
		
	elif velocity.x < 0:
		$Sprite2D.flip_h=true
		$AnimationPlayer.play("run")
	else:
		$AnimationPlayer.play("idle1")
		
	if velocity.y < 0:
		$AnimationPlayer.play("jump")
		
	elif velocity.y > 0:
		$AnimationPlayer.play("fall")
		
func _on_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigosestaticos"):
		print("soy otro enemigo")
		#body.queue_free()
	
