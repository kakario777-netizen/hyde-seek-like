extends Control
## 비 내리는 효과: 화면 위에 빗줄기를 그린다 (터치는 그대로 통과)

var drops: Array = []

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	for i in 150:
		drops.append(_drop(true))

func _drop(anywhere: bool) -> Array:
	var s: Vector2 = size if size.x > 10 else Vector2(720, 1280)
	var y: float = randf() * s.y if anywhere else randf_range(-120.0, -10.0)
	# [x, y, 속도, 길이, 진하기]
	return [randf_range(-0.05, 1.15) * s.x, y, randf_range(950.0, 1450.0), randf_range(22.0, 40.0), randf_range(0.18, 0.45)]

func _process(delta: float) -> void:
	var h: float = size.y if size.y > 10 else 1280.0
	for i in drops.size():
		var d: Array = drops[i]
		d[1] += d[2] * delta
		d[0] -= d[2] * delta * 0.16
		if d[1] - d[3] > h:
			drops[i] = _drop(false)
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.05, 0.07, 0.12, 0.12))
	for d in drops:
		var p := Vector2(d[0], d[1])
		draw_line(p, p + Vector2(d[3] * 0.16, -d[3]), Color(0.82, 0.88, 1.0, d[4]), 2.0, true)
