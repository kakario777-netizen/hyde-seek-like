extends Control
## 배경 위에 얹는 움직임: 흩날리는 꽃잎과 단풍잎, 눈송이, 꽃씨, 일렁이는 등불, 물 위의 반짝임, 달무리, 별, 별똥별
## 좌표는 배경 그림(941×1672) 기준
## petals 꽃잎(tint 색, big 크기 배수) / leaves 단풍잎 / snow 눈송이 / fluff 꽃씨 — 그림 속에 그 나무나 눈이 있는 곳에만 넣는다
const PINK := Color(1.0, 0.74, 0.83, 0.95)    # 벚꽃·살구꽃
const WHITE := Color(1.0, 0.93, 0.95, 0.95)   # 매화
const FX := {
	"dogyeol_valley": {"petals": 52, "tint": Color(1.0, 0.62, 0.84, 0.95), "big": 2.0},
	"spring_path": {"petals": 34, "tint": PINK, "big": 1.7}, "grave": {"petals": 36, "tint": WHITE, "big": 1.8},
	"donhwamun": {"petals": 26, "tint": PINK, "big": 1.7}, "podocheong": {"petals": 20, "tint": WHITE, "big": 1.7},
	"jangteo_autumn": {"leaves": 12}, "holland_autumn": {"leaves": 14, "elm": true}, "holland_night": {"leaves": 10, "elm": true, "dim": Color(0.5, 0.48, 0.62)}, "holland_tulip_town": {"petals": 18, "tint": WHITE, "big": 1.6}, "stream_day": {"leaves": 16}, "new_home": {"leaves": 14}, "sungnyemun": {"petals": 20, "tint": PINK, "big": 1.6}, "holland_port": {"petals": 20, "tint": WHITE, "big": 1.6},
	"island_grave": {"petals": 13, "tint": Color(0.88, 0.2, 0.22, 0.95), "big": 2.0},
	"dutch_grave": {"petals": 24, "tint": Color(0.93, 0.72, 0.98, 0.92), "big": 1.3},
	"holland_winter": {"snow": 95}, "holland_winter_road": {"snow": 95}, "flash_carried": {"snow": 70, "tint": Color(1.0, 0.97, 0.9)},
	"family": {"leaves": 20, "faces": [[215, 330, 115], [350, 310, 105], [700, 510, 125], [495, 960, 110]]},
	"family_dogyeol": {"leaves": 20, "faces": [[210, 330, 120], [350, 245, 105], [720, 540, 125]]},
	"holland_spring_hill": {"fluff": 24}, "holland_summer_hill": {"fluff": 26}, "dutch_father_house": {"fluff": 16},
	"wedding": {"leaves": 26, "faces": [[297, 415, 125], [695, 499, 125]]},
	"wedding_dogyeol": {"leaves": 26, "faces": [[293, 396, 125], [704, 499, 125]]},
	"mill_moon": {"petals": 44, "wind": 0.13, "moon": [680, 313, 235], "lamps": [[115, 715, 150], [118, 913, 95], [302, 897, 95], [515, 897, 95], [713, 897, 95], [942, 908, 95], [773, 1007, 75], [861, 647, 120], [405, 808, 45]],
		"water": [407, 798, 689, 923], "stars": [[683, 58], [455, 321], [882, 3], [479, 266], [421, 239], [278, 353], [913, 84], [896, 100], [738, 29], [328, 332], [856, 122], [646, 148], [582, 132], [938, 166], [876, 18], [824, 12], [798, 70], [796, 157], [724, 148], [550, 152], [540, 178], [522, 230], [514, 204], [373, 273], [936, 106], [826, 133], [785, 46], [779, 115], [763, 116], [760, 131], [717, 89], [609, 201], [578, 230], [390, 357], [940, 153], [934, 1], [926, 141], [873, 108], [866, 42], [824, 60], [816, 88], [802, 5], [788, 93], [776, 51], [667, 130]],
		"meteor": [860, 60, -330, 190]},
}
const PETAL := [Vector2(-1.0, 0.0), Vector2(-0.55, -0.42), Vector2(0.1, -0.62), Vector2(0.7, -0.5), Vector2(1.0, -0.2), Vector2(0.78, 0.0), Vector2(1.0, 0.2), Vector2(0.7, 0.5), Vector2(0.1, 0.62), Vector2(-0.55, 0.42)]
const LEAF := preload("res://assets/ui/leaf_maple.png")
const LEAF_ELM := preload("res://assets/ui/leaf_elm.png")   # 화란 운하 옆 느릅나무 잎
const LEAF_COLORS := [Color(1, 1, 1), Color(1, 0.86, 0.8), Color(0.92, 0.78, 0.76), Color(1, 1.1, 0.9)]
const IMG := Vector2(941, 1672)
var cfg: Dictionary = {}
var t := 0.0
var petals: Array = []
var sparks: Array = []
var leaves: Array = []
var snow: Array = []
var fluff: Array = []
var glow: GradientTexture2D
static var keep := {}   # 배경별로 날리던 자리를 기억: 대사가 넘어가 창이 새로 떠도 꽃잎이 튀지 않고 이어진다

var fx_name := ""
func setup(name: String) -> void:
	fx_name = name
	cfg = FX.get(name, {})
	visible = not cfg.is_empty()
	set_process(visible)
	petals = []; sparks = []; leaves = []; snow = []; fluff = []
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
	if keep.has(name):
		var kp: Dictionary = keep[name]
		petals = kp["petals"]; sparks = kp["sparks"]; leaves = kp["leaves"]; snow = kp["snow"]; fluff = kp["fluff"]; t = kp["t"]
		return
	keep[name] = {"petals": petals, "sparks": sparks, "leaves": leaves, "snow": snow, "fluff": fluff, "t": 0.0}
	for i in int(cfg.get("snow", 0)):
		var far := randf()   # 0 멀리(작고 느림) ~ 1 가까이(크고 빠름)
		snow.append({"x": randf_range(-0.1, 1.1), "y": randf(), "v": lerpf(0.05, 0.13, far), "s": lerpf(2.2, 6.4, far * far), "a": lerpf(0.55, 0.95, far), "p": randf() * TAU, "w": randf_range(0.5, 1.3)})
	for i in int(cfg.get("fluff", 0)):
		fluff.append({"x": randf(), "y": randf(), "v": randf_range(0.02, 0.05), "s": randf_range(10.0, 18.0), "p": randf() * TAU, "w": randf_range(0.5, 1.1)})
	for i in int(cfg.get("petals", 0)):
		petals.append({"x": randf(), "y": randf(), "v": randf_range(0.035, 0.075), "s": randf_range(5.0, 11.0) * (1.0 + 0.7 * randf() if cfg.has("wind") else 1.0), "p": randf() * TAU, "w": randf_range(0.7, 1.5)})
	if cfg.has("leaves"):
		for i in int(cfg["leaves"]):
			leaves.append({"x": randf(), "y": randf(), "v": randf_range(0.05, 0.1), "s": randf_range(19.0, 36.0), "p": randf() * TAU, "w": randf_range(0.6, 1.3), "c": LEAF_COLORS[randi() % LEAF_COLORS.size()] * cfg.get("dim", Color.WHITE)})
	if cfg.has("water"):
		var w: Array = cfg["water"]
		for i in 46:
			sparks.append({"at": Vector2(randf_range(w[0], w[2]), randf_range(w[1], w[3])), "p": randf() * TAU, "f": randf_range(0.8, 2.2), "l": randf_range(8.0, 26.0)})

func _process(d: float) -> void:
	if keep.has(fx_name):   # 맵 위에 같은 배경의 대화창이 겹쳐 떠도 한 번만 움직인다 (두 배로 빨라지지 않게)
		var kf: Dictionary = keep[fx_name]
		if kf.get("f", -1) == Engine.get_process_frames():
			t = kf["t"]; queue_redraw()
			return
		kf["f"] = Engine.get_process_frames()
	t += d
	var wind: float = cfg.get("wind", 0.0)
	for q in petals:
		if wind > 0.0:
			# 꽃바람: 왼쪽 아래 과수원에서 난간 위로 떠올랐다가 흩날린다. 바람이 세졌다 약해졌다 한다
			var gust: float = 0.55 + 0.45 * sin(t * 0.7) + 0.2 * sin(t * 1.9 + 1.0)
			q["x"] += wind * gust * (0.6 + 12.0 * q["v"]) * d
			q["y"] += (q["v"] * (1.1 - gust) + 0.05 * sin(t * q["w"] * 1.3 + q["p"])) * d
			if q["x"] > 1.05:
				q["x"] = -0.05; q["y"] = randf_range(0.0, 0.85)
		else:
			q["y"] += q["v"] * d
			q["x"] += (0.018 + 0.03 * sin(t * q["w"] + q["p"])) * d
		if q["y"] > 1.03:
			q["y"] = -0.03; q["x"] = randf_range(-0.1, 1.0)
	for q in leaves:
		# 좌우로 크게 흔들리며 내려온다. 나무가 왼쪽 위에 있어 오른쪽 아래로 흐른다
		q["y"] += q["v"] * (0.8 + 0.35 * sin(t * 2.0 * q["w"] + q["p"])) * d
		q["x"] += (0.03 + 0.07 * cos(t * q["w"] + q["p"])) * d
		if q["y"] > 1.04 or q["x"] > 1.08:
			q["y"] = -0.04; q["x"] = randf_range(-0.25, 0.95)
	for q in snow:
		q["y"] += q["v"] * d
		q["x"] += (-0.012 + 0.02 * sin(t * q["w"] + q["p"])) * d
		if q["y"] > 1.02:
			q["y"] = -0.02; q["x"] = randf_range(-0.05, 1.1)
	for q in fluff:   # 꽃씨: 바람에 실려 옆으로 떠가며 오르내린다
		q["x"] += q["v"] * (1.0 + 0.4 * sin(t * 0.6)) * d
		q["y"] += (0.006 + 0.03 * sin(t * q["w"] + q["p"])) * d
		if q["x"] > 1.04:
			q["x"] = -0.04; q["y"] = randf_range(0.05, 0.95)
	if keep.has(fx_name):
		keep[fx_name]["t"] = t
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
	if cfg.has("moon"):
		var m: Array = cfg["moon"]
		var mr: float = m[2] * k * (1.0 + 0.05 * sin(t * 0.8))
		draw_texture_rect(glow, Rect2(o + Vector2(m[0], m[1]) * k - Vector2(mr, mr), Vector2(mr, mr) * 2), false, Color(1, 1, 1, 0.5 + 0.14 * sin(t * 0.8)))
	for st in cfg.get("stars", []):
		var tw: float = maxf(0.0, sin(t * (0.9 + fmod(st[0] * 0.37, 1.4)) + st[1]))
		if tw > 0.1:
			var sc: Vector2 = o + Vector2(st[0], st[1]) * k
			var sl: float = (7.0 + fmod(st[0] * 1.7, 7.0)) * k
			draw_texture_rect(glow, Rect2(sc - Vector2(sl, sl), Vector2(sl, sl) * 2), false, Color(1.0, 1.15, 1.6, 1.0 * tw))
			draw_circle(sc, sl * 0.17, Color(1.0, 0.98, 0.92, tw))
	if cfg.has("meteor"):
		# 8초에 한 번 별똥별
		var u: float = fmod(t + 5.0, 8.0) / 0.9
		if u < 1.0:
			var mt: Array = cfg["meteor"]
			var a0 := Vector2(mt[0], mt[1])
			var dir := Vector2(mt[2], mt[3])
			for i in 14:
				var u1: float = maxf(0.0, u - i * 0.022)
				var u2: float = maxf(0.0, u - (i + 1) * 0.022)
				draw_line(o + (a0 + dir * u1) * k, o + (a0 + dir * u2) * k, Color(1.0, 0.97, 0.88, (1.0 - i / 14.0) * sin(u * PI)), (3.4 - i * 0.2) * k, true)
	for s in sparks:
		var a: float = maxf(0.0, sin(t * s["f"] + s["p"]))
		if a > 0.05:
			var c: Vector2 = o + s["at"] * k
			draw_line(c - Vector2(s["l"] * k * 0.5, 0), c + Vector2(s["l"] * k * 0.5, 0), Color(1.0, 0.88, 0.68, 0.42 * a * a), 2.0 * k)
	for q in petals:
		var c2 := Vector2(q["x"] * size.x, q["y"] * size.y)
		var turn: float = sin(t * 2.0 * q["w"] + q["p"])
		# 얇은 꽃잎: 끝이 살짝 갈라진 갸름한 모양이 바람에 뒤집히며 가늘어진다
		draw_set_transform(c2, t * q["w"] + q["p"], Vector2(1.0, 0.16 + 0.44 * absf(turn)) * q["s"] * size.x / 1080.0 * 1.25 * cfg.get("big", 1.0))
		var pc: Color = cfg.get("tint", Color(1.0, 0.85, 0.88, 0.8))
		draw_colored_polygon(PETAL, pc.darkened(0.1) if turn < 0.0 else pc)   # 뒤집힌 면은 살짝 어둡게
	for q in leaves:
		var flip: float = cos(t * 1.7 * q["w"] + q["p"])
		var sq: float = signf(flip) * maxf(0.22, absf(flip)) if flip != 0.0 else 0.22
		var ls: float = q["s"] * size.x / 1080.0 * (1.05 if cfg.get("elm", false) else 1.35)
		draw_set_transform(Vector2(q["x"] * size.x, q["y"] * size.y), 0.9 * sin(t * q["w"] + q["p"]) + q["p"], Vector2(sq, 1.0) * ls)
		var lc: Color = q["c"]
		for fc in cfg.get("faces", []):   # 얼굴 위에서는 흐려져 가리지 않게
			var dist: float = (Vector2(q["x"] * size.x, q["y"] * size.y) - o).distance_to(Vector2(fc[0], fc[1]) * k) / k
			lc.a = minf(lc.a, clampf((dist - fc[2]) / 50.0, 0.0, 1.0))
		draw_texture_rect(LEAF_ELM if cfg.get("elm", false) else LEAF, Rect2(-1, -1, 2, 2), false, lc.darkened(0.14) if flip < 0.0 else lc)
	draw_set_transform(Vector2.ZERO)
	var sc2: Color = cfg.get("tint", Color(1, 1, 1))
	for q in snow:
		var sp := Vector2(q["x"] * size.x, q["y"] * size.y)
		var sr: float = q["s"] * size.x / 1080.0 * 1.3
		draw_circle(sp, sr * 1.7, Color(sc2, q["a"] * 0.22))   # 가장자리가 부드럽게 번지는 눈송이
		draw_circle(sp, sr, Color(sc2, q["a"]))
	for q in fluff:
		var fp := Vector2(q["x"] * size.x, q["y"] * size.y)
		var fr: float = q["s"] * size.x / 1080.0 * 1.3
		var ang: float = 0.5 * sin(t * q["w"] + q["p"])
		var stem := Vector2(0, fr * 1.5).rotated(ang)
		draw_line(fp, fp + stem, Color(1, 1, 0.95, 0.75), 1.4, true)
		for j in 7:   # 부채꼴로 펼친 갓털
			draw_line(fp, fp + Vector2(0, -fr).rotated(ang + (j - 3) * 0.36), Color(1, 1, 1, 0.8), 1.2, true)
		draw_circle(fp + stem, fr * 0.13, Color(0.55, 0.42, 0.28, 0.9))
