extends Control
## 배경 위에 얹는 움직임: 흩날리는 꽃잎과 단풍잎, 눈송이, 꽃씨, 일렁이는 등불, 물 위의 반짝임, 달무리, 별, 별똥별
## 좌표는 배경 그림(941×1672) 기준
## petals 꽃잎(tint 색, big 크기 배수) / leaves 단풍잎 / snow 눈송이 / fluff 꽃씨 — 그림 속에 그 나무나 눈이 있는 곳에만 넣는다
const PINK := Color(1.0, 0.74, 0.83, 0.95)    # 벚꽃·살구꽃
const WHITE := Color(1.0, 0.93, 0.95, 0.95)   # 매화
const FX := {
	# ── 특별한 날: 장면 내내 날린다 (떠나는 날, 돌아온 날, 묘, 혼례, 가족, 달밤, 회상)
	"dogyeol_valley": {"petals": 52, "tint": Color(1.0, 0.62, 0.84, 0.95), "big": 2.0},
	"grave": {"petals": 36, "tint": WHITE, "big": 1.8}, "sungnyemun": {"petals": 20, "tint": PINK, "big": 1.6},
	"holland_port": {"petals": 20, "tint": WHITE, "big": 1.6}, "stream_day": {"leaves": 16}, "new_home": {"leaves": 14},
	"island_grave": {"petals": 13, "tint": Color(0.88, 0.2, 0.22, 0.95), "big": 2.0},
	"dutch_grave": {"petals": 24, "tint": Color(0.93, 0.72, 0.98, 0.92), "big": 1.3},
	"flash_carried": {"snow": 70, "tint": Color(1.0, 0.97, 0.9)},
	"family": {"leaves": 20, "faces": [[215, 330, 115], [350, 310, 105], [700, 510, 125], [495, 960, 110]]},
	"family_dogyeol": {"leaves": 20, "faces": [[210, 330, 120], [350, 245, 105], [720, 540, 125]]},
	"wedding": {"leaves": 26, "faces": [[297, 415, 125], [695, 499, 125]]},
	"wedding_dogyeol": {"leaves": 26, "faces": [[293, 396, 125], [704, 499, 125]]},
	"mill_moon": {"petals": 44, "wind": 0.13, "moon": [680, 313, 235], "lamps": [[115, 715, 150], [118, 913, 95], [302, 897, 95], [515, 897, 95], [713, 897, 95], [942, 908, 95], [773, 1007, 75], [861, 647, 120], [405, 808, 45]],
		"water": [407, 798, 689, 923], "stars": [[683, 58], [455, 321], [882, 3], [479, 266], [421, 239], [278, 353], [913, 84], [896, 100], [738, 29], [328, 332], [856, 122], [646, 148], [582, 132], [938, 166], [876, 18], [824, 12], [798, 70], [796, 157], [724, 148], [550, 152], [540, 178], [522, 230], [514, 204], [373, 273], [936, 106], [826, 133], [785, 46], [779, 115], [763, 116], [760, 131], [717, 89], [609, 201], [578, 230], [390, 357], [940, 153], [934, 1], [926, 141], [873, 108], [866, 42], [824, 60], [816, 88], [802, 5], [788, 93], [776, 51], [667, 130]],
		"meteor": [860, 60, -330, 190]},
	# ── 가끔: gust [부는 초, 쉬는 초]. 새·곤충이 나오는 곳에는 꽃잎·낙엽·씨앗을 함께 넣지 않는다
	"spring_path": {"petals": 24, "tint": PINK, "big": 1.7, "gust": [8, 22]},
	"donhwamun": {"petals": 18, "tint": PINK, "big": 1.7, "gust": [7, 24]}, "podocheong": {"petals": 16, "tint": WHITE, "big": 1.7, "gust": [7, 24]},
	"holland_tulip_town": {"petals": 16, "tint": WHITE, "big": 1.6, "gust": [7, 24]},
	"jangteo_autumn": {"leaves": 12, "gust": [8, 18]}, "holland_autumn": {"leaves": 12, "elm": true, "gust": [8, 20]},
	"holland_night": {"leaves": 9, "elm": true, "dim": Color(0.5, 0.48, 0.62), "gust": [8, 20]},
	"holland_winter": {"snow": 80, "gust": [16, 12]}, "holland_winter_road": {"snow": 80, "gust": [16, 12]},
	"holland_spring_hill": {"fluff": 12, "gust": [8, 18]}, "holland_summer_hill": {"fluff": 10, "gust": [7, 20]}, "mountain_spring": {"fluff": 10, "gust": [7, 20]},
	"mountain": {"bfly": 1}, "palace_yard": {"swallow": 2}, "donhwamun_summer": {"swallow": 2},
	"jiri_night": {"firefly": 12}, "jeongryeo": {"dragonfly": 2}, "holland_coast": {"geese": 7}, "gunsan_port": {"gull": 2},
	# ── 배경과 상관없이 골라 쓰는 것: 대사의 "fx" 키나 MAP_FX에서 부른다 (none 은 일부러 비움)
	"petal": {"petals": 18, "tint": PINK, "big": 1.6, "gust": [8, 20]}, "petal_night": {"petals": 16, "tint": Color(0.74, 0.7, 0.86, 0.9), "big": 1.5, "gust": [9, 18]},
	"seed": {"fluff": 10, "gust": [7, 20]}, "elm": {"leaves": 10, "elm": true, "gust": [8, 20]}, "first_snow": {"snow": 46}, "holland_first_snow": {"snow": 46},
	"butterfly": {"bfly": 1}, "firefly": {"firefly": 12}, "dragonfly": {"dragonfly": 2}, "swallow": {"swallow": 2}, "gull": {"gull": 2}, "geese": {"geese": 7},
	"sea_stars": {"stars": [[455, 300], [505, 345], [560, 312], [480, 420], [612, 395], [655, 350], [522, 470], [700, 425], [735, 332], [590, 455], [440, 372], [560, 390], [765, 470], [640, 500], [490, 520], [715, 385], [545, 545]], "meteor": [775, 335, -215, 105]},
	"window_snow": {"win": [[752, 247, 905, 506]]}, "seohwi_note": {"win": [[456, 268, 733, 430], [812, 268, 905, 460]]},
	"none": {},
}
## 효과가 나오는 맵: 전체의 절반쯤 (맵 id → FX 이름). 맵에는 눈·낙엽·꽃잎·꽃씨처럼 흩날리는 것만 넣는다 (새·곤충은 대화와 전투에서만)
## 이야기 속 계절: 1~3장 초여름 / 4장 장마와 한여름 / 5장 처음 두 맵은 늦여름, 의녀 시험부터 이른 봄 / 6장 늦봄, 산마루부터 이듬해 봄
## 8장 늦가을 → 첫눈 → 한겨울 → (이웃 마을) 여름 / 9장 봄, 무악재는 늦여름, 마지막 혼례 길은 가을
const MAP_FX := {
	"s1_0": "seed", "s1_2": "seed", "s2_1": "seed", "s3_h": "seed",
	"s5_e": "petal", "s5_1": "petal", "s5_2": "petal", "s5_n": "petal", "s5_3": "petal_night", "s5_t": "petal",
	"s6_f": "seed", "s6_2": "petal", "s6_p": "seed",
	"s7_1": "elm", "s7_r": "holland_night", "s7_s": "holland_night", "s7_2": "elm", "s7_m": "first_snow", "s7_3": "holland_winter_road", "s7_v": "holland_summer_hill",
	"s9_f": "seed", "s9_h": "holland_tulip_town", "s9_t": "holland_tulip_town", "h_port": "holland_tulip_town", "s9_g": "petal", "s9_k": "petal", "s9_b": "petal_night", "s9_w": "petal_night", "s9_d": "seed", "s9_m": "petal",
	"s10_ferry": "seed", "s9_1": "jangteo_autumn",
}
## 그 맵에서 싸울 때 새·곤충이 지나가는 곳 (계절에 맞춰). 여기 없으면 맵에서 날리던 것이 싸움에도 그대로 이어진다
const BATTLE_FX := {
	"s1_0": "butterfly", "s1_1": "swallow", "s2_3": "firefly", "s3_1": "firefly", "s3_3": "firefly",
	"s4_h": "butterfly", "s4_2": "gull", "s4_p": "butterfly", "s4_3": "dragonfly", "s5_0": "dragonfly", "s5_g": "swallow",
	"s5_1": "butterfly", "s5_t": "swallow", "s6_f": "swallow", "s6_p": "butterfly", "s7_c": "geese", "s7_v": "butterfly",
	"h_port": "gull", "s9_k": "swallow", "s9_d": "butterfly", "s10_isle": "gull", "s9_j": "dragonfly",
}
const LIVING := ["bfly", "firefly", "dragonfly", "swallow", "gull", "geese"]   # 살아 움직이는 것: 맵에는 넣지 않는다
const PETAL := [Vector2(-1.0, 0.0), Vector2(-0.55, -0.42), Vector2(0.1, -0.62), Vector2(0.7, -0.5), Vector2(1.0, -0.2), Vector2(0.78, 0.0), Vector2(1.0, 0.2), Vector2(0.7, 0.5), Vector2(0.1, 0.62), Vector2(-0.55, 0.42)]
const LEAF := preload("res://assets/ui/leaf_maple.png")
const LEAF_ELM := preload("res://assets/ui/leaf_elm.png")   # 화란 운하 옆 느릅나무 잎
const FLY_BUTTER := [preload("res://assets/ui/fly_butter_w.png"), preload("res://assets/ui/fly_butter_y.png")]
const FLY_DRAGON := preload("res://assets/ui/fly_dragon.png")
const FLY_SEED := preload("res://assets/ui/fly_seed.png")
const FLY_SWALLOW := [preload("res://assets/ui/fly_swallow0.png"), preload("res://assets/ui/fly_swallow1.png"), preload("res://assets/ui/fly_swallow2.png")]
const FLY_GOOSE := [preload("res://assets/ui/fly_goose0.png"), preload("res://assets/ui/fly_goose1.png"), preload("res://assets/ui/fly_goose2.png")]
const FLY_GULL := [preload("res://assets/ui/fly_gull0.png"), preload("res://assets/ui/fly_gull1.png")]
const BEAT := [0, 1, 2, 1]   # 날갯짓: 위 → 옆 → 아래 → 옆
const LEAF_COLORS := [Color(1, 1, 1), Color(1, 0.86, 0.8), Color(0.92, 0.78, 0.76), Color(1, 1.1, 0.9)]
const IMG := Vector2(941, 1672)
var cfg: Dictionary = {}
var t := 0.0
var petals: Array = []
var sparks: Array = []
var leaves: Array = []
var snow: Array = []
var fluff: Array = []
var flies: Array = []
var win: Array = []   # 창밖에 내리는 눈 (창 안쪽 네모에만)
var glow: GradientTexture2D
static var keep := {}   # 배경별로 날리던 자리를 기억: 대사가 넘어가 창이 새로 떠도 꽃잎이 튀지 않고 이어진다

var fx_name := ""
## 이 자리(talk 대화 / battle 전투 / map 맵)에서 나오는 효과인지. 맵에만 새·곤충을 뺀다
static func shows(name: String, where := "talk") -> bool:
	if not FX.has(name) or FX[name].is_empty():
		return false
	return where != "map" or not LIVING.any(func(k): return FX[name].has(k))

func setup(name: String, where := "talk") -> void:
	fx_name = name
	cfg = FX[name] if shows(name, where) else {}
	visible = not cfg.is_empty()
	set_process(visible)
	petals = []; sparks = []; leaves = []; snow = []; fluff = []; flies = []; win = []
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
		petals = kp["petals"]; sparks = kp["sparks"]; leaves = kp["leaves"]; snow = kp["snow"]; fluff = kp["fluff"]; flies = kp["flies"]; win = kp["win"]; t = kp["t"]
		return
	keep[name] = {"petals": petals, "sparks": sparks, "leaves": leaves, "snow": snow, "fluff": fluff, "flies": flies, "win": win, "t": 0.0}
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
	for i in int(cfg.get("firefly", 0)):
		flies.append({"at": Vector2(randf_range(0.05, 0.95), randf_range(0.28, 0.9)), "p": randf() * TAU, "w": randf_range(0.6, 1.2), "s": randf_range(15.0, 25.0)})
	for r in cfg.get("win", []):
		for i in int((r[2] - r[0]) / 7.5):
			win.append({"r": r, "x": randf(), "y": randf(), "v": randf_range(0.07, 0.16), "s": randf_range(1.5, 3.4), "p": randf() * TAU, "a": randf_range(0.5, 0.95)})
	if cfg.has("gust"):   # 처음엔 하늘이 비어 있다가 첫 바람이 불면 하나둘 날아온다
		for q in petals + leaves + snow + fluff:
			q["off"] = true; q["at"] = randf() * float(cfg["gust"][0])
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
		if _rest(q, false):
			continue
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
			q["y"] = -0.03; q["x"] = randf_range(-0.1, 1.0); _park(q)
	for q in leaves:
		if _rest(q, false):
			continue
		# 좌우로 크게 흔들리며 내려온다. 나무가 왼쪽 위에 있어 오른쪽 아래로 흐른다
		q["y"] += q["v"] * (0.8 + 0.35 * sin(t * 2.0 * q["w"] + q["p"])) * d
		q["x"] += (0.03 + 0.07 * cos(t * q["w"] + q["p"])) * d
		if q["y"] > 1.04 or q["x"] > 1.08:
			q["y"] = -0.04; q["x"] = randf_range(-0.25, 0.95); _park(q)
	for q in snow:
		if _rest(q, false):
			continue
		q["y"] += q["v"] * d
		q["x"] += (-0.012 + 0.02 * sin(t * q["w"] + q["p"])) * d
		if q["y"] > 1.02:
			q["y"] = -0.02; q["x"] = randf_range(-0.05, 1.1); _park(q)
	for q in win:
		q["y"] = fposmod(q["y"] + q["v"] * d, 1.0)
	for q in fluff:   # 꽃씨: 바람에 실려 옆으로 떠가며 오르내린다
		if _rest(q, true):
			continue
		q["x"] += q["v"] * (1.0 + 0.4 * sin(t * 0.6)) * d
		q["y"] += (0.006 + 0.03 * sin(t * q["w"] + q["p"])) * d
		if q["x"] > 1.04:
			q["x"] = -0.04; q["y"] = randf_range(0.05, 0.95); _park(q)
	if keep.has(fx_name):
		keep[fx_name]["t"] = t
	queue_redraw()

## 바람이 쉬는 동안엔 화면 밖에서 기다린다. 바람이 불기 시작하면 저마다 다른 때에 들어온다
func _rest(q: Dictionary, side: bool) -> bool:
	if not q.get("off", false):
		return false
	var g: Array = cfg["gust"]
	var c: float = fmod(t, float(g[0]) + float(g[1]))
	if c < q["at"] or c > q["at"] + 1.0:
		return true
	q["off"] = false
	if side:
		q["x"] = -0.04; q["y"] = randf_range(0.1, 0.85)
	else:
		q["y"] = -0.04; q["x"] = randf_range(-0.15, 1.0)
	return false

func _park(q: Dictionary) -> void:
	if cfg.has("gust"):
		q["off"] = true; q["at"] = randf() * float(cfg["gust"][0])

## 오가는 작은 것들의 자리: 그려질 때마다 시간으로 셈한다
func _fly_draw() -> void:
	var u: float = size.x / 1080.0
	for q in flies:   # 반딧불: 천천히 떠다니며 숨 쉬듯 켜졌다 꺼진다
		var b: float = maxf(0.0, sin(t * 0.9 * q["w"] + q["p"]))
		b = b * b
		if b < 0.03:
			continue
		var p := Vector2(q["at"].x + 0.05 * sin(t * 0.23 * q["w"] + q["p"]), q["at"].y + 0.03 * sin(t * 0.31 * q["w"] + q["p"] * 2.0)) * size
		var r: float = q["s"] * u * 1.5
		draw_texture_rect(glow, Rect2(p - Vector2(r, r), Vector2(r, r) * 2.0), false, Color(0.72, 1.2, 0.55, b * 0.75))
		draw_texture_rect(glow, Rect2(p - Vector2(r, r) * 0.32, Vector2(r, r) * 0.64), false, Color(1.6, 1.85, 1.2, b * 0.9))
	for i in int(cfg.get("bfly", 0)):   # 나비: 팔랑팔랑 화면을 가로지르고 한참 뒤 다시 온다
		var per: float = 34.0 + i * 11.0
		var c: float = fmod(t + per - 5.0 - i * 9.0, per) / 14.0
		if c > 1.0:
			continue
		var dir: float = 1.0 if i % 2 == 0 else -1.0
		var x: float = lerpf(-0.06, 1.06, c) if dir > 0.0 else lerpf(1.06, -0.06, c)
		var y: float = (0.36 if i % 2 == 0 else 0.7) + 0.05 * sin(c * 11.0 + i) + 0.012 * sin(t * 5.3 + i * 2.0)
		var open: float = 0.24 + 0.76 * absf(sin(t * 7.0 + i))
		var tx: Texture2D = FLY_BUTTER[i % 2]
		var z: float = 0.8 * u
		var rot: float = dir * 0.75 + 0.18 * sin(t * 1.7 + i)
		var h: float = tx.get_height()
		for w in [-1.0, 1.0]:   # 양 날개를 따로 접었다 폈다 한다
			draw_set_transform_matrix(Transform2D(rot, Vector2(w * open, 1.0) * z, 0.0, Vector2(x, y) * size))   # 몸을 축으로 접히게
			if w > 0.0:
				draw_texture_rect_region(tx, Rect2(2, -h / 2.0, 46, h), Rect2(50, 0, 46, h))
			else:
				draw_texture_rect_region(tx, Rect2(2, -h / 2.0, 46, h), Rect2(50, 0, 46, h), Color(0.93, 0.93, 0.93))
		draw_set_transform(Vector2(x, y) * size, rot, Vector2(z, z))
		draw_texture_rect_region(tx, Rect2(-4, -h / 2.0 + 18, 8, h - 32), Rect2(44, 18, 8, h - 32))
	for i in int(cfg.get("dragonfly", 0)):   # 고추잠자리: 맴돌다 휙 자리를 옮긴다
		var n: float = floorf((t + i * 2.1) / 4.2)
		var f: float = smoothstep(0.0, 0.2, fmod(t + i * 2.1, 4.2) / 4.2)
		var a := Vector2(0.12 + 0.76 * fposmod(sin((n + i * 7.0) * 12.99) * 437.5, 1.0), 0.2 + 0.24 * fposmod(sin((n + i * 7.0) * 78.2) * 437.5, 1.0))
		var b := Vector2(0.12 + 0.76 * fposmod(sin((n + 1.0 + i * 7.0) * 12.99) * 437.5, 1.0), 0.2 + 0.24 * fposmod(sin((n + 1.0 + i * 7.0) * 78.2) * 437.5, 1.0))
		var p := (a.lerp(b, f) + Vector2(0, 0.004 * sin(t * 3.0 + i))) * size
		var side: float = 1.0 if b.x >= a.x else -1.0   # 가는 쪽을 보고, 고개는 조금만 기울인다
		var tilt: float = clampf(((b - a) * size * Vector2(side, 1.0)).angle(), -0.5, 0.5)
		draw_set_transform_matrix(Transform2D(side * (0.35 + tilt), Vector2(side, 0.94 + 0.06 * sin(t * 38.0 + i)) * 0.88 * u, 0.0, p))
		draw_texture(FLY_DRAGON, -FLY_DRAGON.get_size() / 2.0)
	if cfg.has("geese"):   # 기러기 떼: 멀리 하늘을 ㅅ자로 건너간다
		var c: float = fmod(t + 45.0, 52.0) / 24.0
		if c < 1.0:
			var h := Vector2(lerpf(1.05, -0.45, c), 0.25 - 0.04 * c) * size
			for i in int(cfg["geese"]):
				var row: int = (i + 1) / 2
				var g: Texture2D = FLY_GOOSE[BEAT[int(t * 6.5 + i * 1.3) % 4]]
				draw_set_transform(h + Vector2(row * 62.0, row * (21.0 if i % 2 == 0 else -17.0) + 3.0 * sin(t * 1.3 + i)) * u, 0.0, Vector2.ONE * (0.5 - row * 0.02) * u)
				draw_texture(g, Vector2(-4, -68), Color(0.88, 0.89, 0.95))
	for i in int(cfg.get("gull", 0)):   # 갈매기: 바람을 타고 미끄러지다 가끔 날개를 친다
		var per: float = 30.0 + i * 13.0
		var c: float = fmod(t + per - 4.0 - i * 12.0, per) / 15.0
		if c > 1.0:
			continue
		var flap: bool = fmod(t + i, 4.0) < 1.3
		var g: Texture2D = FLY_GULL[int(t * 5.0) % 2 if flap else 1]
		draw_set_transform(Vector2(lerpf(-0.12, 1.12, c), 0.24 + 0.05 * i + 0.025 * sin(c * 9.0 + i)) * size, 0.1 * cos(c * 9.0 + i), Vector2.ONE * (0.8 - 0.16 * i) * u)
		draw_texture(g, Vector2(-70, -80))
	for i in int(cfg.get("swallow", 0)):   # 제비: 빠르게 휘어 날고 한참 쉰다
		var c: float = fmod(t + 27.0 - i * 1.2, 31.0) / 3.8
		if c > 1.0:
			continue
		var p := Vector2(lerpf(-0.12, 1.12, c), 0.36 + 0.035 * i - 0.17 * sin(c * PI * 0.9) + 0.05 * c) * size
		var nx := Vector2(1.24, (-0.17 * PI * 0.9 * cos(c * PI * 0.9) + 0.05)) * size
		var g: Texture2D = FLY_SWALLOW[BEAT[int(t * 13.0 + i * 2.0) % 4] if fmod(t + i * 0.6, 1.5) < 0.95 else 1]   # 몇 번 파닥이고 미끄러진다
		draw_set_transform(p, clampf(nx.angle() * 0.8, -0.5, 0.5), Vector2.ONE * (0.84 - 0.1 * i) * u)
		draw_texture(g, Vector2(-86, -80))
	draw_set_transform(Vector2.ZERO)

func _draw() -> void:
	if cfg.is_empty():
		return
	var k: float = maxf(size.x / IMG.x, size.y / IMG.y)
	var o: Vector2 = (size - IMG * k) / 2.0
	_fly_draw()
	for q in win:
		var r: Array = q["r"]
		var wp := Vector2(lerpf(r[0], r[2], fposmod(q["x"] + 0.04 * sin(t * 0.8 + q["p"]), 1.0)), lerpf(r[1], r[3], q["y"]))
		var ed: float = clampf(minf(q["y"], 1.0 - q["y"]) * 9.0, 0.0, 1.0)
		draw_circle(o + wp * k, q["s"] * k * 1.5, Color(1, 1, 1, q["a"] * ed * 0.25))
		draw_circle(o + wp * k, q["s"] * k, Color(1, 1, 1, q["a"] * ed))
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
		draw_set_transform(fp, 0.35 * sin(t * q["w"] + q["p"]) + 0.25, Vector2.ONE * fr / 25.0)
		draw_texture(FLY_SEED, Vector2(-39, -34))
	draw_set_transform(Vector2.ZERO)
