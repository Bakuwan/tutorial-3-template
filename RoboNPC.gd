extends Node2D

@onready var anim = $AnimatedSprite2D
@onready var npc_audio = $AudioStreamPlayer2D

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		anim.play("happy")
		get_tree().call_group("main_bgm", "stop")
		npc_audio.play()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		anim.play("idle") 
		npc_audio.stop()
		get_tree().call_group("main_bgm", "play")
