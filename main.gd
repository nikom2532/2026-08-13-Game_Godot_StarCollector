extends Node2D

@export var star_scene: PackedScene
var score: int = 0

@onready var score_label: Label = $UI/ScoreLabel

func _ready() -> void:
	spawn_star()

func score_point() -> void:
	score += 1
	score_label.text = "Score: " + str(score)
	spawn_star()

func spawn_star() -> void:
	if not star_scene:
		return
	var star = star_scene.instantiate() as Node2D
	# สุ่มตำแหน่งดาวให้อยู่ในขอบจอ (เว้นขอบ 80 พิกเซล)
	var random_x = randf_range(80, 1072)
	var random_y = randf_range(80, 568)
	star.position = Vector2(random_x, random_y)
	call_deferred("add_child", star)
