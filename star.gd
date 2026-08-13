extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		# แจ้ง Main scene ว่าเก็บดาวได้แล้ว
		var main = get_tree().root.get_node("Main")
		if main and main.has_method("score_point"):
			main.score_point()
		queue_free() # ลบดาวดวงนี้ทิ้ง
