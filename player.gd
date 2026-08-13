extends CharacterBody2D

@export var speed: float = 300.0

func _physics_process(delta: float) -> void:
	# รับปุ่มกดซ้าย ขวา บน ล่าง
	var direction_x := Input.get_axis("ui_left", "ui_right")
	var direction_y := Input.get_axis("ui_up", "ui_down")
	
	velocity.x = direction_x * speed
	velocity.y = direction_y * speed
	
	move_and_slide()
	
	# จำกัดให้อยู่ภายในจอ (ประมาณ 1152 x 648)
	position.x = clamp(position.x, 20, 1132)
	position.y = clamp(position.y, 20, 628)
