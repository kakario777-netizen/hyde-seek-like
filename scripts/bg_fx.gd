extends Control
## 배경 위에 얹는 움직임: 흩날리는 꽃잎, 숨 쉬듯 일렁이는 등불, 물 위의 반짝임
## 좌표는 배경 그림(941×1672) 기준
const FX := {
	"canal_landing": {"petals": 26, "lamps": [[120, 388, 120], [860, 472, 105], [85, 1132, 170], [571, 925, 125]], "water": [90, 850, 860, 1190]},
}
const IMG := Vector2(941, 1672)
var cfg: Dictionary = {}
var t := 0.0
var petals: Array = []
var sparks: Array = []
var glow: GradientTexture2D

func setup(name: String) -> void:
	cfg = FX.get(name, {})
	visible = not cfg.is_empty()
	set_process(visible)
	petals.clear(); sparks.clear()
	if not visible:
		queue_redraw()
		return
	if glow == null:
		var g := Gradient.new()
		g.offsets = PackedFloat32Array([0.0, 0.35, 1.0])
		g.colors = PackedColorArray([Color(1, 0.86, 0.55, 0.55), Color(1, 0.7, 0.35, 0.18), Color(1, 0.6, 0.25, 0.0)])
		glow = GradientTexture2D.new()
		glow.gradient = g; glow.fill = GradientTexture2D.FILL_RADIAL
		glow.fill_from = Vector2(0.5, 0.5); glow.fill_to = Vector2(1.0, 0.5)
		glow.width = 128; glow.height = 128
	for i in int(cfg.get("petals", 0)):
		petals.append({"x": randf(), "y": randf(), "v": randf_range(0.035, 0.075), "s": randf_range(5.0, 11.0), "p": randf() * TAU, "w": randf_range(0.7, 1.5)})
	if cfg.has("water"):
		var w: Array = cfg["water"]
		for i in 46:
			sparks.append({"at": Vector2(randf_range(w[0], w[2]), randf_range(w[1], w[3])), "p": randf() * TAU, "f": randf_range(0.8, 2.2), "l": randf_range(8.0, 26.0)})

func _process(d: float) -> void:
	t += d
	for q in petals:
		q["y"] += q["v"] * d
		q["x"] += (0.018 + 0.03 * sin(t * q["w"] + q["p"])) * d
		if q["y"] > 1.03:
			q["y"] = -0.03; q["x"] = randf_range(-0.1, 1.0)
	queue_redraw()

func _draw() -> void:
	if cfg.is_empty():
		return
	var k: float = maxf(size.x / IMG.x, size.y / IMG.y)
	var o: Vector2 = (size - IMG * k) / 2.0
	for l in cfg.get("lamps", []):
		var b: float = 0.72 + 0.16 * sin(t * 2.3 + l[0]) + 0.10 * sin(t * 5.1 + l[1])
		var r: float = l[2] * k * (0.95 + 0.06 * sin(t * 1.7 + l[0]))
		draw_texture_rect(glow, Rect2(o + Vector2(l[0], l[1]) * k - Vector2(r, r), Vector2(r, r) * 2), false, Color(1, 1, 1, b))
	for s in sparks:
		var a: float = maxf(0.0, sin(t * s["f"] + s["p"]))
		if a > 0.05:
			var c: Vector2 = o + s["at"] * k
			draw_line(c - Vector2(s["l"] * k * 0.5, 0), c + Vector2(s["l"] * k * 0.5, 0), Color(1.0, 0.88, 0.68, 0.42 * a * a), 2.0 * k)
	for q in petals:
		var c2 := Vector2(q["x"] * size.x, q["y"] * size.y)
		var turn: float = sin(t * 2.0 * q["w"] + q["p"])
		draw_set_transform(c2, t * q["w"] + q["p"], Vector2(1.0, 0.35 + 0.5 * absf(turn)) * q["s"] * size.x / 1080.0 * 1.25)
		draw_circle(Vector2.ZERO, 1.0, Color(1.0, 0.87, 0.89, 0.88))
		draw_circle(Vector2(0.55, 0.0), 0.62, Color(1.0, 0.76, 0.81, 0.75))
	draw_set_transform(Vector2.ZERO)
