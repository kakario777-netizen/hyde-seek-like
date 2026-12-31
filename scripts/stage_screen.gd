extends Control
## 작은 맵(쿼터뷰) 스테이지: 행보 상소(1~6칸)로 길을 따라 나아간다.
## 붉은 칸 = 감시꾼의 눈길. 그 칸에서 멈추면 싸움. 길을 막은 적은 지나갈 수 없다.

var main
var restore: Dictionary = {}

const TW := 160.0
const TH := 80.0
const STEP_VALUES := [1, 2, 3, 4, 5, 6]
const HOP_TIME := 0.32
const STEP_PAUSE := 0.12
const BLOCKERS := ["walpae", "pojol", "boss"]

var cfg: Dictionary
var stage_cfg: Dictionary
var data: Dictionary
var tiles: Array = []
var guards: Array = []
var pos := 0
var turns_left := 10
var busy := false
var cleared := {}
var holes_fought := 0   # 쥐굴 맵: 쥐 떼와 싸운 굴 수
var guards_done := {}
var brew_btn: Button = null
var herbs_got := 0
var herbs_total := 0
var talk_idx := 0

var view: Control
var world: Control
var overlay: Control
var token: Control
var token_pic: TextureRect
var tile_nodes := {}
var ent_nodes := {}
var guard_nodes := {}
var cam_tween: Tween
var origin := Vector2.ZERO
var hud: PanelContainer
var tray: PanelContainer
var title_lbl: Label
var info_lbl: Label
var errand_lbl: Label = null
var clock_lbl: Label
var hint_label: Label
var card_row: HBoxContainer

func _ready() -> void:
	cfg = main.ch_cfg()
	if not main.sub_stage.is_empty():   # 만리길 판에서 들어온 여정 맵
		stage_cfg = main.sub_stage
	else:
		var stages: Array = cfg["stages"]
		stage_cfg = stages[clampi(main.stage_idx, 0, stages.size() - 1)]
	main.stage_rain = bool(stage_cfg.get("rain", false))   # 비 오는 맵: 빗줄기 효과
	main.raining = main.stage_rain
	if main.stage_rain:
		call_deferred("add_child", main.make_rain())
	data = JSON.parse_string(FileAccess.get_file_as_string("res://assets/data/stages/%s.json" % stage_cfg["map"]))
	tiles = data["tiles"]
	guards = data["guards"]
	turns_left = int(data["turns"])
	map_seed = int(restore.get("seed", 0)) if not restore.is_empty() else 0
	if map_seed == 0:
		map_seed = randi() % 2000000000 + 1
	_randomize_layout(map_seed)
	if stage_cfg.has("place"):   # 실내·잠입 맵: 말 거는 사람 없이 (보따리장수는 둔다)
		for t in tiles:
			if t["type"] == "talk":
				t["type"] = "empty"
	for t in tiles:
		if t.get("herb", false):
			herbs_total += 1
	if not restore.is_empty():
		pos = int(restore.get("pos", 0))
		turns_left = int(restore.get("turns", turns_left))
		herbs_got = int(restore.get("herbs", 0))
		talk_idx = int(restore.get("talk_idx", 0))
		for k in restore.get("cleared", []):
			cleared[int(k)] = true
		for k in restore.get("guards_done", []):
			guards_done[int(k)] = true
		for k in restore.get("visited", []):
			visited[int(k)] = true
		errand_names = restore.get("errand", []).duplicate()
		if stage_cfg.get("holes", false):   # 막은 굴 수만큼은 이미 싸운 것
			holes_fought = maxi(int(restore.get("holes_fought", 0)), range(tiles.size()).filter(func(i): return tiles[i]["type"] == "patient" and cleared.has(i)).size())
		if pos >= tiles.size():
			pos = main_len - 2
		if not restore.has("visited"):
			for i in mini(pos, main_len):
				visited[i] = true
	else:
		turns_left = (main_len + 2) / 3 + 2 - int(stage_cfg.get("turns_minus", 0))   # 맵별로 시각을 줄일 수 있음
		if main.goods_count("shoes") > 0:
			main.use_goods("shoes")
			turns_left += 3
			shoes_used = true
	visited[pos] = true
	if "maptest" in OS.get_cmdline_user_args():
		var cs: Array = []
		for i in tiles.size():
			if tiles[i]["type"] in ["walpae", "pojol", "talk", "shop", "boss"]:
				cs.append(i)
		for g in guards:
			cs.append(int(g["at"]))
		var bad := 0
		for a in cs.size():
			for b in range(a + 1, cs.size()):
				if _cheb(cs[a], cs[b]) < 2:
					bad += 1
		var zc := {}
		for g in guards:
			for z in g["zone"]:
				if zc.has(z): bad += 100
				zc[z] = true
		var occ: Array = []
		for c in cs:
			occ.append([c, false])
		var hid := 0
		var ch_hid := 0
		for i in tiles.size():
			var ev: bool = tiles[i]["type"] in ["buff", "debuff", "item", "trap", "rest", "spike"] or tiles[i].get("herb", false)
			if ev and _behind_char(i, occ):
				hid += 1
		for a in cs.size():
			for b in cs.size():
				if a != b and _covers(cs[a], cs[b]):
					ch_hid += 1
		var evn := 0
		for t in tiles:
			if t["type"] in ["buff", "debuff", "item", "trap", "rest", "spike"]:
				evn += 1
		var orig_ev := 0
		for t in data["tiles"]:
			if t["type"] in ["buff", "debuff", "item", "trap", "rest", "spike"]:
				orig_ev += 1
		var icl: Array = []
		for i in tiles.size():
			if tiles[i]["type"] in ["buff", "debuff", "item", "trap", "rest", "spike"] or tiles[i].get("herb", false) or tiles[i].has("errand"):
				icl.append(i)
		var iclash := 0
		for a in icl.size():
			if _icon_clash(icl[a], icl.slice(a + 1), occ):
				iclash += 1
		print("MAPTEST icon_clash=", iclash)
		var ez := 0
		var en := 0
		for i in tiles.size():
			if tiles[i].has("errand"):
				en += 1
				for g in guards:
					if g["zone"].has(i):
						ez += 1
		print("MAPTEST errand=", en, " errand_in_zone=", ez)
		print("MAPTEST zones=", guards.map(func(g): return [_enemy_id(g["kind"]), g["zone"].size(), g["at"]]))
		print("MAPTEST guards_kind=", guards.map(func(g): return _enemy_id(g["kind"])), " blockers=", range(tiles.size()).filter(func(i): return tiles[i]["type"] in ["walpae","pojol"]).map(func(i): return _enemy_id(tiles[i]["type"])))
		print("MAPTEST hidden_icons=", hid, " char_overlap=", ch_hid, " events=", evn, "/", orig_ev, " herbs=", herbs_total)
		print("MAPTEST ", stage_cfg["map"], " chars=", cs.size(), " guards=", guards.size(), " forks=", tiles.size() - main_len, " bad=", bad)
		var nb := 0
		var off := 0
		for i in tiles.size():
			if tiles[i]["type"] in BLOCKERS:
				nb += 1
				if not _must_pass(i): off += 1
		print("BLOCKERS ", nb, " off_path=", off)

	var bgr := TextureRect.new()
	bgr.texture = main.backdrop(data.get("bg", "alley"))
	bgr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bgr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bgr.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bgr.modulate = Color(0.32, 0.27, 0.28)
	bgr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bgr)
	var fx: Control = main.make_fx(str(preload("res://scripts/bg_fx.gd").MAP_FX.get(str(data.get("id", "")), "")), "map")   # 꽃잎·눈 날리기: 어두운 배경 위, 길 아래
	if fx:
		fx.modulate = Color(0.72, 0.68, 0.7)
		add_child(fx)

	view = Control.new()
	view.clip_contents = true
	view.mouse_filter = Control.MOUSE_FILTER_STOP
	view.gui_input.connect(_on_view_input)
	add_child(view)
	world = Control.new()
	world.mouse_filter = Control.MOUSE_FILTER_IGNORE
	view.add_child(world)
	_build_world()

	_build_hud()
	_build_tray()
	resized.connect(_layout)
	_layout.call_deferred()
	_intro.call_deferred()

# ── 맵 그리기 ───────────────────────────────────────────
func _iso(x: float, y: float) -> Vector2:
	return origin + Vector2((x - y) * TW / 2.0, (x + y) * TH / 2.0)

func tile_center(i: int) -> Vector2:
	return _iso(tiles[i]["x"], tiles[i]["y"]) + Vector2(0, TH / 2.0)

func _guard_center(g: Dictionary) -> Vector2:
	return _iso(g["x"], g["y"]) + Vector2(0, TH / 2.0)

## 아이콘·팻말·인물이 화면에서 절대 겹치지 않게: 칸마다 차지하는 네모를 계산해 겹치면 덜 중요한 것을 치운다
func _ent_rects(i: int) -> Array:   # [[네모, 우선순위(높을수록 중요), 종류]]
	var c := Vector2((tiles[i]["x"] - tiles[i]["y"]) * TW / 2.0, (tiles[i]["x"] + tiles[i]["y"]) * TH / 2.0 + TH / 2.0)
	var out := []
	var typ: String = tiles[i]["type"]
	var ch := MAP_H * 1.2
	if typ in ["walpae", "pojol", "boss", "talk", "shop"] or (typ == "patient" and not _pt_forced()):
		out.append([Rect2(c.x - 48, c.y - ch, 96, ch + 8), 5, "char"])   # 인물
		out.append([Rect2(c.x - 30, c.y - ch - 62, 60, 62), 5, "char"])   # 머리 위 표시
	elif typ in ["item", "buff", "debuff", "trap", "rest"]:
		out.append([Rect2(c.x - 30, c.y - 32, 60, 62), 1, "icon"])
	elif typ == "patient":
		out.append([Rect2(c.x - 30, c.y - 32, 60, 62), 3, "icon"])
	if tiles[i].get("herb", false):
		out.append([Rect2(c.x - 34, c.y - 70, 68, 82), 0, "herb"])
	if tiles[i].has("errand"):
		out.append([Rect2(c.x - 60, c.y + TH / 2.0 - 66, 120, 62), 2, "errand"])
	return out

func _guard_rect(g: Dictionary) -> Rect2:
	var c := Vector2((g["x"] - g["y"]) * TW / 2.0, (g["x"] + g["y"]) * TH / 2.0 + TH / 2.0)
	var ch := MAP_H * 1.2
	return Rect2(c.x - 48, c.y - ch, 96, ch + 8)

func _resolve_overlaps() -> void:
	for _round in 80:
		# 심부름 약재 팻말이 있는 칸에는 약초·사건 아이콘을 같이 두지 않는다 (같은 칸 안에서 겹쳐 보임)
		for i in tiles.size():
			if tiles[i].has("errand"):
				tiles[i].erase("herb")
				if tiles[i]["type"] in ["item", "buff", "debuff", "trap", "rest", "spike"]:
					tiles[i]["type"] = "empty"
		var ents := []   # [네모, 우선순위, 종류, 칸]
		for i in tiles.size():
			if i == pos:
				continue
			for r in _ent_rects(i):
				ents.append([r[0], r[1], r[2], i])
		for g in guards:
			ents.append([_guard_rect(g), 6, "guard", -1])
		var changed := false
		for a in ents.size():
			for b in range(a + 1, ents.size()):
				var A: Array = ents[a]; var B: Array = ents[b]
				if A[3] == B[3] and A[3] != -1:
					continue   # 같은 칸 안의 것끼리는 이미 자리가 나뉘어 있다
				if not (A[0] as Rect2).grow(-2).intersects((B[0] as Rect2).grow(-2)):
					continue
				var lo: Array = A if A[1] <= B[1] else B
				var hi: Array = B if lo == A else A
				var k: int = lo[3]
				if k < 0:
					continue
				match lo[2]:
					"herb":
						tiles[k].erase("herb"); changed = true
					"icon":
						if lo[1] < 3:
							tiles[k]["type"] = "empty"; changed = true
						elif _move_thing(k, "patient"):
							changed = true
						elif hi[2] == "char" and hi[3] >= 0 and tiles[hi[3]]["type"] in ["walpae", "pojol"]:
							tiles[hi[3]]["type"] = "empty"; changed = true
					"errand":
						if _move_thing(k, "errand"):
							changed = true
						elif hi[2] == "char" and hi[3] >= 0 and tiles[hi[3]]["type"] in ["talk", "shop"] and _move_thing(hi[3], "char"):
							changed = true   # 팻말을 못 옮기면 말 걸 사람·장사꾼 쪽을 옮긴다
						elif hi[2] == "char" and hi[3] >= 0 and tiles[hi[3]]["type"] in ["walpae", "pojol"]:
							tiles[hi[3]]["type"] = "empty"; changed = true   # 옮길 데가 없으면 막아선 왈패를 뺀다
			if changed:
				break
		if not changed:
			return

func _move_thing(k: int, what: String) -> bool:   # 심부름 팻말·환자를 본길의 빈 칸으로 옮김
	var nm = tiles[k].get("errand", "")
	var order := []
	for j in range(3, main_len - 2):
		order.append(j)
	order.sort_custom(func(a, b): return absi(a - k) < absi(b - k))
	for j in order:
		if j == k or tiles[j].has("errand") or j == pos or not tiles[j]["type"] in ["empty", "item", "buff", "debuff", "trap", "rest"]:
			continue
		var in_fork := false
		for f in fork_list:
			if j > int(f["p"]) and j < int(f["q"]):
				in_fork = true
		for g in guards:
			if int(g.get("at", -99)) == j or (what == "errand" and g.get("zone", []).has(j)):   # 약재는 감시칸에 절대 안 둠
				in_fork = true   # 감시꾼이 선 칸에는 두지 않는다
		if in_fork:
			continue
		var old_t: String = tiles[j]["type"]
		if what == "errand":
			tiles[j]["errand"] = nm
			tiles[j]["type"] = "empty"
		elif what == "char":
			tiles[j]["type"] = tiles[k]["type"]
		else:
			tiles[j]["type"] = "patient"
		var had_herb: bool = tiles[j].get("herb", false)
		tiles[j].erase("herb")
		var ok := true
		for r in _ent_rects(j):
			for i2 in tiles.size():
				if i2 == j or i2 == k or i2 == pos:
					continue
				for r2 in _ent_rects(i2):
					if r2[1] >= 2 and (r[0] as Rect2).grow(-2).intersects((r2[0] as Rect2).grow(-2)):
						ok = false   # 약초·작은 아이콘은 다음 차례에 치워지니 괜찮다
			for g in guards:
				if (r[0] as Rect2).grow(-2).intersects(_guard_rect(g).grow(-2)):
					ok = false
		if ok:
			if what == "errand":
				tiles[k].erase("errand")
			else:
				tiles[k]["type"] = "empty"
			return true
		if what == "errand":
			tiles[j].erase("errand")
		tiles[j]["type"] = old_t
		if had_herb:
			tiles[j]["herb"] = true
	return false

func _build_world() -> void:
	_resolve_overlaps()
	var cells := []
	for i in tiles.size():
		cells.append({"x": tiles[i]["x"], "y": tiles[i]["y"], "i": i})
	for g in guards:
		if not g.get("on_path", false):
			cells.append({"x": g["x"], "y": g["y"], "i": -1})
	var minx := 1e9; var maxx := -1e9; var miny := 1e9; var maxy := -1e9
	for c in cells:
		var p := Vector2((c["x"] - c["y"]) * TW / 2.0, (c["x"] + c["y"]) * TH / 2.0)
		minx = min(minx, p.x); maxx = max(maxx, p.x); miny = min(miny, p.y); maxy = max(maxy, p.y)
	origin = Vector2(-minx + TW / 2.0 + 400, -miny + 420)
	world.size = Vector2(maxx - minx + TW + 800, maxy - miny + TH + 900)

	cells.sort_custom(func(a, b): return a["x"] + a["y"] < b["x"] + b["y"])
	var tex: Texture2D = load("res://assets/ui/tiles/tile_%s.png" % data.get("tile", "stone"))
	for c in cells:
		var tr := TextureRect.new()
		tr.texture = tex
		tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tr.position = _iso(c["x"], c["y"]) - Vector2(TW / 2.0, 0)
		if c["i"] < 0:
			tr.modulate = Color(0.7, 0.66, 0.66)
		world.add_child(tr)
		if c["i"] >= 0:
			tile_nodes[c["i"]] = tr

	overlay = Control.new()
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.size = world.size
	overlay.draw.connect(_draw_overlay)
	world.add_child(overlay)

	# 장식·인물: 앞뒤 순서대로
	var ents := []
	for i in tiles.size():
		ents.append({"d": tiles[i]["x"] + tiles[i]["y"], "kind": "tile", "i": i})
	for gi in guards.size():
		ents.append({"d": guards[gi]["x"] + guards[gi]["y"], "kind": "guard", "i": gi})
	ents.sort_custom(func(a, b): return a["d"] < b["d"])
	for e in ents:
		if e["kind"] == "tile":
			_make_tile_ent(e["i"])
		else:
			_make_guard(e["i"])
	var comp: String = main.companion()
	var comp_pic: String = main.comp_pic() if comp != "" else comp
	var cp := "res://assets/chibi/%s.png" % main.CHIBI_OF.get(comp_pic, comp_pic)
	var rp: String = main._ret(comp_pic)   # 마지막 장의 어른 다래 등
	if rp != comp_pic and ResourceLoader.exists("res://assets/chibi/%s.png" % rp):
		cp = "res://assets/chibi/%s.png" % rp
	if not ResourceLoader.exists(cp):
		cp = "res://assets/chibi/%s.png" % comp   # 예: 윤도결(jongsagwan) → chibi/dogyeol
	if stage_cfg.has("ally_chibi"):   # 이 맵에서만 다른 옷차림 (예: 유배 섬 가는 다래 평상복)
		cp = "res://assets/chibi/%s.png" % stage_cfg["ally_chibi"]
	if comp != "" and ResourceLoader.exists(cp):
		# 동행하는 인물은 평상시 모습 데포르메로, 주인공과 같은 키로 한 칸 뒤에서 따라온다
		follower = Control.new()
		follower.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var ft: Texture2D = load(cp)
		var fh: float = MAP_H * float(CHIBI_SCALE.get(cp.get_file().get_basename(), 1.0))
		var fw: float = fh * ft.get_width() / max(1.0, float(ft.get_height()))
		var fr: TextureRect = main.tex_rect(ft, Vector2(fw, fh))
		fr.position = Vector2(-fw / 2.0, -fh + 8)
		follower.add_child(fr)
		follower.position = tile_center(_behind(pos))
		follower.visible = _behind(pos) != pos   # 출발 칸처럼 뒤 칸이 없으면 겹치지 않게 숨김
		world.add_child(follower)
	# 두 번째 동행 (예: 천수각 가는 길의 다래) — 첫 동행 한 칸 뒤에서 따라온다
	if stage_cfg.has("ally2_chibi") and ResourceLoader.exists("res://assets/chibi/%s.png" % stage_cfg["ally2_chibi"]):
		var c2: String = stage_cfg["ally2_chibi"]
		follower2 = Control.new()
		follower2.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var t2: Texture2D = load("res://assets/chibi/%s.png" % c2)
		var h2: float = MAP_H * float(CHIBI_SCALE.get(c2, 1.0))
		var w2: float = h2 * t2.get_width() / max(1.0, float(t2.get_height()))
		var r2: TextureRect = main.tex_rect(t2, Vector2(w2, h2))
		r2.position = Vector2(-w2 / 2.0, -h2 + 8)
		follower2.add_child(r2)
		var b2 := _behind(_behind(pos))
		follower2.position = tile_center(b2)
		follower2.visible = b2 != _behind(pos)
		world.add_child(follower2)
	token = _make_token()
	token.position = tile_center(pos)
	world.add_child(token)

## 맵 위 인물은 모두 같은 키로 (보스만 조금 크게)
const MAP_H := 150.0
const BADGE_GAP := 58.0   # 머리 위 표시: 표시 높이(약 54) + 틈 4
## 데포르메마다 그림 높이 = 몸 키가 되도록 보정 (앉은 자세·아이·소품이 머리 위로 솟은 그림)
const CHIBI_SCALE := {"village_halmeoni": 0.82, "hero_dutch": 0.92, "friend": 0.85, "darae_travel": 0.92, "darae_adult": 0.92, "hero": 0.92, "hero_disguise": 0.92, "hero_court": 0.92, "hero_adult": 0.92, "hero_adult_court": 0.92, "cheong_merchant": 0.98, "pirate_captain": 1.04, "baetsaram": 0.98, "haejeok_young": 0.84, "redhair_sailor": 0.88, "pojol": 1.06, "dutch_baker": 1.0, "dutch_sick_man": 0.88, "dutch_sick_woman": 0.85, "maria_healer": 0.84, "dutch_fisherman": 0.98, "dutch_woman": 0.95, "dutch_miller": 0.98, "addict": 0.88, "mapo_thug": 1.0, "walpae": 1.1, "baegun": 0.86, "dutch_child": 0.82, "dutch_child_sick": 0.72,
	"rat": 0.62, "king": 1.04, "seohwi": 0.94, "seohwi_calm": 0.96, "seohwi_return": 0.96, "seohwi_podo": 1.0, "seohwi_chief": 1.0, "seohwi_bujang": 1.0, "shadow": 1.04, "dogyeol": 1.0, "heo": 1.04, "yeotjangsu": 0.98, "jumo": 0.85, "masked_henchman": 0.96}

func _sprite(pic: String, h: float) -> TextureRect:
	h = MAP_H
	var ck: String = main.CHIBI_OF.get(pic, pic)
	if main.chibi_only(pic) != null:
		h = MAP_H * CHIBI_SCALE.get(ck, 1.0)
	var t: Texture2D = main.chibi(pic)
	if t == null:
		t = main.illust(pic)
	if t == null:
		t = main.icon("walpae")
	var w: float = h * t.get_width() / max(1.0, float(t.get_height()))
	var r: TextureRect = main.tex_rect(t, Vector2(w, h))
	r.position = Vector2(-w / 2.0, -h + 8)
	return r

func _make_tile_ent(i: int) -> void:
	var t: Dictionary = tiles[i]
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.position = tile_center(i)
	var typ: String = t["type"]
	match typ:
		"spike":
			var s: TextureRect = main.tex_rect(load("res://assets/ui/tiles/deco_spike.png"), Vector2(TW, 110))
			s.position = Vector2(-TW / 2.0, -80)
			root.add_child(s)
		"goal":
			var g: TextureRect = main.tex_rect(load(_gate_art()), Vector2(TW * 1.3, TW * 1.3))
			g.position = Vector2(-TW * 0.65, -TW * 1.3 + 46)
			root.add_child(g)
		"walpae", "pojol":
			var eid := _enemy_id(typ)
			var spr: TextureRect = _sprite(GameData.ENEMIES[eid]["sprite"], 170)
			root.add_child(spr)
			# 적 표시는 그림 머리 바로 위에 (쥐처럼 작은 적은 그만큼 낮게)
			var by: float = spr.position.y - BADGE_GAP   # 머리 위에 띄워서 (그림과 안 겹치게)
			# 꼭 싸워야 하는 적: 일반 적은 몽둥이, 중간보스는 창끝 표시
			root.add_child(_badge("pojol" if GameData.ENEMIES[eid].get("boss", false) else "walpae", Vector2(-22, by), Color("f3d0c8")))
		"boss":
			var be: Dictionary = GameData.ENEMIES[t["battle"]]
			var bspr: TextureRect = _sprite(be.get("map_sprite", be["sprite"]), 210)   # 맵에선 아직 변하기 전 모습
			root.add_child(bspr)
			root.add_child(_badge("pojol", Vector2(-22, bspr.position.y - BADGE_GAP), Color("ffb0a0")))   # 보스: 창끝 표시, 머리 바로 위
		"talk":
			var tk: Dictionary = _talk_at(i)
			var pic: String = tk.get("pic", WHO_PIC.get(tk.get("who", ""), ""))
			if _is_companion_pic(pic):
				pic = ""   # 이미 뒤따라오는 동행은 맵 위에 한 번 더 세우지 않는다
			if pic != "" and main.illust(pic) != null:
				var tspr := _sprite(pic, 165)
				root.add_child(tspr)
				root.add_child(_badge("talk", Vector2(-24, tspr.position.y - BADGE_GAP), Color("f3e6c8")))
			else:
				root.add_child(_badge("talk", Vector2(-24, -28), Color("f3e6c8")))
		"patient":
			if _pt_forced():   # 그림 없이 칸 표시만: 약탕기 (쥐굴 맵은 쥐굴, 칸은 주황빛으로 칠함)
				root.add_child(_badge("rathole" if _holes() else "yak", Vector2(-24, -28), Color("f3e6c8")))
			else:
				var pspr := _sprite(_patient_pic(i), 160)
				root.add_child(pspr)
				root.add_child(_badge("rest", Vector2(-24, pspr.position.y - BADGE_GAP), Color("f3e6c8")))
		"shop":
			var sspr: Control = _sprite("yakjae", 150) if main.illust("yakjae") != null else Control.new()
			root.add_child(sspr)
			root.add_child(_badge("shop", Vector2(-24, (sspr.position.y if sspr is TextureRect else -MAP_H + 8.0) - BADGE_GAP), Color("f3e6c8")))
		"item", "buff", "debuff", "trap", "rest":
			root.add_child(_badge(typ, Vector2(-24, -28), Color("f3e6c8")))
	if t.has("errand"):
		var eb := PanelContainer.new()
		eb.add_theme_stylebox_override("panel", main.plaque_style())
		eb.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var el: Label = main.make_label(str(t["errand"]), 22, main.GOLD, true)
		el.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		eb.add_child(el)
		eb.name = "Errand"
		root.add_child(eb)
		var _center_eb := func():   # 칸 바닥 한가운데에 붙임 (글꼴 적용 뒤 크기로)
			eb.reset_size(); eb.position = Vector2(-eb.size.x / 2.0, TH / 2.0 - eb.size.y - 4.0)   # 아래 끝을 칸 앞쪽 모서리에
		_center_eb.call_deferred()
		if _errand_taken(i):
			eb.visible = false
	if t.get("herb", false):
		var h: TextureRect = main.tex_rect(load("res://assets/ui/tiles/deco_herb.png"), Vector2(64, 78))
		h.position = Vector2(-32, -68)   # 칸 한가운데에 서게
		h.name = "Herb"
		root.add_child(h)
		if typ == "empty":
			pass
	world.add_child(root)
	ent_nodes[i] = root
	if cleared.has(i):
		_hide_ent(i, false)

func _badge(ic: String, at: Vector2, bgcol: Color) -> PanelContainer:
	var badge := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = bgcol; sb.border_color = Color("5a3a1e"); sb.set_border_width_all(3)
	sb.set_corner_radius_all(40); sb.set_content_margin_all(4)
	sb.shadow_color = Color(0, 0, 0, 0.4); sb.shadow_size = 5
	badge.add_theme_stylebox_override("panel", sb)
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	badge.add_child(main.tex_rect(main.icon(ic), Vector2(40, 40)))
	badge.position = at
	return badge

func _make_guard(gi: int) -> void:
	var g: Dictionary = guards[gi]
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.position = _guard_center(g)
	root.add_child(_sprite(GameData.ENEMIES[_enemy_id(g["kind"])]["sprite"], 165))
	world.add_child(root)
	guard_nodes[gi] = root
	if guards_done.has(gi):
		root.visible = false

func _make_token() -> Control:
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sh := Panel.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0, 0, 0, 0.4); sb.set_corner_radius_all(30)
	sh.add_theme_stylebox_override("panel", sb)
	sh.size = Vector2(70, 22); sh.position = Vector2(-35, -10)
	sh.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(sh)
	var tk: Texture2D = main.illust(main.token_name())
	var ck: String = "hero_disguise" if main.disguised() else ("hero_adult" if main.grown() else "hero")
	if main.in_court() and ResourceLoader.exists("res://assets/chibi/hero_court.png"):
		ck = "hero_court"
	if stage_cfg.get("hero_chibi", "") != "":   # 맵마다 주인공 옷차림 (예: 궁궐 잠입은 어른 의녀복)
		ck = stage_cfg["hero_chibi"]
	if stage_cfg.has("token"):   # 이 맵은 다른 인물로 걷는다 (예: 포도청 수련의 서휘)
		ck = stage_cfg["token"]
	if main.chibi_only(ck) != null:
		tk = main.chibi_only(ck)
	# 주인공 말도 다른 인물과 같은 키 — 그림 틀을 처음부터 그림 크기로 만들어야 발이 칸 한가운데 온다
	var th_: float = MAP_H * float(CHIBI_SCALE.get(ck, 1.0))
	var tw_: float = th_ * tk.get_width() / max(1.0, float(tk.get_height()))
	token_pic = main.tex_rect(tk, Vector2(tw_, th_))
	token_pic.position = Vector2(-tw_ / 2.0, -th_ + 8); token_pic.pivot_offset = Vector2(tw_ / 2.0, th_)
	root.add_child(token_pic)
	return root

func _diamond(c: Vector2, shrink := 0.0) -> PackedVector2Array:
	var hw := TW / 2.0 - shrink; var hh := TH / 2.0 - shrink / 2.0
	return PackedVector2Array([c + Vector2(0, -hh), c + Vector2(hw, 0), c + Vector2(0, hh), c + Vector2(-hw, 0)])

func _draw_overlay() -> void:
	for gi in guards.size():
		if guards_done.has(gi):
			continue
		for k in guards[gi]["zone"]:
			overlay.draw_colored_polygon(_diamond(tile_center(int(k)), 6), Color(0.85, 0.15, 0.1, 0.45))
	if _pt_forced():   # 꼭 치료해야 하는 환자 칸: 주황빛
		for i in tiles.size():
			if tiles[i]["type"] == "patient" and not cleared.has(i):
				overlay.draw_colored_polygon(_diamond(tile_center(i), 6), Color(0.95, 0.55, 0.1, 0.5))
				overlay.draw_polyline(_closed(_diamond(tile_center(i), 6)), Color(1, 0.7, 0.25, 0.95), 3.0)
	for i in visited:
		if i != pos:
			overlay.draw_colored_polygon(_diamond(tile_center(i), 30), Color(0.15, 0.1, 0.05, 0.25))
	for o in way_opts:
		overlay.draw_colored_polygon(_diamond(tile_center(o), 4), Color(1, 0.85, 0.3, 0.45))
		overlay.draw_polyline(_closed(_diamond(tile_center(o), 4)), Color(1, 0.9, 0.4, 1), 4.0)
	overlay.draw_colored_polygon(_diamond(tile_center(pos), 4), Color(0.3, 0.85, 0.4, 0.4))
	overlay.draw_polyline(_closed(_diamond(tile_center(pos), 4)), Color(0.5, 1, 0.6, 0.9), 3.0)

func _closed(p: PackedVector2Array) -> PackedVector2Array:
	var q := p.duplicate(); q.append(p[0]); return q

func _enemy_id(t: String) -> String:
	var f: Dictionary = stage_cfg.get("foes", {})
	var e: String = f[t] if f.has(t) else StoryData.ENEMY_MAP.get(main.chapter, {}).get(t, t)
	# 포졸과 한편인 윤도결이 함께 다닐 때는 포졸과 싸우지 않는다
	if e == "pojol" and main.companion() == "dogyeol":
		e = "walpae"
	# 산길 맵에는 장터 왈패 대신 산적이 나온다
	if e in ["walpae", "rival"] and _in_mountain():
		e = "sanjeok"
	return e

func _in_mountain() -> bool:
	var b: String = str(stage_cfg.get("bg", data.get("bg", "")))
	return b in ["mountain", "mountain_spring", "mungyeong_pass", "jiri_foothill", "namsan_cliff", "spring_path", "byeolchae"]

## 들어올 때마다 길 모양·사건·적 배치를 새로 섞는다 (저장하면 같은 배치로 이어짐)
## 칸 수는 그대로 두고, 길 2~3군데를 두 갈래로 갈라졌다 다시 합쳐지게 만든다.
var map_seed := 0
var shoes_used := false
var fork_list: Array = []   # 갈림길 [p, q]
var main_len := 0          # 본길 칸 수 (0..main_len-1, 마지막이 대문)
var dist_goal: Array = []  # 각 칸에서 대문까지 최단 칸 수
var visited := {}
var way_opts: Array = []
signal way_chosen(i: int)

func _d(arr: Array, i: int) -> Vector2i:
	return Vector2i(int(arr[i + 1]["x"]) - int(arr[i]["x"]), int(arr[i + 1]["y"]) - int(arr[i]["y"]))

func _shuffle(rng: RandomNumberGenerator, a: Array) -> void:
	for i in range(a.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var tmp = a[i]; a[i] = a[j]; a[j] = tmp

func nbrs(i: int) -> Array:
	return tiles[i]["next"] + tiles[i]["prev"]

func _bfs(from: Array, undirected: bool, back := false) -> Array:
	var dist: Array = []
	dist.resize(tiles.size()); dist.fill(9999)
	var q: Array = []
	for f in from:
		dist[f] = 0; q.append(f)
	while not q.is_empty():
		var c: int = q.pop_front()
		var ns: Array = nbrs(c) if undirected else (tiles[c]["prev"] if back else tiles[c]["next"])
		for x in ns:
			if dist[x] > dist[c] + 1:
				dist[x] = dist[c] + 1; q.append(x)
	return dist

func _randomize_layout(s: int) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = s
	var orig: Array = tiles
	var n := orig.size()
	var boss_i := -1
	for i in n:
		if orig[i]["type"] == "boss":
			boss_i = i
	var stuff: Array = []
	var herb_cnt := 0
	for i in range(2, n - 2):
		if orig[i]["type"] == "boss":
			continue
		stuff.append(orig[i]["type"])
		if orig[i].get("herb", false):
			herb_cnt += 1
	# 갈림길 고르기: 꺾이는 모퉁이 하나를 사이에 둔 직사각형 → 반대쪽 두 변으로 도는 샛길
	var corners: Array = []
	for c in range(3, n - 3):
		if _d(orig, c - 1) != _d(orig, c):
			corners.append(c)
	_shuffle(rng, corners)
	var want := 2 + rng.randi() % 2
	var forks: Array = []
	fork_list = forks
	var extra := 0
	for minside in [2, 1]:
		for c: int in corners:
			if forks.size() >= want:
				break
			var kb := 0
			var j: int = c - 1
			while j >= 0 and _d(orig, j) == _d(orig, c - 1):
				kb += 1; j -= 1
			var ma := 0
			j = c
			while j < n - 1 and _d(orig, j) == _d(orig, c):
				ma += 1; j += 1
			var k := mini(kb, 2 + rng.randi() % 2)
			var m := mini(ma, 2 + rng.randi() % 2)
			if k < minside or m < minside or k + m < 3:
				continue
			var p: int = c - k
			var q: int = c + m
			if p < 3:
				continue
			var ex := extra + k + m - 1
			var mlen := n - ex
			var ok: bool = q <= mlen - 4 and (boss_i < 0 or (boss_i < mlen - 3 and (boss_i < p or boss_i > q)))
			for f in forks:
				if not (p > f["q"] + 1 or q < f["p"] - 1) or f["q"] > mlen - 4:
					ok = false
			if not ok:
				continue
			forks.append({"p": p, "q": q, "k": k, "m": m})
			extra = ex
	main_len = n - extra
	var nt: Array = []
	for i in main_len:
		var t: Dictionary = orig[i].duplicate(true)
		t["next"] = [i + 1] if i < main_len - 1 else []
		t["main"] = true
		if i == 0:
			t["type"] = "start"
		elif i == main_len - 1:
			t["type"] = "goal"
		elif t["type"] != "boss":
			t["type"] = "empty"
		t.erase("herb")
		nt.append(t)
	for f in forks:
		var d1 := _d(orig, f["p"])
		var d2 := _d(orig, f["q"] - 1)
		var P := Vector2i(int(orig[f["p"]]["x"]), int(orig[f["p"]]["y"]))
		var cells: Array = []
		for jj in range(1, f["m"] + 1):
			cells.append(P + d2 * jj)
		for ii in range(1, f["k"]):
			cells.append(P + d2 * f["m"] + d1 * ii)
		var prev_i: int = f["p"]
		for cc in cells:
			var idx := nt.size()
			nt.append({"x": cc.x, "y": cc.y, "type": "empty", "next": [], "main": false})
			nt[prev_i]["next"].append(idx)
			prev_i = idx
		nt[prev_i]["next"].append(f["q"])
	tiles = nt
	for t in tiles:
		t["prev"] = []
	for i in tiles.size():
		for x in tiles[i]["next"]:
			tiles[x]["prev"].append(i)
	dist_goal = _bfs([main_len - 1], false, true)
	var dist_start := _bfs([0], false)
	# ① 인물(길막이·말 걸 사람·장사꾼·감시꾼)을 길 전체에 고르게, 서로 한 칸 이상 띄워서
	var chars: Array = []
	var others: Array = []
	for t in stuff:
		if t in ["walpae", "pojol", "talk", "shop"]:
			chars.append(t)
		else:
			others.append(t)
	# 강제 전투(길막이)는 보스 포함 2~3개, 그리고 반드시 지나가는 칸에만
	var blk: Array = chars.filter(func(t): return t in ["walpae", "pojol"])
	var lo := 1 if boss_i >= 0 else 2
	var hi := 2 if boss_i >= 0 else 3
	var keep: int = clampi(blk.size(), lo, hi)
	while blk.size() > keep:
		chars.erase(blk.pop_back())
	while blk.size() < keep:
		blk.append("walpae"); chars.append("walpae")
	if stage_cfg.get("talks_block", false):   # 왕진 맵: 만날 마을 사람 수만큼 말 걸 사람을 세운다
		var want_t: int = maxi(3, stage_cfg.get("talks", []).size())
		while chars.count("talk") < want_t:
			chars.append("talk")
	var must := {}
	for i in tiles.size():
		if _must_pass(i):
			must[i] = true
	var gcnt: int = guards.size() + int(stage_cfg.get("extra_guards", 2))
	for g in gcnt:
		chars.append("guard")
	for pt in int(stage_cfg.get("patients", 0)):   # 화란: 역병에 걸린 마을 사람
		chars.append("patient")
	_shuffle(rng, chars)
	var occupied: Array = []   # [칸, 감시꾼인가]
	if boss_i >= 0:
		occupied.append([boss_i, false])
	var reserved := {}         # 붉은 눈길 칸 (다른 것 못 놓음)
	guards = []
	var order: Array = range(tiles.size())
	_shuffle(rng, order)
	var span := float(main_len - 5)
	for k in chars.size():
		var kind: String = chars[k]
		var target := 3.0 + (k + 0.5) * span / chars.size()
		var best := -1
		# 붉은 칸 사이에도 빈칸 하나, 인물끼리 화면에서 겹쳐 보이지 않게 (안 되면 조금씩 완화, 붉은 칸 겹침은 절대 안 됨)
		for pss in [[4, true], [3, true]]:   # 겹쳐 보이는 자리는 절대 안 씀 (자리가 없으면 그 인물은 빠짐)
			var best_d := 1e9
			for i in order:
				if not _char_ok(i, kind == "guard", occupied, reserved, dist_start, pss[0]):
					continue
				if (kind in ["walpae", "pojol"] or (kind == "patient" and _pt_forced()) or (kind == "talk" and stage_cfg.get("talks_block", false))) and not must.has(i):
					continue
				if pss[1] and _hidden_by_any(i, occupied):
					continue
				var dd: float = abs(dist_start[i] - target)
				if dd < best_d:
					best_d = dd; best = i
			if best >= 0:
				break
		if best < 0:
			continue
		occupied.append([best, kind == "guard"])
		if kind == "guard":
			var zone: Array = [best]
			for z in nbrs(best):
				zone.append(z)
			for z in zone:
				reserved[z] = true
			guards.append({"x": tiles[best]["x"], "y": tiles[best]["y"], "at": best, "zone": zone,
				"kind": "walpae" if rng.randi() % 2 == 0 else "pojol", "on_path": true})
		else:
			tiles[best]["type"] = kind
	# ③ 약초는 본길에만 (어느 갈래로 가도 다 모을 수 있게), 붉은 칸은 피해서
	var hc: Array = []
	for i in range(2, main_len - 2):
		if tiles[i]["type"] == "empty" and not reserved.has(i):
			hc.append(i)
	_shuffle(rng, hc)
	herb_cnt += 2   # 맵마다 약초 두 개 더
	if stage_cfg.get("no_herbs", false):
		herb_cnt = 0   # 인삼 구하기처럼 구할 것만 있는 맵엔 다른 약초를 깔지 않는다
	var icons: Array = []   # 아이콘(약초·약재·사건)이 놓인 칸 — 서로, 그리고 인물과 화면에서 겹치지 않게
	var put := 0
	for i in hc:
		if put >= herb_cnt:
			break
		if _icon_clash(i, icons, occupied):
			continue
		tiles[i]["herb"] = true; icons.append(i); put += 1
	# ②-0 심부름 약재: 갈림길로 비켜 가지 않는 본길 칸에 고르게 (지나가기만 해도 줍는다)
	var errands: Array = stage_cfg.get("errand", [])
	if errands.size() > 0:
		var inside := {}
		for f in forks:
			for k in range(int(f["p"]) + 1, int(f["q"])):
				inside[k] = true
		var ec: Array = []
		for i in range(4, main_len - 3):
			if tiles[i]["type"] == "empty" and not reserved.has(i) and not inside.has(i) and not tiles[i].get("herb", false) and not _icon_clash(i, [], occupied):
				ec.append(i)
		# 자리가 모자라면 조건을 풀어서라도 꼭 놓는다 (심부름 약재가 빠지면 맵을 끝낼 수 없다)
		if ec.size() < errands.size():
			for i in range(3, main_len - 2):
				if not ec.has(i) and tiles[i]["type"] == "empty" and not reserved.has(i) and not inside.has(i):
					ec.append(i)
		if ec.size() < errands.size():
			for i in range(3, main_len - 2):
				if not ec.has(i) and not inside.has(i) and not reserved.has(i) and not occupied.any(func(o): return o[0] == i) \
						and not tiles[i]["type"] in ["walpae", "pojol", "boss", "patient", "talk", "shop", "goal"]:
					tiles[i]["type"] = "empty"
					ec.append(i)
		# 심부름 약재는 꼭 놓여야 하니, 겹치는 약초가 있으면 그 약초를 치우고 놓는다
		for k in errands.size():
			if ec.is_empty():
				break
			var ew: int = int(4 + (k + 0.5) * (main_len - 8) / errands.size())
			var best: int = ec[0]
			for c in ec:
				if absi(c - ew) < absi(best - ew):
					best = c
			tiles[best]["errand"] = errands[k]
			ec.erase(best)
			for j in icons.duplicate():
				if _icons_near(best, j) and tiles[j].get("herb", false):
					tiles[j].erase("herb"); icons.erase(j)
			icons.append(best)
	# ② 나머지 사건(이로운·해로운 칸, 함정 등)은 남은 빈칸에
	var slots: Array = []
	for i in tiles.size():
		if tiles[i]["type"] != "empty" or reserved.has(i) or tiles[i].get("herb", false) or tiles[i].has("errand"):
			continue
		if tiles[i]["main"] and (i < 2 or i > main_len - 3):
			continue
		slots.append(i)
	_shuffle(rng, others)
	_shuffle(rng, slots)
	others = others.filter(func(t): return t != "empty")   # 빈칸 말고 진짜 사건만 (자리가 모자라면 사건이 먼저)
	slots.sort_custom(func(a, b): return int(_behind_char(a, occupied)) < int(_behind_char(b, occupied)))
	slots = slots.filter(func(a): return not _behind_char(a, occupied))
	var k2 := 0
	for sl in slots:
		if k2 >= others.size():
			break
		if _icon_clash(sl, icons, occupied):
			continue
		tiles[sl]["type"] = others[k2]; icons.append(sl); k2 += 1
	# 쉬어 가는 칸(체력 회복)은 시작 근처에 두지 않는다 — 중간쯤~도착 근처로 옮긴다
	var far: float = main_len * 0.45
	for i in tiles.size():
		if tiles[i]["type"] != "rest" or float(dist_start[i]) >= far:
			continue
		var cand: Array = []
		for j in tiles.size():
			if float(dist_start[j]) >= far and tiles[j]["type"] in ["buff", "debuff", "item", "trap", "spike"]:
				cand.append(j)
		if cand.is_empty():
			continue
		var j: int = cand[rng.randi() % cand.size()]
		tiles[i]["type"] = tiles[j]["type"]; tiles[j]["type"] = "rest"
	if stage_cfg.get("no_blockers", false):   # 쥐굴 맵: 굴 앞에서 이미 싸우니 길막이는 없앤다 (다른 칸 자리는 그대로)
		for t in tiles:
			if t["type"] in ["walpae", "pojol"]:
				t["type"] = "empty"
	if rng.randi() % 2 == 1:   # 길을 좌우로 뒤집기
		for t in tiles:
			var x = t["x"]; t["x"] = t["y"]; t["y"] = x
	# 감시꾼은 반드시 자기 칸 위에 (뒤집은 뒤 좌표로 맞춤)
	for g in guards:
		g["x"] = tiles[int(g["at"])]["x"]; g["y"] = tiles[int(g["at"])]["y"]

## 두 칸의 아이콘이 화면에서 맞닿아 겹쳐 보이는가 (바로 옆·앞뒤 칸)
func _icons_near(a: int, b: int) -> bool:
	var ds: int = absi((int(tiles[a]["x"]) + int(tiles[a]["y"])) - (int(tiles[b]["x"]) + int(tiles[b]["y"])))
	var dd: int = absi((int(tiles[a]["x"]) - int(tiles[a]["y"])) - (int(tiles[b]["x"]) - int(tiles[b]["y"])))
	return a != b and ds <= 1 and dd <= 1

## i칸에 아이콘을 놓으면 다른 아이콘이나 인물 그림과 겹치는가
func _icon_clash(i: int, icons: Array, occupied: Array) -> bool:
	for j in icons:
		# 작은 동그라미 표시끼리는 옆 칸이어도 안 겹침, 큰 '약재' 팻말 옆에는 아무것도 두지 않음
		if _icons_near(i, j) and (tiles[j].has("errand") or tiles[i].has("errand")):
			return true
	for o in occupied:
		var ds: int = (int(tiles[o[0]]["x"]) + int(tiles[o[0]]["y"])) - (int(tiles[i]["x"]) + int(tiles[i]["y"]))
		var dd: int = absi((int(tiles[o[0]]["x"]) - int(tiles[o[0]]["y"])) - (int(tiles[i]["x"]) - int(tiles[i]["y"])))
		# 인물 몸·머리 위 표시에 가려지는 뒤 칸, 인물 발치를 가리는 바로 앞 칸
		if o[0] == i or (dd == 0 and ds >= 1 and ds <= 5) or (dd == 1 and ds >= -1 and ds <= 3):   # 머리·어깨 옆까지 넉넉히
			return true
	return false

## a칸의 인물 그림이 b칸(화면 위쪽)을 가리는가
func _covers(a: int, b: int) -> bool:
	var ds: int = (int(tiles[a]["x"]) + int(tiles[a]["y"])) - (int(tiles[b]["x"]) + int(tiles[b]["y"]))
	var dd: int = absi((int(tiles[a]["x"]) - int(tiles[a]["y"])) - (int(tiles[b]["x"]) - int(tiles[b]["y"])))
	return (dd == 0 and ds >= 1 and ds <= 4) or (dd == 1 and ds >= 1 and ds <= 2)

## i칸(사건 아이콘·약초)이 인물 그림에 가려지는가
## 바로 뒤 칸(같은 줄 두 칸 위)은 몸에, 그 뒤 칸은 머리 위 표시에 가려진다
func _behind_char(i: int, occupied: Array) -> bool:
	for o in occupied:
		var ds: int = (int(tiles[o[0]]["x"]) + int(tiles[o[0]]["y"])) - (int(tiles[i]["x"]) + int(tiles[i]["y"]))
		var dd: int = absi((int(tiles[o[0]]["x"]) - int(tiles[o[0]]["y"])) - (int(tiles[i]["x"]) - int(tiles[i]["y"])))
		if dd == 0 and ds == 2:
			return true
	return false

## i칸의 아이콘·약초가 인물 얼굴을 가리는가 (바로 앞 칸)
func _covers_char(i: int, occupied: Array) -> bool:
	for o in occupied:
		var ds: int = (int(tiles[i]["x"]) + int(tiles[i]["y"])) - (int(tiles[o[0]]["x"]) + int(tiles[o[0]]["y"]))
		var dd: int = absi((int(tiles[i]["x"]) - int(tiles[i]["y"])) - (int(tiles[o[0]]["x"]) - int(tiles[o[0]]["y"])))
		if dd == 0 and ds == 2:
			return true
	return false

## i칸이 다른 인물에 가려지거나, i칸 인물이 다른 인물을 가리는가
func _hidden_by_any(i: int, occupied: Array) -> bool:
	for o in occupied:
		if _covers(o[0], i) or _covers(i, o[0]):
			return true
	return false

func _cheb(a: int, b: int) -> int:
	return maxi(absi(int(tiles[a]["x"]) - int(tiles[b]["x"])), absi(int(tiles[a]["y"]) - int(tiles[b]["y"])))

## 인물을 세워도 되는 칸인가: 다른 인물과 사이에 빈칸 하나 이상, 감시꾼끼리는 붉은 칸이 겹치지 않게
## 이 칸을 막으면 출발에서 대문까지 갈 수 없는가 (= 반드시 지나가는 칸)
func _must_pass(skip: int) -> bool:
	if skip == 0 or skip == main_len - 1:
		return false
	var seen := {0: true}
	var q: Array = [0]
	while not q.is_empty():
		var c: int = q.pop_front()
		if c == main_len - 1:
			return false
		for x in tiles[c]["next"]:
			if x != skip and not seen.has(x):
				seen[x] = true; q.append(x)
	return true

func _char_ok(i: int, guard: bool, occupied: Array, reserved: Dictionary, dist_start: Array, gg := 4) -> bool:
	if tiles[i]["type"] != "empty" or reserved.has(i) or dist_start[i] < 3 or dist_goal[i] < 2:
		return false
	for gi in tiles.size():   # 대문 그림 바로 앞에 서면 대문과 겹쳐 보이므로 비워 둠
		if tiles[gi]["type"] == "goal" and _covers(i, gi):
			return false
	for o in occupied:
		var need := gg if (guard and o[1]) else 2   # 감시꾼끼리는 붉은 칸이 겹치지 않게 더 띄움
		if _cheb(i, o[0]) < need:
			return false
	if guard:
		for z in nbrs(i):
			if reserved.has(z) or tiles[z]["type"] in ["start", "goal", "boss"]:
				return false
	return true

func _patient_pic(i: int) -> String:
	if stage_cfg.has("patient_pic"):
		return stage_cfg["patient_pic"]
	return "dutch_sick_man" if i % 2 == 0 else "dutch_sick_woman"

## 화란: 앓는 마을 사람 칸 — 약초나 엽전으로 치료하거나, 지나치면 역병이 번진다
func _treat_patient() -> void:
	if _holes():
		_rat_hole()
		return
	var at := pos
	comp_say("patient")   # 동행(화란의 서휘 등)이 환자 말을 옮겨 준다
	var man: bool = at % 2 == 0
	var pic := _patient_pic(at)
	var who := "앓는 어부" if man else "앓는 여인"
	var text := "골목 담벼락 아래, 어부 하나가 쓰러져 길을 막고 있다.\n이마가 불덩이 같다.\n\n\"물… 물 좀 주시오…\n열이 펄펄 끓어 일어설 수가 없소…\"" if man else "문간에 여인 하나가 주저앉아 길을 막고 있다.\n얼굴이 벌겋게 달아올라 있다.\n\n\"몸이… 불덩이 같아요…\n아이들 밥도 못 해 줬는데…\""
	if stage_cfg.has("patient_pic") or stage_cfg.has("patient_who"):
		who = stage_cfg.get("patient_who", "앓는 사람")
		text = stage_cfg.get("patient_text", "열이… 열이 내리질 않아…")
		var pts: Array = stage_cfg.get("patient_texts", [])
		if pts.size() > 0:
			var nth := 0   # 이 맵에서 몇 번째 환자인지: 같은 글이 두 번 나오지 않게 차례대로
			for z in at:
				if tiles[z]["type"] == "patient": nth += 1
			text = pts[nth % pts.size()]
	if _pt_forced():
		pic = ""
	var forced: bool = _pt_forced()
	if stage_cfg.get("pill_test", false):   # 5장: 빚어 온 환심단을 앓는 백성에게 먹여 본다
		var pres: Array = stage_cfg.get("pill_results", ["숨이 차츰 고르게 돌아왔다."])   # 고르기 없이 약을 시험해 본 결과만 보여 준다
		var pt: PackedStringArray = text.split("\n\n")   # 모습 → 하는 말 → 약 먹인 결과, 세 번에 나누어 대화창으로
		var plines: Array = [{"who": "", "text": pt[0]}]
		if pt.size() > 1:
			plines.append({"who": who, "pic": pic, "text": pt[1].replace("\"", "")})
		plines.append({"who": "", "text": "새로 빚은 환심단을 먹여 시험해 보았다.\n" + pres[at % pres.size()]})
		main.dialog_chain(plines, func():
			_clear(at); main.sfx("good")
			_after_land(false))
		return
	var ch: Array = [{"text": "약초 1개로 탕약을 달여 준다" + ("" if main.herbs >= 1 else " (약초 없음)")},
		{"text": "엽전 3푼으로 약재를 사서 달여 준다" + ("" if main.coins >= 3 else " (엽전 부족)")},
		{"text": "물수건으로 열을 식혀 준다 (남은 시각 -1)" if forced else "갈 길이 바빠 지나친다"}]
	var thanks: String = stage_cfg.get("patient_thanks", "고맙소, 동양 의원님…")
	main.popup_choices(text, ch, func(k: int):
		if k == 0 and main.herbs >= 1:
			main.herbs -= 1
			_clear(at); main.sfx("good")
			main.popup("탕약을 마신 %s의 열이 조금씩 내렸다.\n\"%s\"\n\n(약초 -1)" % [who, thanks], "다행이다", func(): _after_land(false), who, pic)
		elif k == 1 and main.coins >= 3:
			main.coins -= 3
			_clear(at); main.sfx("good")
			main.popup("근처 약재상에서 열 내리는 약재를 사 와 탕약을 달여 먹였다.\n%s가 겨우 웃어 보였다.\n\n(엽전 -3푼)" % who, "다행이다", func(): _after_land(false), who, pic)
		elif k == 2 and forced:
			turns_left = max(0, turns_left - 1)
			_clear(at); main.sfx("good")
			main.popup("찬물에 적신 수건을 몇 번이고 갈아 대며 밤을 새웠다.\n새벽녘, %s의 열이 겨우 내렸다.\n\n(남은 시각 -1)" % who, "다행이다", func(): _after_land(false), who, pic)
		elif k == 2:
			turns_left = max(0, turns_left - 1)
			main.sfx("hurt")
			main.popup("돌아보지 않고 걸음을 재촉했다.\n…등 뒤에서 앓는 소리가 오래 들렸다.\n\n(역병이 번졌다: 남은 시각 -1)", "…", func(): _after_land(false), who, pic)
		else:
			main.popup("가진 것이 모자라 치료할 수 없다.\n다른 방법을 골라야 한다.", "다시 고른다", _treat_patient, who, pic), who, pic)

## 갈림길: 두 갈래 중 하나 고르기
func _choose_way(opts: Array) -> int:
	way_opts = opts
	overlay.queue_redraw()
	_focus(tile_center(pos), true, 0.3)
	hint_label.text = "갈림길입니다. 어느 길로 갈까요?"
	var hidden: Array = []
	for c in card_row.get_children():
		if c.visible:
			c.visible = false; hidden.append(c)
	var sorted := opts.duplicate()
	sorted.sort_custom(func(a, b): return tile_center(a).x < tile_center(b).x)
	var btns: Array = []
	for o in sorted:
		var left: bool = tile_center(o).x < tile_center(pos).x
		var b: Button = main.make_button("◀ 왼쪽 길" if left else "오른쪽 길 ▶", 30)
		b.custom_minimum_size = Vector2(250, 120)
		b.pressed.connect(func(): way_chosen.emit(o))
		card_row.add_child(b)
		btns.append(b)
	var pick: int = await way_chosen
	main.sfx("card_play")
	for b in btns:
		b.queue_free()
	for c in hidden:
		c.visible = true
	way_opts = []
	overlay.queue_redraw()
	return pick

# ── 배치 / 카메라 ───────────────────────────────────────
func _layout() -> void:
	var top := _place_tools()
	var bottom := tray.position.y
	view.position = Vector2(0, top)
	view.size = Vector2(size.x, max(200.0, bottom - top))
	_focus(tile_center(pos), false)

func _clamp_world(p: Vector2) -> Vector2:
	var vs := view.size
	p.x = clamp(p.x, min(0.0, vs.x - world.size.x), 0.0)
	p.y = clamp(p.y, min(0.0, vs.y - world.size.y), 0.0)
	return p

func _focus(target: Vector2, animate := true, dur := 0.45) -> void:
	if view == null or view.size == Vector2.ZERO:
		return
	var want := _clamp_world(view.size / 2.0 - target + Vector2(0, 60))
	if cam_tween and cam_tween.is_valid():
		cam_tween.kill()
	if not animate:
		world.position = want
		return
	cam_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	cam_tween.tween_property(world, "position", want, dur)

func _on_view_input(e: InputEvent) -> void:
	if busy:
		return
	# 터치 끌기는 마우스 움직임으로도 같이 들어와 두 배로 움직였음 → 하나만 사용
	if e is InputEventMouseMotion and (e.button_mask & MOUSE_BUTTON_MASK_LEFT):
		world.position = _clamp_world(world.position + e.relative)

var tools: HBoxContainer

## 버튼 줄을 상태창 바로 밑에 붙이고, 그 아래 위치를 돌려준다
func _place_tools() -> float:
	var y := hud.position.y + hud.size.y + 6
	tools.position = Vector2(8, y)
	tools.size = Vector2(size.x - 16, tools.get_combined_minimum_size().y)
	for b in tools.get_children():
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.custom_minimum_size = Vector2(0, 0)
		for st in ["normal", "hover", "focus"]:
			b.add_theme_stylebox_override(st, main.tex_box("button", 34, 14))
		b.add_theme_stylebox_override("pressed", main.tex_box("button_pressed", 34, 14))
		b.add_theme_font_size_override("font_size", 22)
	return y + tools.size.y + 4

# ── HUD ─────────────────────────────────────────────────
func _build_hud() -> void:
	hud = PanelContainer.new()
	hud.add_theme_stylebox_override("panel", main.bar_style())
	hud.anchor_right = 1.0
	hud.offset_left = 4; hud.offset_right = -4; hud.offset_top = 4
	add_child(hud)
	# 상태창 바로 아래: 약탕관·보따리·상소 버튼 줄
	tools = HBoxContainer.new()
	tools.add_theme_constant_override("separation", 6)
	add_child(tools)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 2)
	hud.add_child(vb)
	var head := HBoxContainer.new()
	vb.add_child(head)
	title_lbl = main.make_label(cfg.get("title", ""), 30, main.GOLD, true)
	title_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(title_lbl)
	var me: Button = main.make_button("내위치로", 24)
	me.custom_minimum_size = Vector2(56, 62)
	tools.add_child(me)
	me.pressed.connect(func(): _focus(tile_center(pos)))
	var menu: Button = main.make_button("메뉴", 24)
	menu.custom_minimum_size = Vector2(84, 62)
	tools.add_child(menu)
	menu.pressed.connect(func():
		if not busy:
			main.open_menu())
	brew_btn = main.make_button("약탕관", 24)
	brew_btn.custom_minimum_size = Vector2(96, 62)
	tools.add_child(brew_btn)
	brew_btn.pressed.connect(func():
		if not busy:
			main.show_brew(_update_hud))
	var bag: Button = main.make_button("보따리", 24)
	bag.custom_minimum_size = Vector2(96, 62)
	tools.add_child(bag)
	bag.pressed.connect(func():
		if not busy:
			main.show_goods())
	var up: Button = main.make_button("상소", 24)
	up.custom_minimum_size = Vector2(96, bag.custom_minimum_size.y)
	tools.add_child(up)
	up.pressed.connect(func():
		if not busy:
			main.show_bag())
	# 1줄: 장 제목 ― 오른쪽에 맵 이름·순서
	var sname: Label = main.make_label(("〈%s〉 만리길" % stage_cfg["name"]) if not main.sub_stage.is_empty() else ("〈%s〉 %d/%d" % [stage_cfg["name"], main.stage_idx + 1, cfg["stages"].size()]), 22, Color("e9c9a0"))
	sname.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	head.add_child(sname)
	# 2줄: 남은 시각 ― 오른쪽에 체력·엽전·약병·약초
	var row := HBoxContainer.new()
	vb.add_child(row)
	clock_lbl = main.make_label("", 26, main.LIGHT, true)
	clock_lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(clock_lbl)
	info_lbl = main.make_label("", 22, main.LIGHT)
	info_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(info_lbl)
	# 심부름 맵: 첫째 줄 오른쪽에 맵 이름 대신 모을 약재와 모은 것 표시
	if stage_cfg.has("errand") or _pt_forced():
		errand_lbl = sname
	_update_hud()

func _update_hud() -> void:
	clock_lbl.text = "남은 시각 %d" % turns_left
	clock_lbl.add_theme_color_override("font_color", main.LIGHT if turns_left > 3 else Color("ff8a70"))
	info_lbl.text = "체력 %d/%d    엽전 %d    약병 %d    약초 %d" % [main.hp, main.max_hp, main.coins, main.potions + main.potions_small, main.herbs]
	if errand_lbl and stage_cfg.has("errand"):
		var parts := []
		var seen := []
		var all_e: Array = stage_cfg["errand"]
		for n in all_e:
			if str(n) in seen:
				continue
			seen.append(str(n))
			var tot: int = all_e.count(n)
			var got: int = errand_names.count(str(n))
			if tot > 1:
				parts.append(("✓ " if got >= tot else "") + "%s %d/%d" % [str(n), mini(got, tot), tot])
			else:
				parts.append(("✓ " if got > 0 else "○ ") + str(n))
		errand_lbl.text = "   ".join(parts)
	elif errand_lbl:   # 환자 맵: 고친 사람 수
		var tot := _pt_total()
		var done := 0
		for i in tiles.size():
			if tiles[i]["type"] == "patient" and cleared.has(i):
				done += 1
		var marks := []
		for k in tot:
			marks.append("✓" if k < done else "○")
		errand_lbl.text = ("쥐굴 막기  %s  (%d/%d)" if _holes() else "치료  %s  (%d/%d)") % [" ".join(marks), done, tot]
	if brew_btn:
		brew_btn.modulate = Color(1.25, 1.15, 0.8) if main.herbs >= main.BREW_HERBS else Color.WHITE

func _build_tray() -> void:
	tray = PanelContainer.new()
	tray.add_theme_stylebox_override("panel", main.bar_style())
	tray.anchor_top = 1.0; tray.anchor_bottom = 1.0; tray.anchor_right = 1.0
	tray.offset_left = 4; tray.offset_right = -4
	tray.offset_top = -384; tray.offset_bottom = -4
	add_child(tray)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 6)
	tray.add_child(vb)
	hint_label = main.make_label("행보 상소를 고르십시오", 26, main.GOLD, true)
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(hint_label)
	card_row = HBoxContainer.new()
	card_row.alignment = BoxContainer.ALIGNMENT_CENTER
	card_row.add_theme_constant_override("separation", 18)
	card_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
	vb.add_child(card_row)

## 맵 배경음: 화란 마을·항구 맵에서는 화란 노래가 끊기지 않고 이어지게
func _map_music() -> String:
	if stage_cfg.has("music"):
		return str(stage_cfg["music"])   # 맵별로 따로 정한 음악
	if _in_holland():
		return "holland_town"   # 화란 장(8장)의 맵은 모두 화란 노래
	return "travel"

func _intro() -> void:
	main.bgm(_map_music())
	busy = true
	_update_hud()
	await get_tree().process_frame
	await get_tree().process_frame
	_layout()
	if pos == 0 and restore.is_empty():
		if not said_start and stage_cfg.get("start_lines", "") != "":   # 맵 첫머리 대화를 먼저 다 하고, 목표는 그 뒤에
			said_start = true
			main.dialog_chain(StoryData.lines(stage_cfg["start_lines"]), func():
				main.last_goal = ""; main.last_dialog_bg = ""   # 이 대화의 장소가 맵 첫 싸움 배경으로 이어지지 않게
				_after_start_lines()
				_start_popup(), 0, str(stage_cfg.get("bg", data.get("bg", ""))))
			return
		await get_tree().create_timer(0.3).timeout
		_start_popup()
		return
	await get_tree().create_timer(0.4).timeout
	_deal()
	busy = false

func _start_popup() -> void:
	# 바로 앞 이야기에서 목표를 이미 보여 줬으면 다시 띄우지 않는다 (두 번 나오지 않게)
	var g: String = "" if main.last_goal != "" else str(stage_cfg.get("goal", ""))
	main.last_goal = ""
	var txt := "〈%s〉" % stage_cfg["name"]
	if g != "":
		txt += "\n\n【목표】\n" + _wrap_even(main.fmt(g), 21)
	if shoes_used:
		txt += "\n\n(새 짚신을 신었다: 남은 시각 +3)"
	var go := func():
		busy = false
		_deal()
	if main.chapter == 1 and main.stage_idx == 0 and main.sub_stage.is_empty():   # 감시칸 설명은 첫 맵에서만, 목표 뒤에 따로
		main.popup(txt, "다음", func():
			main.popup("붉은 칸은 감시꾼의 눈길입니다. 그 칸에서 멈추면 들킵니다.\n남은 시각 안에 대문까지 가십시오.", "출발", go, "", "", "", true),
			cfg.get("title", ""), "", "", true)
	else:
		main.popup(txt, "출발", go, cfg.get("title", ""), "", "", true)

## 낱말이 중간에서 끊기지 않게 한 줄 max_c 글자 안팎으로 직접 줄바꿈
## 목표 글: 줄바꿈을 새로 잡아 출발 칸 폭에 맞게 고르게 나눈다 (한 단어만 남는 줄이 없게)
func _wrap_even(t: String, max_c: int) -> String:
	var flat := " ".join(t.replace("\n", " ").split(" ", false))
	var n := int(ceil(float(flat.length()) / max_c))
	if n <= 1:
		return flat
	var target := int(ceil(float(flat.length()) / n))
	var out: Array = []
	var cur := ""
	for w in flat.split(" ", false):
		if cur != "" and cur.length() + 1 + w.length() > target + 2 and out.size() < n - 1:
			out.append(cur); cur = w
		else:
			cur = w if cur == "" else cur + " " + w
	out.append(cur)
	return "\n".join(out)

func _wrap_words(t: String, max_c: int) -> String:
	var out: Array = []
	for para in t.split("\n"):
		var cur := ""
		for w in para.split(" ", false):
			if cur != "" and cur.length() + 1 + w.length() > max_c:
				out.append(cur); cur = w
			else:
				cur = w if cur == "" else cur + " " + w
		out.append(cur)
	return "\n".join(out)

func get_state() -> Dictionary:
	return {"seed": map_seed, "pos": pos, "turns": turns_left, "herbs": herbs_got, "talk_idx": talk_idx,
		"holes_fought": holes_fought, "cleared": cleared.keys(), "guards_done": guards_done.keys(), "visited": visited.keys(), "errand": errand_names, "days_left": turns_left}

func place_name() -> String:
	return stage_cfg.get("name", "")

var said_start := false
func _after_start_lines() -> void:   # 맵 첫머리 대화에서 옷을 갈아입었으면 말 그림도 바꾼다
	if token_pic and is_instance_valid(token_pic) and not stage_cfg.has("token") and stage_cfg.get("hero_chibi", "") == "" and main.disguised():
		var t = main.chibi_only("hero_disguise")
		if t != null:
			token_pic.texture = t
func _deal() -> void:
	if not said_start and stage_cfg.get("start_lines", "") != "" and visited.size() <= 1:   # 맵 첫걸음 전에 정해 둔 대화
		said_start = true
		main.dialog_chain(StoryData.lines(stage_cfg["start_lines"]), _after_start_lines)
	if not said_start and (follower == null or follower.visible):   # 동행이 보일 때 말주머니로
		said_start = true
		comp_say("start_nl" if main.chapter == 8 and main.companion() == "seohwi" else "start")
	for c in card_row.get_children():
		c.queue_free()
	for i in 3:
		var v: int = STEP_VALUES.pick_random()
		var b: Button = main.step_card(v, 186, 282)
		b.modulate.a = 0.0
		card_row.add_child(b)
		b.pressed.connect(func(): _play(v, b))
		b.pivot_offset = Vector2(93, 141)
		b.scale = Vector2(0.8, 0.8)
		var tw := create_tween().set_parallel()
		tw.tween_property(b, "modulate:a", 1.0, 0.28).set_delay(0.1 + i * 0.15)
		tw.tween_property(b, "scale", Vector2.ONE, 0.28).set_delay(0.1 + i * 0.15).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	hint_label.text = "행보 상소를 고르십시오 · 대문까지 %d칸" % dist_goal[pos]

# ── 이동 ────────────────────────────────────────────────
## 환자 돌보는 맵: 환자는 그림 없이 약탕기 칸으로, 길을 막아 꼭 치료하게
func _pt_forced() -> bool:
	return int(stage_cfg.get("patients", 0)) > 0

func _holes() -> bool:
	return stage_cfg.get("holes", false)

## 쥐굴 맵: 굴 앞에 서면 (앞의 세 굴은) 쥐 떼와 싸운 뒤 막는다
func _rat_hole() -> void:
	var at := pos
	if holes_fought < int(stage_cfg.get("hole_fights", 3)):
		main.sfx("alarm")
		main.popup("골목 담벼락 밑에 시커먼 쥐굴이 뚫려 있다.\n다가서자 굴 안에서 찍찍거리는 소리가\n쏟아져 나왔다! 붉은 눈의 쥐 떼가\n굴 밖으로 몰려나온다.", "맞서 싸운다", func():
			main.start_battle("rat", func():
				holes_fought += 1
				_plug_hole(at, "쥐 떼를 몰아내자, 굴 안이 조용해졌다.\n이제 굴을 막을 차례다.")), "쥐굴", GameData.ENEMIES["rat"]["sprite"])
	else:
		_plug_hole(at, "골목 끝 담벼락 밑에 또 하나의 쥐굴이 있다.\n귀를 대 보니 안은 조용하다.\n쥐들은 모두 빠져나간 모양이다.\n쥐들이 돌아오기 전에 막아야 한다.")

func _plug_hole(at: int, text: String) -> void:
	var ch: Array = [{"text": "짚과 흙을 이겨 굴을 꽉 메운다 (남은 시각 -1)"},
		{"text": "약초 1개를 태워 연기를 불어넣고 굴을 막는다" + ("" if main.herbs >= 1 else " (약초 없음)")}]
	main.popup_choices(text, ch, func(k: int):
		var how := ""
		if k == 1 and main.herbs >= 1:
			main.herbs -= 1
			how = "약초를 태운 매운 연기를 굴 안 깊이 불어넣고,\n돌멩이와 흙으로 입구를 단단히 막았다.\n\n(약초 -1)"
		else:
			turns_left = max(0, turns_left - 1)
			how = "짚과 흙을 물에 이겨 굴 입구를 꽉 메우고,\n발로 꾹꾹 다져 놓았다.\n\n(남은 시각 -1)"
		_clear(at); main.sfx("good")
		var done := 0
		for i in tiles.size():
			if tiles[i]["type"] == "patient" and cleared.has(i):
				done += 1
		main.popup("%s\n\n쥐굴을 막았다! (%d/%d)" % [how, done, _pt_total()], "좋아", func(): _after_land(false), "쥐굴"))

func _pt_total() -> int:
	var n := 0
	for t in tiles:
		if t["type"] == "patient":
			n += 1
	return n

func _blocks(i: int) -> bool:
	if tiles[i]["type"] == "talk" and stage_cfg.get("talks_block", false):
		return not cleared.has(i)   # 왕진 맵: 마을 사람 앞에서 꼭 멈춰 선다
	if tiles[i]["type"] == "patient" and _pt_forced():
		return not cleared.has(i)   # 꼭 고쳐야 하는 환자: 지나가지 못하고 멈춰 선다
	if _errand_stops() and tiles[i].has("errand") and not _errand_taken(i):
		return true   # 마포 장터: 인삼 파는 약재전 앞에서 꼭 멈춰 선다
	return tiles[i]["type"] in BLOCKERS and not cleared.has(i)

func _play(steps: int, chosen: Button) -> void:
	if busy:
		return
	busy = true
	main.sfx("card_play")
	for c in card_row.get_children():
		c.disabled = true
		if c != chosen:
			create_tween().tween_property(c, "modulate:a", 0.25, 0.25)
	var lift := create_tween().set_parallel()
	lift.tween_property(chosen, "scale", Vector2(1.12, 1.12), 0.25).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await lift.finished
	await get_tree().create_timer(0.2).timeout
	turns_left -= 1
	_update_hud()
	hint_label.text = "%s 걸음 나아갑니다…" % main.STEP_WORD[steps]
	_focus(tile_center(pos), true, 0.3)
	await get_tree().create_timer(0.3).timeout
	for s in steps:
		var nx: Array = tiles[pos]["next"]
		if nx.is_empty():
			break
		var nxt: int = nx[0]
		if nx.size() > 1:
			nxt = await _choose_way(nx)
		pos = nxt
		visited[pos] = true
		if not _errand_stops():   # 인삼 고르기·약재전에서 사는 맵은 칸에 멈춰 선 뒤에 고른다
			await _pick_errand(pos)
		var target := tile_center(pos)
		_focus(target, true, HOP_TIME + STEP_PAUSE)
		if follower:
			# 동행도 주인공처럼 통통 뛰며 한 칸 뒤를 따라온다
			var fto := tile_center(_behind(pos))
			follower.visible = true
			var ftw := create_tween()
			ftw.tween_property(follower, "position", follower.position.lerp(fto, 0.5) - Vector2(0, 40), HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
			ftw.tween_property(follower, "position", fto, HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			if follower.get_child_count() > 0:
				var fpic: Control = follower.get_child(0)
				fpic.pivot_offset = Vector2(fpic.size.x / 2.0, fpic.size.y)
				ftw.tween_property(fpic, "scale", Vector2(1.08, 0.92), 0.06)
				ftw.tween_property(fpic, "scale", Vector2.ONE, 0.08)
		if follower2:
			var b2 := _behind(_behind(pos))
			var fto2 := tile_center(b2)
			if b2 != _behind(pos):
				follower2.visible = true
			var ftw2 := create_tween()
			ftw2.tween_property(follower2, "position", follower2.position.lerp(fto2, 0.5) - Vector2(0, 40), HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
			ftw2.tween_property(follower2, "position", fto2, HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			var fpic2: Control = follower2.get_child(0)
			fpic2.pivot_offset = Vector2(fpic2.size.x / 2.0, fpic2.size.y)
			ftw2.tween_property(fpic2, "scale", Vector2(1.08, 0.92), 0.06)
			ftw2.tween_property(fpic2, "scale", Vector2.ONE, 0.08)
		var tw := create_tween()
		tw.tween_property(token, "position", token.position.lerp(target, 0.5) - Vector2(0, 40), HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
		tw.tween_property(token, "position", target, HOP_TIME * 0.5).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		tw.tween_callback(func(): main.sfx("step", -4.0))
		tw.tween_property(token_pic, "scale", Vector2(1.08, 0.92), 0.06)
		tw.tween_property(token_pic, "scale", Vector2.ONE, 0.08)
		await tw.finished
		overlay.queue_redraw()
		await get_tree().create_timer(STEP_PAUSE).timeout
		if _blocks(pos):
			break
	if not cleared.has(pos) and ((tiles[pos]["type"] == "patient" and _pt_forced()) or (tiles[pos]["type"] == "talk" and stage_cfg.get("talks_block", false))):
		turns_left += 1   # 환자·마을 사람 앞에서 멈춰 선 걸음은 시각을 쓰지 않는다
		_update_hud()
	if _errand_stops() and tiles[pos].has("errand") and not _errand_taken(pos):
		turns_left += 1   # 약재전 앞에서 멈춰 선 걸음도 시각을 쓰지 않는다
		_update_hud()
		await _pick_errand(pos)
	await get_tree().create_timer(0.35).timeout
	_pick_herb(pos)  # 약초는 그 칸에 딱 멈춰야 얻는다
	_resolve()

## 약초가 넉넉해지면 약탕관 버튼을 반짝이며 알려 줌
func _brew_hint() -> void:
	var l: Label = main.ink_text(main.make_label("탕약을 달일 수 있어요!", 30, main.GOLD, true), 8)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# 메뉴 버튼 줄 바로 아래, 반투명 띠 위에 (지도와 겹쳐도 잘 보이게)
	var band := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.08, 0.05, 0.03, 0.72)
	sb.content_margin_top = 6; sb.content_margin_bottom = 6
	band.add_theme_stylebox_override("panel", sb)
	band.mouse_filter = Control.MOUSE_FILTER_IGNORE
	band.add_child(l)
	add_child(band)
	band.size = Vector2(size.x, band.get_combined_minimum_size().y)
	band.position = Vector2(0, tools.position.y + tools.size.y + 6)
	var lt := create_tween()
	lt.tween_interval(3.4)
	lt.tween_property(band, "modulate:a", 0.0, 0.6)
	lt.tween_callback(band.queue_free)
	if brew_btn:
		brew_btn.pivot_offset = brew_btn.size / 2.0
		var tw := create_tween().set_loops(3)
		tw.tween_property(brew_btn, "scale", Vector2(1.15, 1.15), 0.25)
		tw.tween_property(brew_btn, "scale", Vector2.ONE, 0.25)

var errand_names: Array = []
## 같은 약재를 여러 개 모으는 심부름도 있다 (예: 인삼 다섯 뿌리): 길 순서대로 앞의 것부터 주운 것으로 센다
func _errand_taken(i: int) -> bool:
	if not tiles[i].has("errand"):
		return false
	var nm := str(tiles[i]["errand"])
	var before := 0
	for j in i:
		if tiles[j].has("errand") and str(tiles[j]["errand"]) == nm:
			before += 1
	return errand_names.count(nm) > before

func _errand_stops() -> bool:   # 심부름 칸에서 꼭 멈춰 서는 맵 (인삼 고르기·약재전에서 값 치르기)
	return stage_cfg.get("errand_pick", false) or stage_cfg.get("errand_stop", false)

func _pick_errand(i: int) -> void:
	if not tiles[i].has("errand") or _errand_taken(i):
		return
	if stage_cfg.get("errand_pick", false):   # 마포 장터: 진짜 인삼을 골라내야 얻는다
		await _ginseng_pick(errand_names.size() + 1, stage_cfg.get("errand", []).size())
	errand_names.append(str(tiles[i]["errand"]))
	main.sfx("item")
	var n: Node = ent_nodes[i].get_node_or_null("Errand")
	# 장터에서 사는 약재는 값을 치른다 (돈이 모자라면 있는 만큼만 — 나머지는 외상)
	var prices: Dictionary = stage_cfg.get("errand_price", {})
	var nm := str(tiles[i]["errand"])
	if prices.has(nm) and n:
		var price: int = int(prices[nm])
		var pay: int = mini(price, main.coins)
		main.coins -= pay
		_update_hud()
		var msg := "%s 값 -%d푼" % [nm, pay]
		if pay < price:
			msg += "\n(모자란 %d푼은 외상)" % (price - pay)
		var pl: Label = main.make_label(msg, 26, main.GOLD, true)
		pl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		pl.add_theme_color_override("font_outline_color", Color(0.1, 0.06, 0.03))
		pl.add_theme_constant_override("outline_size", 8)
		pl.position = n.position + Vector2(-60, -30)
		ent_nodes[i].add_child(pl)
		var ptw := create_tween().set_parallel()
		ptw.tween_property(pl, "position:y", pl.position.y - 30, 3.2)
		ptw.tween_property(pl, "modulate:a", 0.0, 0.8).set_delay(2.6)
		ptw.chain().tween_callback(pl.queue_free)
	if n:
		var tw := create_tween().set_parallel()
		tw.tween_property(n, "position:y", n.position.y - 60, 0.4)
		tw.tween_property(n, "modulate:a", 0.0, 0.4)
	_update_hud()

var follower: Control = null
var follower2: Control = null

func _is_companion_pic(pic: String) -> bool:
	var comp: String = main.companion()
	if comp == "" or pic == "":
		return false
	var cpic: String = StoryData.COMPANION.get(comp, {}).get("pic", comp)
	var same := [comp, cpic, main.CHIBI_OF.get(cpic, cpic)]
	if comp == "seohwi":
		same += ["seohwi_return", "seohwi_dutch", "seohwi_podo", "seohwi_chief", "seohwi_bujang", "seohwi_sad", "seohwi_dutch_sad", "seohwi_return_sad"]
	if comp.begins_with("darae"):
		same += ["friend", "darae_adult", "friend_worried"]
	if comp == "dogyeol":
		same += ["jongsagwan", "dogyeol", "jongsagwan_blush"]
	return pic in same or pic.begins_with(cpic + "_")
## 동료는 한 칸 뒤(지나온 칸)에 선다
func _behind(i: int) -> int:
	var pv: Array = tiles[i]["prev"]
	for p in pv:
		if visited.has(p):
			return p
	return pv[0] if not pv.is_empty() else i

## 동료의 짧은 한마디 (말풍선, 진행을 멈추지 않음)
func comp_say(kind: String) -> void:
	var own: Array = stage_cfg.get("comp_lines", {}).get("start" if kind == "start_nl" else kind, [])   # 이 맵에서만 쓰는 동행 한마디
	var t: String = own.pick_random() if not own.is_empty() else main.comp_line(kind)
	if t == "":
		return
	var c: Dictionary = StoryData.COMPANION.get(main.companion(), {})
	if follower and follower.visible:
		_bubble(follower, t)
		return
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", main.plaque_style())
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var l: Label = main.make_label(main.space_wrap("%s: %s" % [c.get("name", ""), t], 24, 540.0), 24, main.GOLD, true)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(560, 0)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.add_child(l)
	p.anchor_left = 0.5; p.anchor_right = 0.5
	p.offset_left = -300; p.offset_right = 300; p.offset_top = (view.position.y + 12 if view else 250.0)
	p.grow_horizontal = Control.GROW_DIRECTION_BOTH
	add_child(p)
	var tw := create_tween()
	tw.tween_interval(2.4)
	tw.tween_property(p, "modulate:a", 0.0, 0.5)
	tw.tween_callback(p.queue_free)

## 따라오는 동행 머리 위 말주머니
var bubble_node: Control

func _bubble(who: Control, text: String) -> void:
	if bubble_node and is_instance_valid(bubble_node):
		bubble_node.queue_free()
	var root := Control.new()
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.z_index = 100
	root.z_as_relative = false
	var p := PanelContainer.new()
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("fbf3e0")
	sb.border_color = Color("5a3a22")
	sb.set_border_width_all(3)
	sb.set_corner_radius_all(18)
	sb.content_margin_left = 16; sb.content_margin_right = 16
	sb.content_margin_top = 10; sb.content_margin_bottom = 10
	p.add_theme_stylebox_override("panel", sb)
	var l: Label = main.make_label(text, 22, main.INK)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# 말 길이에 맞춘 폭: 짧으면 딱 그만큼, 길면 420에서 줄바꿈
	var w: float = 0.0
	for ln in text.split("\n"):
		w = max(w, l.get_theme_font("font").get_string_size(ln, HORIZONTAL_ALIGNMENT_LEFT, -1, 22).x)
	if w > 420.0:
		# 대화창과 같은 방식: 줄 수는 가장 적게, 줄 길이는 고르게, 뒤에 자리가 모자라면 낱말째 다음 줄로
		l.text = main.space_wrap(text, 22, 420.0)
	p.add_child(l)
	root.add_child(p)
	# 꼬리
	var tail := Polygon2D.new()
	tail.polygon = PackedVector2Array([Vector2(-12, -MAP_H - 21), Vector2(12, -MAP_H - 21), Vector2(0, -MAP_H - 2)])
	tail.color = Color("fbf3e0")
	root.add_child(tail)
	var edge := Line2D.new()
	edge.points = PackedVector2Array([Vector2(-12, -MAP_H - 20), Vector2(0, -MAP_H - 2), Vector2(12, -MAP_H - 20)])
	edge.width = 3; edge.default_color = Color("5a3a22")
	root.add_child(edge)
	who.add_child(root)
	bubble_node = root
	root.modulate.a = 0.0
	await get_tree().process_frame   # 줄바꿈된 실제 높이를 잰 뒤 꼬리 위에 올린다
	if not is_instance_valid(p):
		return
	p.size = p.get_combined_minimum_size()
	p.position = Vector2(-p.size.x / 2.0, -MAP_H - p.size.y - 18)
	var tw := create_tween()
	tw.tween_property(root, "modulate:a", 1.0, 0.2)
	tw.tween_interval(2.8)
	tw.tween_property(root, "modulate:a", 0.0, 0.4)
	tw.tween_callback(root.queue_free)

func _pick_herb(i: int) -> void:
	var t: Dictionary = tiles[i]
	if not t.get("herb", false) or ent_nodes[i].get_node_or_null("Herb") == null:
		return
	var h: Control = ent_nodes[i].get_node("Herb")
	h.name = "HerbTaken"
	herbs_got += 1
	main.stat_add("herbs")
	if herbs_got == 1:
		comp_say("herb")
	var before_h: int = main.herbs
	main.herbs = mini(main.herbs + 1, main.HERB_MAX)   # 한 칸에 1개, 약탕관에는 12개까지
	main.coins += 2
	if before_h < main.BREW_HERBS and main.herbs >= main.BREW_HERBS:
		_brew_hint()
	main.sfx("item")
	var tw := create_tween().set_parallel()
	tw.tween_property(h, "position:y", h.position.y - 60, 0.4)
	tw.tween_property(h, "modulate:a", 0.0, 0.4)
	_update_hud()

const WHO_PIC := {"약재 상인": "yakjae", "엿장수": "yeotjangsu", "주막 주모": "jumo", "주모": "jumo", "물장수": "jigekkun", "지게꾼": "jigekkun", "약초 캐는 할머니": "village_halmeoni",
	"포졸": "pojol", "백성": "addict", "다래": "friend", "순라꾼": "sunra", "청나라 약재상": "yakjae", "항구 주모": "jumo", "나무꾼": "jigekkun"}

## 이 칸에서 만날 사람 (칸마다 정해져 있어 맵에 미리 보인다)
## 한 맵에 같은 인물은 한 번만 (약재 장수 가게가 있으면 약재 장수 대화는 빼고)
var _talk_cache := {}
func _talk_who(tk: Dictionary) -> String:
	var w: String = tk.get("who", "")
	var p: String = tk.get("pic", WHO_PIC.get(w, w))
	return main.CHIBI_OF.get(p, p)   # 걱정 얼굴(yakjae_concern 등)도 같은 사람으로 쳐서, 보따리장수와 겹치지 않게

func _talk_at(i: int) -> Dictionary:
	if _talk_cache.has(i):
		return _talk_cache[i]
	var pool: Array = stage_cfg["talks"] if stage_cfg.has("talks") else (PODO_TALKS if stage_cfg.has("me_name") else StoryData.talks(main.chapter))
	if main.companion() != "seohwi" and not stage_cfg.has("me_name"):   # 서휘가 다른 곳에 있는 맵엔 서휘가 서 있지 않게
		var p2: Array = pool.filter(func(t): return t.get("who", "") != "서휘")
		if not p2.is_empty():
			pool = p2
	var used := {}
	for t in tiles:
		if t["type"] == "shop":
			used["yakjae"] = true
	var k := 0
	# 한양 밤 맵에선 가끔 순라꾼이 말 거는 사람으로 한 명 끼어든다
	var sunra: bool = not stage_cfg.has("talks") and not stage_cfg.has("me_name") and _in_hanyang() and randf() < 0.4
	for j in tiles.size():
		if tiles[j]["type"] != "talk":
			continue
		if sunra and k == 0:
			_talk_cache[j] = SUNRA_TALKS.pick_random()
			k += 1
			continue
		var base: int = main.stage_idx * 3 + k
		var pick: Dictionary = pool[base % pool.size()]
		for n in pool.size():
			var c: Dictionary = pool[(base + n) % pool.size()]
			if not used.has(_talk_who(c)):
				pick = c
				break
		used[_talk_who(pick)] = true
		_talk_cache[j] = pick
		k += 1
	return _talk_cache.get(i, pool[0])

func _resolve() -> void:
	var t: String = tiles[pos]["type"]
	if cleared.has(pos):
		t = "empty"
	match t:
		"walpae", "pojol":
			var eid := _enemy_id(t)
			var e: Dictionary = GameData.ENEMIES[eid]
			var idx := pos
			main.sfx("alarm")
			var podo: bool = stage_cfg.has("me_name")   # 서휘가 주인공인 맵(포도청 수련)
			var bl: String = (PODO_LINES if podo else BLOCK_LINES).get(eid, "%s 길을 막아섰다!" % main.josa(e["name"], "이", "가"))
			if _on_deck() and SEA_BLOCK_LINES.has(eid):
				bl = SEA_BLOCK_LINES[eid]
			var bparts: PackedStringArray = bl.split("\n", false, 1)
			# 상황 설명은 이름 없이, 따옴표 대사만 그 사람 이름으로
			# 상황 설명은 그림 없이 (그림이 있으면 그 사람이 말하는 것처럼 보임)
			var talk: Array = [{"who": "", "text": bparts[0]}]
			if bparts.size() > 1:
				talk.append({"who": e["name"], "pic": e["sprite"], "text": bparts[1].replace("\"", "")})
			var disg: bool = main.disguised()
			var replies: Array = PODO_REPLY.get(eid, PODO_REPLY["_"]) if podo else BLOCK_REPLY.get(eid, BLOCK_REPLY["_"])
			if _on_deck() and SEA_BLOCK_REPLY.has(eid):
				replies = SEA_BLOCK_REPLY[eid]
			var wander: bool = stage_cfg.get("wander", false)   # 허 의원을 잃고 방황하는 밤길: 주인공은 대꾸 없이 싸우기만 한다
			if wander:
				replies = [{"who": "{alias}", "pic": "hero_disguise_sad", "text": "……"},
					{"who": "왈패", "pic": "walpae", "text": "…뭐야, 대꾸도 안 해?\n이게 사람을 무시하나!"}]
			for ln in replies:
				var l2: Dictionary = ln.duplicate()
				if not str(l2["who"]).begins_with("{") and l2["who"] != "서휘":
					# 상대 대사는 실제로 길을 막은 그 적의 이름·그림으로
					l2["who"] = e["name"]; l2["pic"] = e["sprite"]
				if not disg and not podo:
					l2["who"] = l2["who"].replace("{alias}", "{name}")
					l2["pic"] = l2["pic"].replace("hero_disguise", "hero_girl" if main.hero_pose() == "hero_girl" else "hero")
				talk.append(l2)
			var fight := func():
				main.start_battle(eid, func():
					_clear(idx)
					_after_land(true))
			main.dialog_chain(talk, func():
				if main.goods_count("smoke") > 0:
					main.popup_choices("연막 주머니가 %d개 있다.\n연막을 터뜨리고 몰래 지나갈까?" % main.goods_count("smoke"),
						[{"text": "연막을 쓴다"}, {"text": "맞서 싸운다"}], func(k: int):
							if k == 0:
								main.use_goods("smoke")
								main.sfx("good")
								main.popup("펑! 매캐한 연기 속에서 %s의 곁을 빠져나갔다." % e["name"], "계속", func():
									_clear(idx)
									_after_land(false), "연막 주머니")
							else:
								fight.call(), "전투", e["sprite"])
				else:
					main.popup("" if wander else "피할 길이 없다. 맞서 싸우자!", "맞서 싸운다", fight, "전투", e["sprite"]))
			return
		"boss":
			var nd: Dictionary = tiles[pos]
			var idx := pos
			main.sfx("alarm")
			main.dialog_chain(StoryData.lines(nd.get("pre", "")), func():
				main.start_battle(nd["battle"], func():
					_clear(idx)
					main.dialog_chain(StoryData.lines(nd.get("post", "")), func(): _after_land(true)), {"lose_ok": nd.get("lose_ok", false)}))
			return
		"spike":
			main.hp = max(1, main.hp - 6)
			main.sfx("hurt")
			_shake()
			main.popup("숨겨진 죽창 함정을 밟았다!\n\n(체력 -6)", "이를 악물고 간다", func(): _after_land(false), "함정")
			return
		"talk":
			_clear(pos)
			var talk: Dictionary = _talk_at(pos)
			talk_idx += 1
			main.stat_add("talks")
			main.sfx("coin" if talk.has("coin") else "item")
			main.talk_chain(talk, func(): _after_land(false))
			return
		"patient":
			_treat_patient()
			return
		"item":
			_clear(pos)
			main.potions += 1
			main.sfx("item")
			if _on_deck():
				main.popup(GameData.SEA_ITEM, "챙긴다", func(): _after_land(false), "약상자")
			else:
				main.popup(("구석에서" if stage_cfg.has("place") else "길가에서" if _in_town() or _abroad() else "길섶에서") + " 약초 주머니를 주웠다!\n곧 약병 하나로 달여 냈다.\n\n(약병 +1)", "챙긴다", func(): _after_land(false), "약초")
			return
		"buff":
			_clear(pos); _apply_event(_deck_ev(_pick_ev(GameData.PLACE_EV[stage_cfg["place"]][0] if stage_cfg.has("place") else GameData.SEA_BUFFS if _on_deck() else (GameData.HOLLAND_BUFFS if _in_holland() else GameData.ABROAD_BUFFS if _abroad() else GameData.BUFFS)))); return
		"debuff":
			_clear(pos); _apply_event(_deck_ev(_pick_ev(GameData.PLACE_EV[stage_cfg["place"]][1] if stage_cfg.has("place") else GameData.SEA_DEBUFFS if _on_deck() else (GameData.HOLLAND_DEBUFFS if _in_holland() else GameData.ABROAD_DEBUFFS if _abroad() else GameData.DEBUFFS)))); return
		"trap":
			comp_say("trap")
			_clear(pos)
			var tp: Array = GameData.PLACE_EV[stage_cfg["place"]][2] if stage_cfg.has("place") else GameData.SEA_TRAPS if _on_deck() else (GameData.HOLLAND_TRAPS if _in_holland() else GameData.ABROAD_TRAPS if _abroad() else GameData.TRAPS)
			_apply_event(_deck_ev(_pick_ev(tp))); return
		"rest":
			_clear(pos); _apply_event(main.rest_event(data.get("bg", ""))); return
		"shop":
			main.popup("보따리를 짊어진 약재 장수가 길가에 짐을 풀었다.\n약재와 물건을 사고팔 수 있다.", "둘러본다", func():
				main.open_shop(func(): _after_land(false), "보따리장수", data.get("bg", "jangteo")), "보따리장수", "yakjae", data.get("bg", "jangteo"))
			return
		"goal":
			_stage_clear()
			return
	_after_land(false)

## 사건 뒤: 감시꾼 눈길 확인 → 차례 끝
func _after_land(_fought: bool) -> void:
	_update_hud()
	for gi in guards.size():
		if guards_done.has(gi):
			continue
		if pos in guards[gi]["zone"].map(func(z): return int(z)):
			var eid := _enemy_id(guards[gi]["kind"])
			var e: Dictionary = GameData.ENEMIES[eid]
			var g := gi
			if main.goods_count("hat") > 0:
				main.use_goods("hat")
				main.popup("감시꾼의 눈길이 스쳤지만…\n삿갓을 깊이 눌러써서 들키지 않았다!", "휴…", func(): _end_turn(), "삿갓 그늘")
				return
			main.sfx("alarm")
			main.stat_add("spotted")
			_alert(gi)
			main.popup("들켰다!\n%s 이쪽을 노려보며 다가온다." % main.josa(e["name"], "이", "가"), "맞서 싸운다", func():
				var fight := func():
					main.start_battle(eid, func():
						guards_done[g] = true
						create_tween().tween_property(guard_nodes[g], "modulate:a", 0.0, 0.4)
						overlay.queue_redraw()
						_end_turn())
				main.dialog_chain(_spot_talk(eid, g), fight), "전투", e["sprite"])
			return
	_end_turn()

## 빨간 칸에서 들켰을 때의 대화: 적 이름·그림과 주인공 옷차림(남장/평소/어른)을 지금 상황에 맞춘다
func _spot_talk(eid: String, g: int) -> Array:
	var e: Dictionary = GameData.ENEMIES[eid]
	if stage_cfg.has("me_name"):   # 서휘가 주인공인 맵
		return PODO_REPLY.get(eid, PODO_REPLY["_"])
	if stage_cfg.get("wander", false):   # 허 의원을 잃고 방황하는 밤길: 대꾸 없이
		return [{"who": e["name"], "pic": e["sprite"], "text": "어이, 거기! 사람 말이 안 들려?"},
			{"who": "{name}", "pic": "hero_sad", "text": "……"},
			{"who": e["name"], "pic": e["sprite"], "text": "…이게 사람을 무시하나!"}]
	var key: String = eid + "_deck" if _on_deck() and SPOT_REPLY.has(eid + "_deck") else eid
	key = stage_cfg.get("spot", key)   # 이 맵에서만 쓰는 대화
	var sp: Array = SPOT_REPLY.get(key, [])
	if sp.is_empty():
		return []
	var out: Array = []
	for ln in sp[g % sp.size()]:
		var l2: Dictionary = ln.duplicate()
		if l2["who"] == "E":
			l2["who"] = e["name"]; l2["pic"] = e["sprite"]
		elif not main.disguised():
			l2["who"] = str(l2["who"]).replace("{alias}", "{name}")
			l2["pic"] = str(l2["pic"]).replace("hero_disguise", "hero_girl" if main.hero_pose() == "hero_girl" else "hero")
		out.append(l2)
	return out

func _alert(gi: int) -> void:
	var n: Control = guard_nodes[gi]
	var tw := create_tween()
	tw.tween_property(n, "position:y", n.position.y - 24, 0.12)
	tw.tween_property(n, "position:y", n.position.y, 0.12)

func _shake() -> void:
	var tw := create_tween()
	tw.tween_property(token, "position:x", token.position.x + 10, 0.05)
	tw.tween_property(token, "position:x", token.position.x - 10, 0.08)
	tw.tween_property(token, "position:x", token.position.x, 0.05)

## 좋은 일·나쁜 일 고르기: 서휘가 주인공인 맵에서는 다래·의원님 이야기를 빼고
## 한양 도성 안의 밤 맵인지 (순라꾼은 밤에 통금을 살피므로 밤 맵에만)
func _in_hanyang() -> bool:
	var b: String = str(stage_cfg.get("bg", data.get("bg", "")))
	return b in ["alley", "stream", "stream_clear", "namsan_night", "palace_night"]

const SUNRA_TALKS := [
	{"who": "순라꾼", "pic": "sunra", "text": "밤이 깊었소. 곧 인경이 울리오.\n그 전에 볼일 마치고 어서 들어가시오.\n…발치에 엽전이 떨어졌구려. 챙겨 가시오.", "coin": 1},
	{"who": "순라꾼", "pic": "sunra", "text": "요즘 밤마다 골목에 수상한 그림자가 돈다오.\n혼자 다니지 말고, 이 호신 부적이라도 지니고 가시오.", "good": "charm"},
	{"who": "순라꾼", "pic": "sunra", "text": "순찰 돌다 길에서 주운 약초 주머니요.\n약 다루는 사람한테 주는 게 낫겠소.", "gift": "약초 주머니", "herb": 2},
]

## 화란 땅 맵인지 (8장 전부, 마지막 장의 화란 맵들)
func _in_holland() -> bool:
	var b: String = str(stage_cfg.get("bg", data.get("bg", "")))
	return main.chapter == 8 or b.begins_with("holland") or b.begins_with("dutch_") or b in ["mill_moon", "tulip_field"]   # 화란 그림은 이름으로 알아본다 (새 그림이 늘어도 빠지지 않게)

## 도착 칸의 문: 화란 땅에서는 화란식 벽돌문 (그림이 아직 없으면 원래 문)
func _gate_art() -> String:
	var dutch := "res://assets/ui/tiles/deco_gate_dutch.png"
	var b: String = str(stage_cfg.get("bg", data.get("bg", "")))
	if _in_holland() and ResourceLoader.exists(dutch):
		return dutch
	# 7장 뱃길에 들르는 다른 나라 맵(등주·광주·바타비아·천축 앞바다·카나리아): 어디에나 어울리는 나무 부두 문
	var pier := "res://assets/ui/tiles/deco_gate_pier.png"
	if str(data.get("id", "")) in ["v_yanjing", "v_port", "v_batavia", "v_sea", "v_canary"] and ResourceLoader.exists(pier):
		return pier
	return "res://assets/ui/tiles/deco_gate.png"

## 사건이 이 맵에 어울리는지: "at"이 wild면 산길·들길에만, city면 도성·장터·마을에만, day가 붙으면 낮에만
const TOWN_BGS := ["alley", "alley_dark", "stream", "stream_clear", "jangteo", "jangteo_autumn", "jumak_street", "palace_road", "bukchon_alley",
	"mapo_market", "mapo_river_night", "gunsan_port", "holland", "holland_autumn", "holland_night", "holland_tulip_town", "holland_port"]
func _here_bg() -> String:
	return str(stage_cfg.get("bg", data.get("bg", "")))

func _in_town() -> bool:
	return _here_bg() in TOWN_BGS

## 뱃길에 내리는 다른 나라 땅 (등주·광주·바타비아·카나리아)
func _abroad() -> bool:
	return _here_bg() in ["yanjing", "port", "island", "canary_island"]

func _ev_fits(e: Dictionary) -> bool:
	var at: String = e.get("at", "")
	if at.contains("day") and (_here_bg().contains("night") or _here_bg() == "alley_dark"):
		return false
	if at.begins_with("wild"):
		return not _in_town()
	return not at.begins_with("city") or _in_town()

func _pick_ev(pool: Array) -> Dictionary:
	pool = pool.filter(func(e): return not e.has("sail"))   # 순풍(칸 더 가기)은 큰 바다 지도에서만
	if main.chapter == 8 and str(stage_cfg.get("map", "")) != "s7_v":   # 화란에 닿은 늦가을부터 첫 겨울까지: 꽃과 벌이 나오는 사건은 뺀다
		pool = pool.filter(func(e): return not e.get("title", "") in ["좋은 약초", "벌떼"])
	if stage_cfg.has("place"):   # 실내·잠입 맵: 그곳 전용 칸이라 그대로 고른다
		return pool.pick_random()
	pool = pool.filter(_ev_fits)
	if not stage_cfg.has("me_name"):
		return main.pick_event(pool)
	var ok: Array = pool.filter(func(ev): return not ev.has("pic") and not str(ev["text"]).contains("의원님") and not ev.has("battle"))
	return (ok if not ok.is_empty() else pool).pick_random()

## 포도청 수련(서휘가 주인공): 길막이 대화와 동네 사람 대화
const PODO_LINES := {
	"walpae": "종로 왈패가 길을 턱 막아섰다!\n\"어이 포졸, 이 골목은 우리 구역이다.\"",
	"rival": "흑룡파 왈패들이 몰려왔다!\n\"포졸 한 놈이 겁도 없이 여길 와?\"",
}
const PODO_REPLY := {
	"_": [{"who": "서휘", "pic": "seohwi_podo", "text": "포도청이다. 길을 비켜라."}],
	"walpae": [{"who": "서휘", "pic": "seohwi_podo", "text": "포도청이다. 순순히 따라와라."},
		{"who": "왈패", "pic": "walpae", "text": "푸, 푸른 눈…? 청안파 서휘가 포졸이 됐다고?!"}],
	"rival": [{"who": "서휘", "pic": "seohwi_podo", "text": "흑룡파 잔당이군. 오늘은 내가 포졸이다."},
		{"who": "흑룡파 왈패", "pic": "gatekeeper", "text": "웃기지 마라, 다리 밑 떨거지가!"}],
}
const PODO_TALKS := [
	{"who": "지게꾼", "pic": "jigekkun", "text": "푸른 눈 포졸 나리라니, 세상 참 좋아졌구먼!\n산에서 캐 온 약초 한 줌 들고 가시오.", "gift": "약초 한 줌", "herb": 2},
	{"who": "엿장수", "pic": "yeotjangsu", "text": "우리 엿판 기웃대던 그 녀석이 포졸이 됐네?\n…포졸 된 기념이다. 받아 둬.", "coin": 2},
	{"who": "약재 상인", "pic": "yakjae", "text": "허 의원님 제자 아가씨가 기다리겠소.\n순찰 끝나면 이 감초 좀 전해 주시오.", "gift": "감초", "herb": 2},
	{"who": "밤톨", "pic": "bamtol_happy", "text": "형님 포졸 옷 진짜 잘 어울려요!\n이건 다 같이 모은 돈이에요. 국밥 사 드세요!", "coin": 3},
]

## 빨간 칸(감시꾼 눈길)에서 들켰을 때 주고받는 이야기 — 감시꾼마다 번갈아 다른 대화 ("E" = 들킨 그 적의 이름·그림)
const SPOT_REPLY := {
	"pojol": [
		[{"who": "E", "pic": "", "text": "거기 너! 왜 나를 보고 돌아서지?\n잠깐 서 봐라!"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(들켰다…! 지금 뛰면 더 수상해 보일 텐데.)"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저, 저는 그냥 지나가던 길인데요…"},
			{"who": "E", "pic": "", "text": "지나가던 사람이 왜 그리 땀을 흘려?\n포도청까지 같이 가자!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(끌려가면 끝이야. 여기서 벗어나야 해!)"}],
		[{"who": "E", "pic": "", "text": "아까부터 내 눈만 피해 다니더군.\n거기 서라!"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "눈이 마주친 것뿐이에요.\n길을 잘못 들어서…"},
			{"who": "E", "pic": "", "text": "길 잃은 사람이 그리 잽싸게 숨나?\n그 보따리부터 풀어 봐라!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(보따리를 보이면 안 돼…! 여기서 막아야 해!)"}]],
	"walpae": [
		[{"who": "E", "pic": "", "text": "어이, 거기! 왜 슬그머니 피해 가?"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "피한 게 아니라… 갈 길이 바빠서요."},
			{"who": "E", "pic": "", "text": "흐흐, 바쁘면 통행세를 내고 가야지.\n보따리 이리 내!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "이건 아픈 사람들한테 쓸 약이에요.\n못 줘요!"}],
		[{"who": "E", "pic": "", "text": "너, 아까부터 우리 쪽을 힐끔거렸지?"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "아니에요, 그냥 길을 보고 있었어요."},
			{"who": "E", "pic": "", "text": "눈이 마주쳤으면 인사를 해야지.\n가진 거 다 꺼내 봐!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(말로는 안 통하겠어… 물러서지 말자!)"}]],
	"rival": [
		[{"who": "E", "pic": "", "text": "저기다! 청안파 꼬마 의원이다!"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(흑룡파야…! 나를 알아봤어.)"},
			{"who": "E", "pic": "", "text": "두목이 널 보면 아주 반가워하실 거다.\n얌전히 따라와라!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "싫어요!\n나쁜 일에 쓸 약은 안 만들어요!"}],
		[{"who": "E", "pic": "", "text": "청안파 냄새가 난다 했더니, 여기 숨어 있었군."},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저는 의원이에요. 싸우러 온 게 아니에요."},
			{"who": "E", "pic": "", "text": "의원이면 더 잘됐지.\n그 손목부터 못 쓰게 만들어 주마!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(이 손은 사람을 고치는 손이야… 지켜야 해!)"}]],
	"sanjeok": [
		[{"who": "E", "pic": "", "text": "흐흐, 산길에 제 발로 들어온 손님이 있구먼!"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(이쪽을 보고 있었어…! 피하기엔 늦었네.)"},
			{"who": "E", "pic": "", "text": "목숨이 아까우면 보따리를 두고 가라!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "약초뿐이에요.\n하지만 이것도 아픈 사람들 거니까, 못 드려요!"}],
		[{"who": "E", "pic": "", "text": "거기 서라!\n발소리 죽인다고 모를 줄 알았나?"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "조용히 지나가려고 했을 뿐이에요."},
			{"who": "E", "pic": "", "text": "이 고개는 우리 허락 없인 못 지나간다!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(돌아갈 길이 없어. 맞서는 수밖에!)"}]],
	"mob": [
		[{"who": "E", "pic": "", "text": "…냄새… 약 냄새가 난다…"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "괜찮으세요? 제 말 들리세요?"},
			{"who": "E", "pic": "", "text": "내놔… 그 금빛 환약, 내놔아아!"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(약 기운에 사람을 못 알아봐…\n다치지 않게 막아야 해!)"}],
		[{"who": "E", "pic": "", "text": "너… 너도 내 약 뺏으러 왔지…!"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "아니에요! 도와 드리려는 거예요!"},
			{"who": "E", "pic": "", "text": "거짓말! 다 거짓말이야!"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "(눈빛이 흐려졌어. 우선 진정시켜야 해!)"}]],
	"masked_guard": [
		[{"who": "E", "pic": "", "text": "…누구냐. 거기 그림자, 나와라."},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(숨소리를 들킨 거야…?!)"},
			{"who": "E", "pic": "", "text": "이 시각에 여긴 웬일이지.\n…입을 막아야겠군."},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(소리치기 전에 막아야 해!)"}],
		[{"who": "E", "pic": "", "text": "발소리가 더 있었는데… 역시 있었군."},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(들켰다…!)"},
			{"who": "E", "pic": "", "text": "본 이상 곱게 돌려보낼 순 없다."},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(여기서 잡히면 아무것도 못 밝혀내!)"}]],
	"gatekeeper": [
		[{"who": "E", "pic": "", "text": "멈춰라! 여기까지 올라오다니,\n아래층 놈들은 뭘 한 거냐!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "비켜 주세요. 위에 계신 분을 만나야 해요."},
			{"who": "E", "pic": "", "text": "대대장님께는 한 발짝도 못 간다!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(천수각이 바로 앞이야. 여기서 멈출 순 없어!)"}],
		[{"who": "E", "pic": "", "text": "거기! 기둥 뒤에 숨으면 모를 줄 알았나!"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(들켰어…!)"},
			{"who": "E", "pic": "", "text": "이 철퇴 맛을 보면 숨을 데도 없을 거다!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(겁먹지 말자. 여기까지 왔잖아!)"}]],
	"masked_henchman": [
		[{"who": "E", "pic": "", "text": "…거기 누구냐. 멈춰라."},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(들켰다…! 소리를 지르면 궁이 다 깰 거야.)"},
			{"who": "E", "pic": "", "text": "정 의관 나리 일을 캐는 게 너였군.\n살려 둘 수 없다."},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(단서가 코앞이야. 물러설 수 없어!)"}],
		[{"who": "E", "pic": "", "text": "달빛에 그림자가 비쳤다. 나와라."},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(그림자를 못 봤어…!)"},
			{"who": "E", "pic": "", "text": "아무도 모르게 끝내 주마."},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(대비마마를 살려야 해. 여기서 질 순 없어!)"}]],
	"mapo_thug_bye": [   # 6장: 떠나는 서휘를 나루까지 배웅하는 길
		[{"who": "E", "pic": "", "text": "어이, 못 보던 얼굴이네.\n누구 허락받고 이 나루를 지나가?"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "나루는 누구나 지나다니는 길이잖아요."},
			{"who": "E", "pic": "", "text": "흐흐, 여긴 우리 마포왈패 땅이야.\n자릿세 내놔!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(배가 떠나기 전에 닿아야 해!)"}],
		[{"who": "E", "pic": "", "text": "저 보따리, 값나가는 게 들었나 본데?"},
			{"who": "서휘", "pic": "seohwi", "text": "…내 짐이다. 건드리지 마라."},
			{"who": "E", "pic": "", "text": "좋은 말로 할 때 이리 넘겨!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "못 줘요!\n밤톨이가 아침에 싸 준 거란 말이에요!"}]],
	"mapo_thug": [
		[{"who": "E", "pic": "", "text": "어이, 못 보던 얼굴이네.\n누구 허락받고 이 나루를 지나가?"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "나루는 누구나 지나다니는 길이잖아요."},
			{"who": "E", "pic": "", "text": "흐흐, 여긴 우리 마포왈패 땅이야.\n자릿세 내놔!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(이런 데서 시간을 뺏길 순 없어!)"}],
		[{"who": "E", "pic": "", "text": "저 보따리, 값나가는 게 들었나 본데?"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(보따리를 노리고 있어…!)"},
			{"who": "E", "pic": "", "text": "좋은 말로 할 때 이리 넘겨!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "못 줘요. 사람 목숨이 달린 거예요!"}]],
	"haejeok": [
		[{"who": "E", "pic": "", "text": "저기 이방인이다! 봇짐 든 놈, 이리 와!\n(사내가 휘파람을 불며 손짓했다.)"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(나를 부르는 거야…? 칼을 차고 있어!)"},
			{"who": "E", "pic": "", "text": "도망가면 재미없을 줄 알아라!\n(사내가 칼자루를 두드리며 길을 막아섰다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(봇짐을 노리는 거야. 이 약은 절대 못 줘!)"}],
		[{"who": "E", "pic": "", "text": "숨어 봤자 소용없다. 가진 걸 다 꺼내!\n(사내가 빈 자루를 벌려 흔들어 보였다.)"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "약밖에 없어요. 정말이에요!\n(빈손을 펴 보이며 고개를 저었다.)"},
			{"who": "E", "pic": "", "text": "그럼 그 약이라도 내놔!\n(사내가 봇짐을 향해 손을 뻗었다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(아픈 사람들이 기다리고 있어. 뺏길 수 없어!)"}]],
	"bada_dojeok": [[{"who": "E", "pic": "", "text": "저기 봇짐 든 사람, 이리 와 봐!\n이 섬엔 무슨 볼일이지?"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(갈고리를 들고 있어… 섬사람이 아니야!)"},
			{"who": "E", "pic": "", "text": "대답이 없는 걸 보니 켕기는 게 있군.\n짐부터 풀어 봐라!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "약재랑 편지뿐이에요. 절대 못 드려요!"}],
		[{"who": "E", "pic": "", "text": "숨어 봤자 소용없다.\n이 바닷길은 우리가 다 보고 있거든!"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "약밖에 없어요. 그냥 보내 주세요."},
			{"who": "E", "pic": "", "text": "약도 팔면 돈이지. 이리 내놔!"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(여기까지 와서 뺏길 순 없어!)"}]],
	"haejeok_deck": [
		[{"who": "E", "pic": "", "text": "저기 의원이 있다. 약상자부터 챙겨라!\n(해적이 약상자를 가리키며 달려왔다.)"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(약상자를 노리는 거야…!)"},
			{"who": "E", "pic": "", "text": "다치기 싫으면 비켜라!\n(해적이 칼등으로 뱃전을 탕탕 두드렸다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(이게 없으면 다친 선원들을 못 고쳐.\n절대 못 비켜!)"}],
		[{"who": "E", "pic": "", "text": "돛대 뒤에 숨은 놈, 다 보인다! 나와라!\n(해적이 갈고리로 돛대를 툭툭 쳤다.)"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "오지 마세요! 여긴 아픈 사람들뿐이에요!\n(선실 문을 등지고 두 팔을 벌렸다.)"},
			{"who": "E", "pic": "", "text": "그럼 더 손쉽겠군!\n(해적이 히죽거리며 다가왔다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(내가 막지 않으면 다들 위험해!)"}]],
	"merchant_gang": [
		[{"who": "E", "pic": "", "text": "어이, 이방인! 어딜 그렇게 살금살금 가?\n(패거리가 혀를 차며 손가락을 까딱였다.)"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저는 그냥 지나가는 사람이에요!\n(길 저편을 가리키며 꾸벅 고개를 숙였다.)"},
			{"who": "E", "pic": "", "text": "이 거리는 구경만 해도 돈이야!\n(패거리가 손바닥을 내밀고 엽전 세는 시늉을 했다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(돈을 달라는 거구나. 이런 데 뺏길 순 없어!)"}],
		[{"who": "E", "pic": "", "text": "저 봇짐, 조선 인삼이라도 든 거 아니야?\n(저희끼리 수군거리며 봇짐을 힐끔거렸다.)"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(봇짐을 보고 있어…! 빨리 지나가자.)"},
			{"who": "E", "pic": "", "text": "어딜 가! 풀어 보고 가!\n(몽둥이로 길을 가로막았다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(못 알아듣겠지만… 곱게 보내 줄 생각은 없구나!)"}]],
	"rat": [
		[{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(쥐떼가 이쪽으로 몰려와…!\n물리면 안 돼. 여기서 막자!)"}],
		[{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(병을 옮기는 쥐야. 마을로 가게 둘 순 없어!)"}]],
	"qing_soldier": [
		[{"who": "청나라 군졸", "pic": "qing_soldier", "text": "거기 너! 못 보던 얼굴인데. 이리 와 봐!\n(군졸이 이쪽을 손가락질하며 성큼성큼 다가왔다.)"},
			{"who": "{alias}", "pic": "hero_disguise_sad", "text": "토, 통행첩 있어요! 여기요, 보세요!\n(품에서 통행첩을 꺼내 두 손으로 내밀었다.)"},
			{"who": "청나라 군졸", "pic": "qing_soldier", "text": "종이 한 장이면 다냐? 수상한 놈, 같이 가자!\n(통행첩을 보지도 않고 밀쳐 내며 창을 겨누었다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(말은 안 통해도, 끌고 가려는 건 알겠어.\n여기서 붙잡히면 화란에 못 가!)"}],
		[{"who": "청나라 군졸", "pic": "qing_soldier", "text": "왜 슬금슬금 피해 다니지? 거기 서라!\n(군졸이 창 자루로 땅을 쿵 내리찍었다.)"},
			{"who": "{alias}", "pic": "hero_disguise_surprised", "text": "(나를 본 거야…! 웃으면서 지나가면 괜찮을까?)\n(어색하게 웃으며 고개를 꾸벅 숙였다.)"},
			{"who": "청나라 군졸", "pic": "qing_soldier", "text": "웃어? 봇짐에 뭘 숨겼기에 웃어! 당장 풀어라!\n(군졸이 눈을 부라리며 봇짐 끈을 움켜잡았다.)"},
			{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(안 돼, 이건 아픈 사람들한테 쓸 약이야.\n…순순히 내줄 순 없어!)"}]],
}

## 길막이와 마주쳤을 때 주고받는 짧은 이야기
const BLOCK_REPLY := {
	"_": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(돌아갈 길도 없어… 여기서 물러설 순 없어!)"}],
	"pojol": [{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저는 그냥 약초 팔러 가는 길인데요…"},
		{"who": "포졸", "pic": "pojol", "text": "약초꾼이 왜 그리 눈을 피해? 수상하다, 이리 와 봐라!"}],
	"walpae": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "가진 거라곤 약초 몇 뿌리뿐이에요. 비켜 주세요."},
		{"who": "왈패", "pic": "walpae", "text": "흐흐, 약초도 돈이지. 순순히 안 내놓겠다 이거냐?"}],
	"mob": [{"who": "{alias}", "pic": "hero_disguise_sad", "text": "진정하세요! 제가 고쳐 드릴 수 있어요!"},
		{"who": "중독된 사내", "pic": "addict", "text": "약…! 그 약 냄새… 내놔아아!"}],
	"masked_guard": [{"who": "복면 호위꾼", "pic": "masked_henchman", "text": "…거기 서라. 오늘 밤 안쪽 방엔 아무도 들이지 말라는 분부다.\n한 발짝도 더는 못 간다."},
		{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(들켰다…! 소리 지르기 전에 막아야 해!)"}],
	"masked_henchman": [{"who": "{name}", "pic": "hero_adult_tense", "text": "정 의관이 보낸 사람이군요. 비켜요, 대비마마를 살려야 해요!"},
		{"who": "복면 하수인", "pic": "masked_henchman", "text": "살아서 궁 밖으로 나갈 생각은 버려라."}],
	"qing_soldier": [{"who": "{alias}", "pic": "hero_disguise_sad", "text": "저, 저는 의원이에요! 그냥 지나가는 길이에요!\n(봇짐을 끌어안고 고개를 세차게 저었다.)"},
		{"who": "청나라 군졸", "pic": "qing_soldier", "text": "뭐라고 떠드는 거냐? 끌어안는 걸 보니 귀한 게 들었군!\n(군졸이 봇짐을 낚아채려 손을 뻗었다.)"},
		{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(무슨 말인지는 몰라도… 봇짐을 뺏으려는 거야!)"}],
	"merchant_gang": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "그냥 지나가는 길이에요. 비켜 주세요!\n(손을 내저으며 길 저편을 가리켰다.)"},
		{"who": "패거리", "pic": "merchant_gang", "text": "흐흐, 여긴 우리 구역이다. 지나가려면 엽전부터 내놔라!\n(패거리가 손가락으로 엽전 세는 시늉을 하고는 몽둥이를 툭툭 쳤다.)"},
		{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(돈을 내놓으라는 거구나… 줄 순 없어!)"}],
	"bada_dojeok": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "섬에 계신 분을 뵈러 가는 길이에요. 비켜 주세요!"},
		{"who": "바다 도적", "pic": "mapo_thug", "text": "흐흐, 이 섬에 발을 들였으면 뱃삯은 우리한테도 내야지!"}],
	"haejeok": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "아픈 사람들한테 가져갈 약이에요. 비켜요!\n(약 보따리를 꼭 끌어안고 고개를 세차게 저었다.)"},
		{"who": "뱃사람", "pic": "haejeok_young", "text": "흐흐, 그 보따리에 든 거 전부 내놔라!\n(사내가 히죽거리며 약 보따리를 낚아채려 손을 뻗었다.)"},
		{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(말은 못 알아듣겠지만… 보따리를 뺏으려는 거야!)"}],
}

## 배 갑판 맵(바다 위)일 때
func _on_deck() -> bool:
	return str(stage_cfg.get("bg", data.get("bg", ""))) == "deck"

## 갑판 맵에선 남은 '날' 대신 남은 '시각'
func _deck_ev(ev: Dictionary) -> Dictionary:
	if not _on_deck():
		return ev
	var e := ev.duplicate()
	e["text"] = str(e.get("text", "")).replace("남은 날", "남은 시각").replace("하루를 잃었다", "시간을 잃었다")
	return e

const SEA_BLOCK_LINES := {
	"haejeok": "갈고리를 건 해적 졸개들이 갑판으로 기어올랐다!\n\"배에 실린 건 전부 우리 거다!\"\n(졸개들이 짐칸을 가리키며 칼을 휘둘렀다.)",
}
const SEA_BLOCK_REPLY := {
	"haejeok": [{"who": "{alias}", "pic": "hero_disguise_angry", "text": "이 배엔 다친 선원들뿐이에요. 물러가요!\n(선실 문 앞을 막아서며 팔을 크게 내저었다.)"},
		{"who": "해적", "pic": "haejeok_young", "text": "흐흐, 다친 놈들 짐도 짐이지. 갑판째 털어 주마!\n(해적이 짐칸을 가리키며 갈고리를 빙빙 돌렸다.)"},
		{"who": "{alias}", "pic": "hero_disguise_angry", "text": "(무슨 말인지는 몰라도… 물러설 생각이 없구나!)"}],
}

const BLOCK_LINES := {
	"pojol": "포졸이 길을 막아섰다!\n\"거기 너, 잠깐 서 봐라!\"",
	"walpae": "왈패가 길을 턱 막아섰다!\n\"어이, 가진 거 다 내놓고 가라.\"",
	"rival": "흑룡파 왈패들이 몰려왔다!\n\"청안파 꼬마 의원이 너냐?\"",
	"sanjeok": "산적이 뛰쳐나왔다!\n\"가진 것 다 내놓고 가라!\"",
	"mapo_thug": "마포왈패가 길을 턱 막아섰다!\n\"어이, 나루를 지나려면 자릿세를 내야지!\"",
	"mob": "청심보명단에 중독된 사내가 달려든다!\n\"약… 약을 내놔…!\"",
	"haejeok": "칼을 찬 뱃사람 무리가 길을 막았다!\n\"이방인, 가진 걸 내놔라!\"\n(사내들이 손바닥을 내밀며 봇짐을 가리켰다.)",
	"bada_dojeok": "갈고리를 든 바다 도적이 갯바위 뒤에서 튀어나왔다!\n\"뭍에서 온 손님이군. 짐은 여기 두고 가라!\"",
	"rat": "역병을 옮기는 쥐떼가 우르르 몰려왔다!",
	"qing_soldier": "청나라 군졸이 창을 가로막고 길을 막아섰다!\n\"멈춰라! 거기 조선 놈, 그 봇짐을 풀어 봐라!\"\n(군졸이 창끝으로 봇짐을 툭툭 가리켰다.)",
	"merchant_gang": "험상궂은 패거리가 길을 막아섰다!\n\"어이, 이방인! 그냥은 못 지나간다!\"\n(패거리가 히죽거리며 손바닥을 내밀었다.)",
	"masked_guard": "복면 쓴 호위꾼이 어둠 속에서 길을 막아섰다!",
	"masked_henchman": "검은 복면의 사내가 처마 그림자에서 뛰어내렸다!\n\"정 의관 나리 일을 엿보는 쥐새끼가 너냐.\"",
}

func _apply_event(ev: Dictionary) -> void:
	if ev.has("battle"):
		main.sfx("alarm")
	elif ev.has("hp") or ev.has("day") or (ev.has("coin") and int(ev["coin"]) < 0):
		main.sfx("bad")
	else:
		main.sfx("good")
	if ev.has("heal"): main.hp = min(main.max_hp, main.hp + int(ev["heal"]))
	if ev.has("maxhp"): main.max_hp += int(ev["maxhp"])
	if ev.has("hp"): main.hp = max(1, main.hp + int(ev["hp"]))
	if ev.has("energy"): main.next_energy += int(ev["energy"])
	if ev.has("guard"): main.next_guard += int(ev["guard"])
	if ev.has("day"): turns_left = max(1, turns_left + int(ev["day"]))
	if ev.has("coin"): main.coins = max(0, main.coins + int(ev["coin"]))
	_update_hud()
	var text: String = ev["text"].replace("남은 날", "남은 시각").replace("하루를 더 허비했다", "시간을 허비했다").replace("이틀을 잃었다", "시간을 잃었다")
	if ev.has("battle"):
		var eid: String = ev["battle"]
		if eid == "walpae":   # 종로 왈패는 종로 근처에서만: 마포는 마포왈패, 군산은 흑룡파
			eid = "mapo_thug" if _here_bg().begins_with("mapo") else "rival" if _here_bg() == "gunsan_port" else eid
		main.popup(text, "맞서 싸운다", func():
			main.start_battle(eid, func(): _end_turn()), ev["title"], GameData.ENEMIES[eid]["sprite"])
	else:
		main.popup(text, "계속 간다", func(): _after_land(false), ev["title"], ev.get("pic", ""))

func _clear(i: int) -> void:
	cleared[i] = true
	_hide_ent(i, true)
	if errand_lbl:
		_update_hud()
	if overlay:
		overlay.queue_redraw()

func _hide_ent(i: int, animate: bool) -> void:
	if not ent_nodes.has(i):
		return
	var n: Control = ent_nodes[i]
	for ch in n.get_children():
		if ch.name.begins_with("Herb"):
			continue
		if animate:
			create_tween().tween_property(ch, "modulate:a", 0.0, 0.4)
		else:
			ch.modulate.a = 0.0

func _end_turn() -> void:
	_update_hud()
	overlay.queue_redraw()
	main.bgm(_map_music())
	if turns_left <= 0:
		main.sfx("gong")
		main.game_over("시각이 다 되었다.\n\"게 섰거라! 통금 시각에 어딜 쏘다니느냐!\"\n순라꾼에게 붙잡히고 말았다…", "sunra")
		return
	busy = false
	_focus(tile_center(pos))
	_deal()

func _stage_clear() -> void:
	main.sfx("victory")
	var bonus: int = turns_left
	main.coins += bonus
	main.stat_add("time_bonus", bonus)
	var stages: Array = cfg.get("stages", [])
	var last: bool = main.stage_idx >= stages.size() - 1
	var msg: String = "〈%s〉 통과!\n\n남은 시각 보너스 엽전 +%d푼\n이번 길에서 캔 약초 %d/%d (약초 주머니 %d개)" % [stage_cfg["name"], bonus, herbs_got, herbs_total, main.herbs]
	if errand_names.size() > 0:
		var eparts := []
		for nm in errand_names:
			var lab: String = str(nm) if errand_names.count(nm) == 1 else "%s %d" % [nm, errand_names.count(nm)]
			if not lab in eparts:
				eparts.append(lab)
		msg += "\n구한 약재: %s" % " · ".join(eparts)
	if not main.sub_stage.is_empty():
		var sab: Dictionary = stage_cfg.get("after_battle", {})
		if not sab.is_empty():   # 여정 맵 끝: 이야기 → 싸움 → 이야기
			main.popup(msg, "계속", func():
				main.dialog_chain(StoryData.lines(sab["pre"]), func():
					main.start_battle(sab["battle"], func():
						main.dialog_chain(StoryData.lines(sab["post"]) + StoryData.lines(stage_cfg.get("after", "")), main.end_voyage), {"lose_ok": sab.get("lose_ok", false), "comp_done": true, "retry_here": true})), "", "", data.get("bg", ""), true)
			return
		main.popup(msg, "계속", func():
			main.dialog_chain(StoryData.lines(stage_cfg.get("after", "")), main.end_voyage), "", "", data.get("bg", ""), true)
		return
	var ab0: Dictionary = stage_cfg.get("after_battle", {})
	if stage_cfg.get("after_story", false) and not ab0.is_empty() and not last:
		main.popup(msg, "계속", func():
			main.dialog_chain(StoryData.lines(ab0["pre"]), func():
				main.start_battle(ab0["battle"], func():
					main.dialog_chain(StoryData.lines(ab0["post"]), func():
						main.board = null
						main.play_story(StoryData.lines(stage_cfg.get("after", "")), main.next_stage)), {"lose_ok": ab0.get("lose_ok", false), "comp_done": true, "retry_here": true})), "", "", data.get("bg", ""), true)
		return
	if stage_cfg.get("after_story", false):
		main.popup(msg, "계속", func():
			main.board = null
			main.play_story(StoryData.lines(stage_cfg.get("after", "")), main.next_stage), "", "", data.get("bg", ""), true)
		return
	main.popup(msg, "계속", func():
		if last:
			if stage_cfg.get("after", "") != "":   # 마지막 맵 뒤 이야기 → 목적지
				main.dialog_chain(StoryData.lines(stage_cfg["after"]), _reach_goal)
			else:
				_reach_goal()
		else:
			var ab: Dictionary = stage_cfg.get("after_battle", {})
			if ab.is_empty():
				main.dialog_chain(StoryData.lines(stage_cfg.get("after", "")), main.next_stage)
			elif ab.get("after_last", false):   # 끝 칸: 싸우기 전 이야기 → 싸움 → 싸운 뒤 이야기 → 맵 뒤 이야기
				main.dialog_chain(StoryData.lines(ab["pre"]), func():
					main.start_battle(ab["battle"], func():
						main.dialog_chain(StoryData.lines(ab["post"]) + StoryData.lines(stage_cfg.get("after", "")), main.next_stage), {"lose_ok": ab.get("lose_ok", false), "comp_done": true, "retry_here": true}))
			else:
				main.dialog_chain(StoryData.lines(stage_cfg.get("after", "")) + StoryData.lines(ab["pre"]), func():
					main.start_battle(ab["battle"], func():
						main.dialog_chain(StoryData.lines(ab["post"]), main.next_stage), {"lose_ok": ab.get("lose_ok", false), "comp_done": true, "retry_here": true})), "", "", data.get("bg", ""), true)

func _reach_goal() -> void:
	if cfg.has("goal_battle"):
		main.sfx("alarm")
		main.dialog_chain(StoryData.lines(cfg.get("goal_pre", "")), func():
			main.start_battle(cfg["goal_battle"], main.chapter_clear,
				{"lose_ok": cfg.get("goal_lose_ok", false), "ally": cfg.get("goal_ally", ""), "no_reward": true, "retry_here": true}))
	else:
		main.popup(cfg.get("goal_text", "목적지에 도착했다!"), cfg.get("goal_btn", "들어간다"), main.chapter_clear,
			cfg.get("goal_title", ""), cfg.get("goal_pic", ""), cfg.get("goal_bg", ""), true)


## ── 마포 장터 인삼 고르기: 진짜 하나, 가짜 둘(도라지·붙인 인삼) ──
const GINSENG_CLUES := {
	"real": ["잔뿌리 끝까지 성함\n가로 주름 촘촘\n쌉싸름한 흙 향", "잔뿌리가 길고 가늚\n주름이 깊고 촘촘\n흙냄새 섞인 쓴 향", "뇌두 마디가 뚜렷\n잔뿌리 끝까지 성함\n쌉싸름한 향"],
	"doraji": ["몸통이 매끈하고\n잔뿌리가 짧고 적음\n향이 거의 없음", "주름이 얕고 밋밋\n잔뿌리가 몇 가닥뿐\n풋내가 남", "몸통이 미끈함\n잔뿌리가 짧게 끊김\n인삼 향이 없음"],
	"glued": ["다리 이음새에\n굳은 갈색 자국\n시큼한 아교 냄새", "한쪽 다리만\n색이 살짝 다름\n이음새가 거칠다", "다리 이음새가\n도톰하게 굳음\n비릿한 아교 냄새"],
}
signal ginseng_picked

func _ginseng_pick(n: int, total: int) -> void:
	var o: Array = main._overlay("마포 약재전 · 인삼 고르기 (%d/%d)" % [n, total])
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var greet := ["우리 집은 진짜 고려 인삼만 취급하오.\n어느 걸 집어도 다 진짜요.",
		"허허, 마포 바닥에서 우리 집 인삼 모르는 이 없소.\n가짜는 한 뿌리도 없소.",
		"개성에서 바로 올라온 인삼이오.\n아무거나 골라 보시오, 다 진짜니까.",
		"우리 집 인삼은 대대로 믿고 사 가는 물건이오.\n편히 고르시구려.",
		"이 골목에서 진짜만 파는 건 우리 집뿐이오.\n맘에 드는 걸로 고르시오."]
	var say: Label = main._note("약재전 주인: \"" + greet[clampi(n - 1, 0, 4)] + "\"", main.INK)
	vb.add_child(say)
	var kinds := ["real", "doraji", "glued"]
	kinds.shuffle()
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	vb.add_child(row)
	var result: Label = main._note("잔뿌리·몸통·향을 보고 진짜를 고르세요", main.INK_SOFT)
	vb.add_child(result)
	var btns: Array = []
	for k in 3:
		var kind: String = kinds[k]
		var col := VBoxContainer.new()
		col.custom_minimum_size = Vector2(196, 0)
		col.add_theme_constant_override("separation", 6)
		row.add_child(col)
		var tr := TextureRect.new()
		tr.texture = load("res://assets/ui/ginseng/ginseng_%s.png" % kind)
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.custom_minimum_size = Vector2(196, 290)
		col.add_child(tr)
		var num: Label = main.make_label("%d번" % (k + 1), 28, main.INK, true)
		num.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		col.add_child(num)
		var clue: Label = main.make_label(GINSENG_CLUES[kind].pick_random(), 19, main.INK_SOFT)
		clue.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		clue.custom_minimum_size = Vector2(196, 0)
		col.add_child(clue)
		var b: Button = main.make_button("%d번 고르기" % (k + 1), 24)
		col.add_child(b)
		btns.append(b)
		b.pressed.connect(func():
			if kind == "real":
				for bb in btns:
					bb.disabled = true
				main.sfx("good")
				result.add_theme_color_override("font_color", Color("2f6b2f"))
				result.text = "약재전 주인: \"…쳇, 눈썰미 하나는 매섭구려.\"\n(약재전 주인이 멋쩍게 웃으며 진짜 인삼을 내밀었다)"
				var hint: Label = main.make_label("(화면을 누르면 넘어갑니다)", 22, main.INK_SOFT)
				hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				vb.add_child(hint)
				var tap := Button.new()
				tap.flat = true
				tap.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
				layer.add_child(tap)
				tap.pressed.connect(func():
					layer.queue_free()
					main.dialog_chain(_ginseng_thanks(n), func(): ginseng_picked.emit()))
			else:
				b.disabled = true
				tr.modulate = Color(1, 1, 1, 0.4)
				main.hp = maxi(1, main.hp - 3)
				_update_hud()
				result.add_theme_color_override("font_color", main.RED)
				result.text = "약재전 주인: \"허허, 눈이 높으시구려! 그걸로 싸 드리리까?\"\n윤도결: \"…" + ("뿌리가 너무 매끈하다. 도라지 아니냐?" if kind == "doraji" else "다리 이음새가 이상하다. 붙인 것 같은데.") + "\" (체력 -3)")
	await ginseng_picked


func _ginseng_thanks(n: int) -> Array:   # 인삼 값은 윤도결이 치른다 (대비마마 약값이라 나중에 궁에서 돌려받는다)
	var payer := ["값은 내가 치르겠소.", "이것도 내가 치르겠소.", "값은 여기 있소.", "얼마요? …여기 있소.", "마지막 값이오. 받으시오."]
	var pay := [{"who": "윤도결", "pic": "jongsagwan", "text": payer[clampi(n - 1, 0, 4)]},
		{"who": "", "pic": "", "text": "윤도결이 엽전 꾸러미를 내려놓았다. (고려 인삼 %d뿌리째)" % n}]
	var sets := [
		[{"who": "{name}", "pic": "hero_adult", "text": "고마워요, 나리.\n이 값은 꼭 갚을게요."},
		 {"who": "윤도결", "pic": "jongsagwan", "text": "갚을 것 없다. 대비마마 약에 쓰일 인삼이니, 나중에 궁에서 다 셈해 줄 거다.\n너는 인삼 고르는 데만 마음 써라."}],
		[{"who": "{name}", "pic": "hero_adult", "text": "나리, 또 고마워요.\n그래도 값이 꽤 나갔을 텐데…"},
		 {"who": "윤도결", "pic": "jongsagwan", "text": "걱정 마라. 대비전 약값으로 올리면 그만이다.\n…다음 약재전으로 가자."}],
		[{"who": "{name}", "pic": "hero_adult", "text": "번번이 고마워요, 나리.\n제가 가진 엽전으론 어림도 없었을 거예요."},
		 {"who": "윤도결", "pic": "jongsagwan", "text": "값 셈은 내 몫이다.\n너는 진짜 인삼만 골라내면 된다."}],
		[{"who": "{name}", "pic": "hero_adult", "text": "고마워요, 나리.\n…이제 한 뿌리만 더 구하면 돼요."},
		 {"who": "윤도결", "pic": "jongsagwan", "text": "그래. 돈 걱정은 접어 두고,\n마지막까지 눈만 밝게 떠라."}],
		[{"who": "{name}", "pic": "hero_adult", "text": "다섯 뿌리 다 모았어요!\n나리, 끝까지 고마워요."},
		 {"who": "윤도결", "pic": "jongsagwan", "text": "고생했다. 이제 용뇌만 받으면 대비마마 약도 지을 수 있겠군.\n…상선으로 가자. 상인이 기다리겠다."}],
	]
	return pay + sets[clampi(n - 1, 0, 4)]
