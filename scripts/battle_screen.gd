extends Control
## 차례제 상소 전투
## 내 차례: 기력 3으로 상소(카드)를 낸다 → "차례 넘기기" → 상대 차례: 예고한 행동을 한다.
## 상대는 차례마다 기세가 한 칸씩 오르고, 다 차면 필살기를 쓴다. 고춧가루·곁치기로 기세를 꺾는다.

var main
var enemy_id := "walpae"
var on_win: Callable
var opts: Dictionary = {}
var ally: Dictionary = {}
## 사람보다 작은 적은 전투 그림도 작게 (발끝은 같은 자리)
const BATTLE_SCALE := {"rat": 0.6}
const BATTLE_BG := {"masked_guard": "den2_night", "jeong_shadow1": "naeuiwon", "jeong_shadow": "mapo_warehouse", "mapo_thug": "mapo_warehouse", "merchant_gang": "yanjing", "naegeumwi": "palace_night", "masked_henchman": "palace_night", "seohwi3": "castle", "haejeok": "sea", "cheong_merchant": "yanjing", "pirate_boss": "deck", "gatekeeper": "vault", "heukdu": "corridor", "heukdu1": "alley", "heukdu2": "den", "dogyeol": "alley", "shadow_s": "namsan_night", "baegun": "cheonsugak", "darae": "cheonsugak", "shadow": "yakbang", "seohwi": "yakbang", "seohwi2": "namsan_night"}

const BASE_ENERGY := 3
const HAND_SIZE := 5
const BEAT := 0.55          # 연출 한 박자

var enemy: Dictionary
var e_hp := 0
var e_block := 0
var e_charge := 0
var e_move_idx := 0
var intent: Dictionary
var energy := 0
var shield := 0
var turn := 0
var my_turn := false
var over := false
var draw_pile: Array = []
var discard: Array = []
var hand: Array = []

var enemy_sprite: TextureRect
var enemy_base := Vector2.ZERO
var e_hp_bar: ProgressBar
var e_hp_lbl: Label
var e_block_lbl: Label
var my_panel: Control
var top_panel: Control
var ip_panel: Control
var charge_row: HBoxContainer
var intent_lbl: Label
var p_hp_bar: ProgressBar
var p_hp_lbl: Label
var energy_lbl: Label
var shield_lbl: Label
var poison_lbl: Label
var potion_btn: Button
var end_btn: Button
var flash: ColorRect
var card_row: HBoxContainer
var banner: Label

func _ready() -> void:
	enemy = GameData.ENEMIES[enemy_id].duplicate(true)
	# 장소에 맞게 적만 바꾼 맵("like"): 원래 나오던 적과 똑같은 세기로 맞춘다
	if enemy_id in ["sanjeok", "mapo_thug"] and main.board != null and is_instance_valid(main.board) and "stage_cfg" in main.board and main.board.stage_cfg.has("like"):
		var like: Dictionary = GameData.ENEMIES[main.board.stage_cfg["like"]]
		var lk: float = float(like["heavy"]["v"]) / float(enemy["heavy"]["v"])
		enemy["hp"] = like["hp"]
		for mv in enemy["moves"] + [enemy["heavy"]]:
			mv["v"] = int(round(mv["v"] * lk))
	# 난이도: 전체적으로 더 단단하고 아프게 + 장이 오를수록 잡졸은 더 강해진다
	var boss: bool = enemy.get("boss", false)
	var hk: float = 1.3 if boss else 1.4
	var dk: float = 1.2 if boss else 1.25
	if not boss and main.chapter > 1:
		hk *= 1.0 + 0.20 * (main.chapter - 1)
		dk *= 1.0 + 0.16 * (main.chapter - 1)
	# 대장·보스는 장마다가 아니라 구간마다 한 계단씩만 세진다 (1~4장 그대로, 5~6장 한 계단, 7장부터 두 계단)
	if boss:
		var tier := 0 if main.chapter <= 4 else (1 if main.chapter <= 6 else 2)
		hk *= [1.0, 1.15, 1.30][tier]
		dk *= [1.0, 1.12, 1.22][tier]
		# 2장부터 보스는 한 판에 약병 2~3개는 쓰도록 더 단단하고 아프게 (1장 화엄골 검은 사내는 BOSS_TUNE에서 맞춘다)
		if main.chapter >= 2 and enemy_id != "darae":
			hk *= 1.15 if main.chapter == 2 else 1.3   # 2장은 조금만
			dk *= 1.1 if main.chapter == 2 else 1.25
	if enemy_id != "darae":
		enemy["hp"] = int(round(enemy["hp"] * hk))
		for mv in enemy["moves"] + [enemy["heavy"]]:
			mv["v"] = int(round(mv["v"] * dk))
			if boss and mv["t"] == "atk":
				mv["v"] += 5   # 중간보스·대장은 공격이 더 아프게
		# 일반 적·중간보스 강화: 체력 +15%, 공격 +2, 장마다 공격 +1 더
		if not enemy_id in FINALS:
			enemy["hp"] = int(round(enemy["hp"] * 1.15))
			for mv in enemy["moves"] + [enemy["heavy"]]:
				if mv["t"] == "atk":
					mv["v"] += 2 + max(0, main.chapter - 1)
	# 난이도 조정: 한양→화란 뱃길(7장)만 공격 -5 (최소 2) — 예전의 '모든 적 공격 -2'는 없앰(+2)
	var cut := 3 if main.chapter == 7 else 0
	for mv in enemy["moves"] + [enemy["heavy"]]:
		if mv["t"] == "atk":
			mv["v"] = max(2, int(mv["v"]) - cut)
	# 보스마다 한 판에 약병 2~3개쯤 쓰도록 마지막에 고르게 맞춘다 (체력 x값, 공격 x√값)
	var tune: float = BOSS_TUNE.get("%s@%d" % [enemy_id, main.chapter], 1.0)
	if tune != 1.0:
		enemy["hp"] = int(round(enemy["hp"] * tune))
		for mv in enemy["moves"] + [enemy["heavy"]]:
			if mv["t"] == "atk":
				mv["v"] = int(round(mv["v"] * sqrt(tune)))
	# 7장 청나라 군졸·약재상 패거리는 6장보다 갑자기 단단해져 8장보다도 셌다 → 6장과 8장 사이로 낮춘다
	if main.chapter == 7 and enemy_id in ["qing_soldier", "merchant_gang"]:
		enemy["hp"] = int(round(enemy["hp"] * 0.75))
		for mv in enemy["moves"] + [enemy["heavy"]]:
			mv["v"] = int(round(mv["v"] * 0.86))
	# 졸개는 장마다 계속 세져서 8·9장에서는 대장만큼 단단해진다 → 7장 졸개와 비슷하게 낮춘다
	if not boss and main.chapter >= 8:
		var weak: Array = [0.73, 0.82] if main.chapter == 8 else [0.76, 0.81]   # 약병 하나로 두세 마리쯤 (9장은 네 마리라 쉬워서 올림)
		enemy["hp"] = int(round(enemy["hp"] * weak[0]))
		for mv in enemy["moves"] + [enemy["heavy"]]:
			mv["v"] = int(round(mv["v"] * weak[1]))
	# 싸움 보상 엽전: 2~6푼 더 (뒤로 갈수록 조금씩) (보상 없는 싸움은 그대로 0)
	if int(enemy["coin"]) > 0:
		enemy["coin"] = int(enemy["coin"]) + 2 + mini(main.chapter, 8) * 4 / 7
	is_mid = boss and (not enemy_id in FINALS or enemy_id == "seohwi")
	e_hp = enemy["hp"]
	ally = {}   # 동료는 전투에 끼어들지 않는다 (대화로만 함께한다)

	var bg := TextureRect.new()
	var bgname: String = BATTLE_BG.get(enemy_id, "alley")
	if enemy_id == "shadow_s" and main.chapter == 1:
		bgname = "jiri_night"   # 화엄골 초당 앞 산길 (5장은 한양 궁궐 길)
	# 백운의 성 안에서 싸울 때는 그 층 배경(성 안) 그대로
	if main.board != null and is_instance_valid(main.board) and "data" in main.board and main.board.data is Dictionary:
		var sbg: String = main.board.data.get("bg", "")
		if sbg in ["vault", "corridor", "corridor_fog", "castle_workshop", "cheonsugak", "podocheong"] and not (bgname in ["vault", "corridor", "corridor_fog", "castle_workshop", "cheonsugak"]):
			bgname = sbg
		elif sbg != "" and (not enemy.get("boss", false) or not BATTLE_BG.has(enemy_id)):   # 장소가 정해지지 않은 보스(삿갓 노인 등)도 맵 배경에서
			# 일반 적은 지금 걷고 있는 맵의 배경에서 싸운다 (보스는 정해 둔 장소 그대로)
			bgname = "mountain" if sbg == "title" else sbg
	# 싸우기 직전 대화에서 장소 그림을 보여 줬으면 그 그림에서 싸운다
	if main.last_dialog_bg != "":
		bgname = main.last_dialog_bg
		main.last_dialog_bg = ""
	var bt: Texture2D = main.backdrop(bgname)
	bg.texture = bt if bt else load("res://assets/ui/board_map.jpg")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.anchor_right = 1.0; bg.anchor_bottom = 1.0
	add_child(bg)
	# 적이 서는 그림: 같은 그림을 위로 올려, 그림의 땅(아래쪽 10% 자리)이 적 발밑에 오게 한다 (자리는 _layout에서)
	ground_name = bgname
	ground_bg = TextureRect.new()
	ground_bg.texture = bg.texture
	ground_bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ground_bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	ground_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ground_clip = Control.new()   # 내 상태창 뒤까지만 보이게 자른다 (그림 끝선이 상소 줄에 비치지 않게)
	ground_clip.clip_contents = true
	ground_clip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ground_clip)
	ground_clip.add_child(ground_bg)
	# 꽃잎·낙엽·눈·새·곤충: 배경 위, 적 뒤. 맵 길에서 싸우면 그 맵의 것을, 이야기 속 싸움이면 그 배경의 것을 쓴다
	var fxn: String = bgname
	if main.board != null and is_instance_valid(main.board) and main.board.has_method("_here_bg") and main.board._here_bg() == bgname:
		var FXS: Script = preload("res://scripts/bg_fx.gd")
		var mid := str(main.board.data.get("id", ""))
		fxn = FXS.BATTLE_FX.get(mid, FXS.MAP_FX.get(mid, ""))
	var fx: Control = main.make_fx(fxn, "battle")
	if fx:
		add_child(fx)
	if main.raining:
		add_child(main.make_rain())   # 비 오는 맵·장면이면 싸움 중에도 비가 내린다 (배경 위, 인물·버튼 아래)
	var low := ColorRect.new()
	low.color = Color(0.1, 0.06, 0.04, 0.72)
	low.anchor_top = 1.0; low.anchor_right = 1.0; low.anchor_bottom = 1.0
	low.offset_top = -PANEL_TOP - 20
	low.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(low)

	var et: Texture2D = main.illust(enemy["sprite"])
	enemy_sprite = main.tex_rect(et if et else main.icon(enemy_id), Vector2(560, 700) if et else Vector2(360, 360))
	if et:   # 그림 틀을 그림 비율에 꼭 맞춘다: 발밑에 빈 자리가 남아 떠 보이지 않게
		var es: Vector2 = et.get_size()
		enemy_sprite.custom_minimum_size = es * minf(560.0 / es.x, 700.0 / es.y)
		enemy_sprite.size = enemy_sprite.custom_minimum_size
	enemy_sprite.pivot_offset = enemy_sprite.size * Vector2(0.5, 1.0)
	foot_shadow = TextureRect.new()   # 발밑 그림자
	var sg := Gradient.new()
	sg.colors = PackedColorArray([Color(0, 0, 0, 0.62), Color(0, 0, 0, 0.4), Color(0, 0, 0, 0)])
	sg.offsets = PackedFloat32Array([0.0, 0.5, 1.0])
	var sgt := GradientTexture2D.new()
	sgt.gradient = sg; sgt.fill = GradientTexture2D.FILL_RADIAL
	sgt.fill_from = Vector2(0.5, 0.5); sgt.fill_to = Vector2(1.0, 0.5)
	foot_shadow.texture = sgt
	foot_shadow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	foot_shadow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(foot_shadow)
	add_child(enemy_sprite)
	main.tag_placeholder(enemy_sprite, enemy["sprite"])

	# 상대 정보
	var top := PanelContainer.new()
	top.add_theme_stylebox_override("panel", main.bar_style())
	top.anchor_right = 1.0
	top.offset_left = 4; top.offset_right = -4; top.offset_top = 4
	add_child(top)
	top_panel = top
	top.resized.connect(_layout)
	var tv := VBoxContainer.new()
	tv.add_theme_constant_override("separation", 4)
	top.add_child(tv)
	var nrow := HBoxContainer.new()
	tv.add_child(nrow)
	var nm: Label = main.make_label(enemy["name"], 36, main.GOLD, true)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	nm_lbl = nm
	nrow.add_child(nm)
	e_block_lbl = main.make_label("", 26, Color("b8d4f0"), true)
	nrow.add_child(e_block_lbl)
	e_hp_bar = _bar(Color("a8261c"), 28)
	tv.add_child(e_hp_bar)
	e_hp_lbl = main.make_label("", 22, main.LIGHT)
	tv.add_child(e_hp_lbl)
	var crow := HBoxContainer.new()
	crow.add_theme_constant_override("separation", 8)
	tv.add_child(crow)
	crow.add_child(main.make_label("기세", 24, Color("e9c9a0"), true))
	charge_row = HBoxContainer.new()
	charge_row.add_theme_constant_override("separation", 6)
	charge_row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	crow.add_child(charge_row)
	for i in int(enemy["charge"]):
		var seg := Panel.new()
		seg.custom_minimum_size = Vector2(0, 20)
		seg.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		seg.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		charge_row.add_child(seg)

	# 상대 예고
	var ip := PanelContainer.new()
	ip.add_theme_stylebox_override("panel", main.plaque_style())
	ip.anchor_left = 0.5; ip.anchor_right = 0.5
	ip.anchor_top = 1.0; ip.anchor_bottom = 1.0
	ip.offset_top = -PANEL_TOP - 96; ip.offset_left = -250; ip.offset_right = 250; ip.offset_bottom = -PANEL_TOP - 26
	ip.grow_horizontal = Control.GROW_DIRECTION_BOTH   # 글이 길어져도 양옆으로 똑같이 늘어나 가운데 유지
	ip.grow_vertical = Control.GROW_DIRECTION_BEGIN
	ip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(ip)
	intent_lbl = main.make_label("", 28, main.GOLD, true)
	intent_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	intent_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	intent_lbl.size_flags_vertical = Control.SIZE_EXPAND_FILL
	plaque_line = main.tex_box("plaque_line", 22, 14)   # 테두리 금줄만 떼어 낸 그림: 글씨와 같은 색으로 물들여 덧그린다
	ip.draw.connect(func(): plaque_line.draw(ip.get_canvas_item(), Rect2(Vector2.ZERO, ip.size)))
	ip.add_child(intent_lbl)

	# 나
	var pp := PanelContainer.new()
	pp.add_theme_stylebox_override("panel", main.bar_style())
	pp.anchor_top = 1.0; pp.anchor_right = 1.0; pp.anchor_bottom = 1.0
	pp.offset_left = 4; pp.offset_right = -4; pp.offset_top = -PANEL_TOP; pp.offset_bottom = -CARD_H - 22
	pp.mouse_filter = Control.MOUSE_FILTER_IGNORE  # 패널 빈 곳이 상소 터치를 가로채지 않게
	pp.grow_vertical = Control.GROW_DIRECTION_BEGIN  # 내용이 커져도 위로만 자라서 상소를 덮지 않음
	my_panel = pp
	ip_panel = ip
	pp.resized.connect(_layout)
	add_child(pp)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 14)
	pp.add_child(hb)
	var face: Texture2D = main.illust(main.face_name()) if not opts.has("me_name") else null
	if face:
		var fr: TextureRect = main.tex_rect(face, Vector2(116, 116))
		fr.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		hb.add_child(fr)
	var info := VBoxContainer.new()
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	info.add_theme_constant_override("separation", 2)
	hb.add_child(info)
	var r1 := HBoxContainer.new()
	info.add_child(r1)
	var me: Label = main.make_label(opts.get("me_name", main.alias() if main.disguised() else main.hero_name), 30, main.GOLD, true)
	me.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	r1.add_child(me)
	shield_lbl = main.make_label("", 26, Color("b8d4f0"), true)
	poison_lbl = main.make_label("", 26, Color("d89cff"), true)   # 이름 칸 오른쪽: 중독 남은 턴 (막기 앞)
	r1.add_child(poison_lbl)
	r1.add_child(shield_lbl)
	r1.add_theme_constant_override("separation", 14)
	p_hp_bar = _bar(Color("4f7a4a"), 24)
	info.add_child(p_hp_bar)
	p_hp_lbl = main.make_label("", 22, main.LIGHT)
	info.add_child(p_hp_lbl)
	energy_lbl = main.make_label("", 30, Color("f0c040"), true)
	info.add_child(energy_lbl)
	charm_ready = main.charm_ready() and not opts.has("me_name")
	charm_lbl = main.make_label("조개 부적", 24, CHARM_COL, true)   # 아직 안 쓴 동안만 보인다
	charm_lbl.visible = charm_ready   # 기력 바로 아래 (부적이 없거나 아직 다시 차지 않았으면 칸을 차지하지 않음)
	info.add_child(charm_lbl)
	var btns := VBoxContainer.new()
	btns.add_theme_constant_override("separation", 6)
	hb.add_child(btns)
	end_btn = main.make_button("차례\n넘기기", 24)
	end_btn.custom_minimum_size = Vector2(132, 100)
	btns.add_child(end_btn)
	end_btn.pressed.connect(_end_my_turn)
	potion_btn = main.make_button("", 22)
	potion_btn.custom_minimum_size = Vector2(132, 62)
	btns.add_child(potion_btn)
	potion_btn.pressed.connect(_use_potion)

	# 손패
	card_row = HBoxContainer.new()
	card_row.alignment = BoxContainer.ALIGNMENT_CENTER
	card_row.add_theme_constant_override("separation", 6)
	card_row.anchor_top = 1.0; card_row.anchor_bottom = 1.0; card_row.anchor_right = 1.0
	card_row.offset_top = -CARD_H - 14; card_row.offset_bottom = -14
	add_child(card_row)

	flash = ColorRect.new()
	flash.color = Color(0.7, 0.08, 0.05, 0.0)
	flash.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(flash)

	banner = main.ink_text(main.make_label("", 92, main.LIGHT, true), 24)
	banner.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	banner.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	# 차례 글씨 뒤에 까는 어두운 띠 (양끝은 옅게 사라지고 위아래에 금빛 줄)
	for b in [[Color(0.05, 0.03, 0.02), 0.82, -74.0, 74.0], [main.GOLD, 0.95, -74.0, -71.0], [main.GOLD, 0.95, 71.0, 74.0]]:
		var gr := Gradient.new()
		var c0: Color = b[0]
		gr.offsets = PackedFloat32Array([0.0, 0.22, 0.78, 1.0])
		gr.colors = PackedColorArray([Color(c0, 0.0), Color(c0, b[1]), Color(c0, b[1]), Color(c0, 0.0)])
		var gt := GradientTexture2D.new()
		gt.gradient = gr; gt.width = 256; gt.height = 4
		var band := TextureRect.new()
		band.texture = gt
		band.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		band.stretch_mode = TextureRect.STRETCH_SCALE
		band.show_behind_parent = true
		band.mouse_filter = Control.MOUSE_FILTER_IGNORE
		band.anchor_right = 1.0; band.anchor_top = 0.5; band.anchor_bottom = 0.5
		band.offset_top = b[2]; band.offset_bottom = b[3]
		banner.add_child(band)
	banner.modulate.a = 0.0
	add_child(banner)

	for e in main.deck:
		draw_pile.append(e)
	draw_pile.shuffle()
	_pick_intent()
	resized.connect(_layout)
	_layout()
	_refresh()
	_start.call_deferred()

const CARD_H := 286
const PANEL_TOP := CARD_H + 22 + 196   # 화면 아래에서 내 정보 패널 윗변까지

const HIT_SFX := {"jumeok": "punch", "baldda": "kick", "gyeot": "punch_heavy", "nalchi": "punch"}

func _start() -> void:
	main.bgm("boss_battle" if enemy.get("boss", false) else "battle")
	main.sfx("drum_start")
	await _show_banner("맞서 싸워라!")
	shield = main.next_guard
	main.next_guard = 0
	main.flags.erase("story_guard")
	var bonus: int = main.next_energy
	main.next_energy = 0
	_begin_my_turn(bonus)

var ground_bg: TextureRect
var ground_clip: Control
var foot_shadow: TextureRect
## 배경마다 적이 딛고 설 땅의 높이(그림 위에서부터). 되도록 낮은 값으로 두어 풍경이 많이 보이게 한다 — 여기 없으면 GROUND_AT
const GROUND := {"alley": 0.74, "alley_dark": 0.74, "bukchon_alley": 0.70, "canary_island": 0.80, "castle": 0.82, "castle_workshop": 0.76, "cheonsugak": 0.92, "corridor": 0.78, "corridor_fog": 0.78,
	"deck": 0.76, "den": 0.84, "den2_night": 0.84, "ferry": 0.70, "gunsan_port": 0.68, "holland_autumn": 0.90, "holland_night": 0.90, "holland_spring_hill": 0.76, "holland_summer_hill": 0.76,
	"holland_winter_road": 0.82, "island": 0.74, "jiri_foothill": 0.82, "jiri_night": 0.82, "jumak_street": 0.66, "mapo_market": 0.74, "mapo_river_night": 0.76, "mungyeong_pass": 0.68,
	"namsan_night": 0.68, "palace_night": 0.84, "palace_road": 0.70, "podocheong": 0.68, "port": 0.72, "river_road": 0.74, "salt_warehouse": 0.82, "vault": 0.84, "village_outside": 0.68,
	"yakbang": 0.86, "yakbang_calm": 0.82, "yanjing": 0.72}
## 앞쪽에 좌판·상자가 있는 그림: [땅 높이, 확대, 가로 맞춤(0 왼쪽 ~ 1 오른쪽)] — 적이 물건을 밟고 서지 않게 비켜 놓는다
const GROUND_FIX := {"jangteo": [0.90, 1.3, 1.0], "jangteo_autumn": [0.90, 1.3, 1.0], "mapo_warehouse": [0.88, 1.3, 0.0]}
const FOOT_GAP := {"rat": 0.116}   # 그림 아래쪽에 빈 자리가 있는 적: 그만큼 내려 세운다
var ground_name := ""
const GROUND_AT := 0.8
var enemy_full := Vector2.ZERO   # 적 그림 원래 크기 (줄일 때 기준)

func _layout() -> void:
	if size.y < 200:
		return
	if enemy_full == Vector2.ZERO:
		enemy_full = enemy_sprite.custom_minimum_size if enemy_sprite.custom_minimum_size != Vector2.ZERO else enemy_sprite.size
	# 내 정보 패널 윗변 = 화면 아래 - 상소 줄 - 패널 높이 (패널 높이가 아직 0이면 기본값)
	var ph: float = my_panel.size.y if my_panel and my_panel.size.y > 40 else 196.0
	var ptop: float = size.y - CARD_H - 22 - ph
	# 다음 수 알림: 적 이름·체력 띠 바로 아래
	var tbot: float = (top_panel.position.y + top_panel.size.y) if top_panel and top_panel.size.y > 20 else 150.0
	if ip_panel:
		ip_panel.position.y = tbot + 8
	# 적 그림: 발끝이 내 정보 패널 바로 위에 닿게
	var bottom: float = ptop - 22   # 발밑 그림자가 보일 만큼 띄운다
	var room: float = max(220.0, bottom - (tbot + 8 + (ip_panel.size.y if ip_panel else 70) + 8))
	var k: float = min(1.0, room / max(1.0, enemy_full.y))
	var sz := enemy_full * k * float(BATTLE_SCALE.get(enemy_id, 1.0))
	enemy_sprite.custom_minimum_size = sz
	enemy_sprite.size = sz
	enemy_sprite.pivot_offset = sz * Vector2(0.5, 1.0)
	enemy_base = Vector2((size.x - sz.x) / 2.0, bottom - sz.y * (1.0 - float(FOOT_GAP.get(enemy_id, 0.0)))).floor()
	enemy_sprite.position = enemy_base
	foot_shadow.size = Vector2(sz.x * 0.86, 46.0)
	foot_shadow.position = Vector2((size.x - foot_shadow.size.x) / 2.0, bottom - 33.0)
	if ground_bg.texture:
		var gs: Vector2 = ground_bg.texture.get_size()
		var gf: Array = GROUND_FIX.get(ground_name, [GROUND.get(ground_name, GROUND_AT), 1.0, 0.5])
		var gk: float = maxf(size.x / gs.x * float(gf[1]), (bottom - 150.0) / (gs.y * float(gf[0])))   # 가로를 꽉 채우고, 위쪽이 비지 않게
		ground_clip.size = Vector2(size.x, ptop + ph * 0.5)
		ground_bg.size = gs * gk
		ground_bg.position = Vector2((size.x - ground_bg.size.x) * float(gf[2]), bottom - ground_bg.size.y * float(gf[0]))
	if banner:   # 차례·싸움 시작·승리 글씨: "다음 수" 이름표와 내 상태창 사이 그림의 한가운데
		banner.offset_top = tbot + 8 + (ip_panel.size.y if ip_panel else 70.0)
		banner.offset_bottom = ptop - size.y

func _bar(col: Color, h: int) -> ProgressBar:
	var b := ProgressBar.new()
	b.show_percentage = false
	b.custom_minimum_size = Vector2(0, h)
	var bgs := StyleBoxFlat.new()
	bgs.bg_color = Color("2a1a10"); bgs.border_color = main.GOLD; bgs.set_border_width_all(3)
	bgs.set_corner_radius_all(4)
	var fs := StyleBoxFlat.new()
	fs.bg_color = col; fs.set_corner_radius_all(3)
	b.add_theme_stylebox_override("background", bgs)
	b.add_theme_stylebox_override("fill", fs)
	b.max_value = 1.0
	b.step = 0.0
	return b

func _show_banner(text: String) -> void:
	banner.text = text
	banner.add_theme_color_override("font_color", Color("ffb09a") if text == "상대의 차례" or text.begins_with("패배") else Color("ffe9a8"))   # 나는 금빛, 상대는 붉은빛
	banner.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(banner, "modulate:a", 1.0, 0.25)
	tw.tween_interval(1.1)   # 차례 알림은 읽을 수 있게 조금 오래 띄운다
	tw.tween_property(banner, "modulate:a", 0.0, 0.45)
	await tw.finished

# ── 상대 예고 ───────────────────────────────────────────
## 마지막 대결(장 끝 보스)들 — 여기는 강화·특수기 제외
## 보스 미세 조정: "적@장" → 배수. 5장 궁궐 길 검은 사내 약병 1개, 약방 4개 썼다는 실제 기록에 맞춰 계산 (1장 검은 사내는 약병 0개로 이겼다는 기록에 맞춰 올림)
const BOSS_TUNE := {
	"shadow_s@1": 1.40,
	"dogyeol@2": 1.10, "seohwi@2": 1.12,
	"dogyeol@3": 1.12, "shadow_s@3": 1.50, "heukdu1@3": 1.05, "heukdu2@3": 1.04, "seohwi2@3": 1.10,
	"baegun_mask@4": 1.10, "seohwi3@4": 1.15, "heukdu@4": 0.92,
	"shadow_s@5": 1.55, "shadow@5": 0.78,
	"cheong_merchant@7": 1.20, "pirate_boss@7": 0.95, "haejeok@7": 0.71, "rat@8": 1.25,
	"jeong_shadow1@9": 1.12, "jeong_shadow@9": 0.94}
const FINALS := ["baegun", "seohwi", "shadow", "darae"]
## 중간보스 특수기: 세 번째 차례마다 예고하고 쓴다
const SPECIALS := {
	"dogyeol": "pierce", "heukdu1": "multi", "heukdu2": "drain", "heukdu": "multi",
	"baegun_mask": "sap", "seohwi2": "multi",
	"shadow_s": "sap", "pirate_boss": "multi", "cheong_merchant": "sap", "seohwi": "glare", "seohwi3": "glare", "jeong_shadow": "drain"}
const SP_INFO := {
	"multi": {"n": "연타", "desc": "%d씩 세 번 공격"},
	"pierce": {"n": "방어 깨기", "desc": "막기를 무시하고 %d"},
	"drain": {"n": "흡혈", "desc": "공격 %d · 준 만큼 회복"},
	"sap": {"n": "기력 빼앗기", "desc": "공격 %d · 다음 차례 기력 -1"},
	"glare": {"n": "애체 반사", "desc": "공격 %d · 다음 상소 -1장"}}
var is_mid := false
var e_turn_no := 0
var sap_next := 0
var glare_next := 0
var poison_turns := 0   # 중독: 내 차례 시작마다 체력 -POISON_DMG
var poison_fresh := false   # 방금 독 공격을 맞음: 바로 다음 내 차례는 건너뛰고 그다음 차례부터 깎인다 (연달아 두 번 깎이지 않게)
const POISON_DMG := 3
## 조개 부적(7장 섬마을에서 귀한 약을 준 보답): 두세 맵에 한 번, 체력이 최대 체력의 20% 이하가 되면 10 회복
const CHARM_AT := 0.2   # 최대 체력의 20%
const CHARM_HEAL := 10
const CHARM_COL := Color("7fe6dc")   # 바다빛
var charm_ready := false
var charm_lbl: Label

func _check_charm() -> void:
	if not charm_ready or main.hp <= 0 or main.hp > main.max_hp * CHARM_AT:
		return
	charm_ready = false
	main.charm_used()
	await get_tree().create_timer(0.5).timeout   # 맞은 숫자를 먼저 보여 주고
	var h: int = mini(main.max_hp - main.hp, CHARM_HEAL)
	main.hp += h
	main.sfx("potion")
	flash.color = Color(1.0, 0.75, 0.5, 0.4)
	create_tween().tween_property(flash, "color:a", 0.0, 0.8)
	_float_text("조개 부적이 빛난다! 체력 +%d" % h, "me", CHARM_COL, 2.0)
	_refresh()
	await get_tree().create_timer(2.3).timeout   # 글이 다 사라진 뒤에 다음 차례 알림이 나오게

func _pick_intent() -> void:
	if is_mid and e_turn_no % 3 == 2 and e_charge < int(enemy["charge"]):
		var kind: String = SPECIALS.get(enemy_id, ["multi", "pierce", "drain", "sap"][enemy_id.hash() % 4])
		var base := 0
		for mv in enemy["moves"]:
			if mv["t"] == "atk":
				base = max(base, int(mv["v"]))
		var v: int = int(ceil(base * 0.45)) if kind == "multi" else (base if kind != "pierce" else int(base * 0.8))
		intent = {"n": SP_INFO[kind]["n"], "t": "atk", "v": v, "sp": kind}
		return
	if e_charge >= int(enemy["charge"]):
		intent = enemy["heavy"].duplicate()
		intent["heavy"] = true
	else:
		var moves: Array = enemy["moves"]
		intent = moves[e_move_idx % moves.size()].duplicate()

func _intent_text() -> String:
	var s := "다음 수: %s · " % intent["n"]
	if intent["t"] == "atk":
		s += "공격 %d" % intent["v"]
	else:
		s += "막기 %d" % intent["v"]
	if intent.has("poison"):
		s += " · 중독"
	if intent.get("heavy", false):
		s = "필살! " + s
	if intent.has("sp"):
		s = "특수기! %s · " % intent["n"] + SP_INFO[intent["sp"]]["desc"] % intent["v"]
	return s

# ── 내 차례 ─────────────────────────────────────────────
func _begin_my_turn(bonus := 0) -> void:
	if over:
		return
	turn += 1
	if turn > 1:
		await _show_banner("나의 차례")
	energy = max(1, BASE_ENERGY + bonus - sap_next)
	if sap_next > 0:
		_float_text("기력을 빼앗겼다! (-%d)" % sap_next, "me", Color("ff9a80"))
		sap_next = 0
	if poison_fresh:
		poison_fresh = false
	elif poison_turns > 0:   # 독으로는 쓰러지지 않음 (체력 1 남김)
		poison_turns -= 1
		var pd: int = min(POISON_DMG, main.hp - 1)
		main.hp -= pd
		main.sfx("hurt")
		flash.color = Color(0.5, 0.1, 0.6, 0.3)
		create_tween().tween_property(flash, "color:a", 0.0, 0.45)
		_float_text("독이 퍼진다! 체력 -%d" % pd, "me", Color("c890f0"))
		_refresh()
		await get_tree().create_timer(0.5).timeout
		await _check_charm()
	var hand_n: int = HAND_SIZE - glare_next
	if glare_next > 0:
		_float_text("애체 빛에 눈이 부시다! (상소 -1장)", "me", Color("ffe08a"))
		glare_next = 0
	for i in hand_n:
		_draw_one()
		await get_tree().create_timer(0.13).timeout
	my_turn = true
	_refresh()

func _draw_one() -> void:
	if draw_pile.is_empty():
		draw_pile = discard.duplicate()
		discard.clear()
		draw_pile.shuffle()
	if draw_pile.is_empty():
		return
	var e: Dictionary = draw_pile.pop_back()
	hand.append(e)
	main.sfx("card_draw", -8.0)
	var w: int = 134 if hand.size() <= 5 else int((size.x - 12 - 6 * (hand.size() - 1)) / hand.size())
	var b: Button = main.card_button(e, w, CARD_H)
	b.set_meta("entry", e)
	b.modulate.a = 0.0
	card_row.add_child(b)
	b.pressed.connect(func(): _play(b, e))
	create_tween().tween_property(b, "modulate:a", 1.0, 0.22)
	_refresh()

func _play(b: Button, e: Dictionary) -> void:
	if not my_turn or over:
		return
	var c: Dictionary = GameData.stats(e["id"], e["lv"])
	if energy < int(c["cost"]):
		_float_text("기력이 모자라요", "me", Color("f0a080"))
		var sh := create_tween()
		sh.tween_property(b, "position:x", b.position.x + 10, 0.05)
		sh.tween_property(b, "position:x", b.position.x, 0.05)
		return
	my_turn = false
	energy -= int(c["cost"])
	main.stat_card(e["id"])
	var hi := hand.find(e)
	if hi >= 0:
		hand.remove_at(hi)
	discard.append(e)
	_refresh()
	var tw := create_tween()
	tw.tween_property(b, "modulate", Color(1.3, 1.2, 1.0, 0.0), 0.16)
	await tw.finished
	card_row.remove_child(b)
	b.queue_free()
	_float_text("%s!  %s" % [c["name"], String(c["desc"]).replace("\n", " · ")], "me", CARD_COL.get(e["id"], main.GOLD), 0.0, true)
	if c.has("dmg"):
		main.sfx(HIT_SFX.get(e["id"], "punch"))
		_hit_enemy(int(c["dmg"]))
	if c.has("block"):
		shield += int(c["block"])
		main.sfx("block")
	if c.has("slow"):
		var before := e_charge
		e_charge = max(0, e_charge - int(c["slow"]))
		main.sfx("powder" if e["id"] == "gochu" else "whoosh")
		if before != e_charge:
			_plaque_msg("막혔다!  기세가 꺾였다!" if acting and intent_lbl.text == "막혔다!" else "기세가 꺾였다!", BREAK_COL)
		_pick_intent()
	if c.has("coin"):
		main.coins += int(c["coin"])
	await get_tree().create_timer(0.4).timeout
	if e_hp <= 0:
		_win()
		return
	my_turn = true
	_refresh()

func _hit_enemy(dmg: int) -> void:
	var through := dmg
	if e_block > 0:
		var absorbed: int = min(e_block, dmg)
		e_block -= absorbed
		through = dmg - absorbed
	e_hp = max(0, e_hp - through)
	if through > 0:
		_float_text("체력 -%d" % through, "foe", Color("ffdf6a"))
	else:
		_plaque_msg("막혔다!", BLOCK_COL)
	enemy_sprite.modulate = Color(1.7, 1.6, 1.5)
	var tw := create_tween()
	tw.tween_property(enemy_sprite, "position", enemy_base + Vector2(18, 0), 0.06)
	tw.tween_property(enemy_sprite, "position", enemy_base - Vector2(14, 0), 0.08)
	tw.tween_property(enemy_sprite, "position", enemy_base, 0.08)
	tw.parallel().tween_property(enemy_sprite, "modulate", Color.WHITE, 0.25)
	_refresh()

var potion_at := 0
func _use_potion() -> void:
	if not my_turn or over or main.potions + main.potions_small <= 0 or main.hp >= main.max_hp:
		return
	if Time.get_ticks_msec() - potion_at < 600:   # 한 번 눌렀는데 두 번 마셔지지 않게
		return
	potion_at = Time.get_ticks_msec()
	if main.potions > 0 and main.potions_small > 0:
		main.popup_choices("어떤 약을 마실까요?", [{"text": "진한 탕약 · 체력 회복 +40 (%d병)" % main.potions},
			{"text": "묽은 탕약 · 체력 회복 +20 (%d병)" % main.potions_small}, {"text": "그만두기"}], func(k: int):
				if k < 2:
					_drink(k == 0))
		return
	_drink(main.potions > 0)

func _drink(big: bool) -> void:
	if big:
		main.potions -= 1
	else:
		main.potions_small -= 1
	var before: int = main.hp
	main.hp = min(main.max_hp, main.hp + (main.potion_heal() if big else 20))
	main.sfx("potion")
	_float_text("체력 +%d" % (main.hp - before), "me", Color("8fd0a0"))
	if poison_turns > 0:
		poison_turns = 0
		_float_text("중독이 풀렸다!", "me", Color("c890f0"))
	_refresh()

func _end_my_turn() -> void:
	if not my_turn or over:
		return
	my_turn = false
	_refresh()
	var kids := card_row.get_children()
	for i in kids.size():
		create_tween().tween_property(kids[i], "modulate:a", 0.0, 0.2).set_delay(i * 0.05)
	await get_tree().create_timer(0.5).timeout
	for b in kids:
		card_row.remove_child(b)
		b.queue_free()
	discard.append_array(hand)
	hand.clear()
	_refresh()
	if not ally.is_empty():
		await _ally_turn()
		if e_hp <= 0:
			_win()
			return
	_enemy_turn()

func _ally_turn() -> void:
	await _show_banner(ally["name"] + "의 차례")
	_float_text(ally.get("line", ""), "me", Color("f0c040"))
	await get_tree().create_timer(0.35).timeout
	main.sfx("punch_heavy")
	_hit_enemy(int(ally.get("dmg", 5)))
	if ally.has("block"):
		shield += int(ally["block"])
		main.sfx("block")
	_refresh()
	await get_tree().create_timer(BEAT).timeout

# ── 상대 차례 ───────────────────────────────────────────
## 예고 이름표에 지금 일어난 일을 잠깐 적는다 (예고는 금빛, 쓴 기술은 하늘빛, 기세 꺾임은 연둣빛, 막힘은 은빛). 끝나면 다음 예고로 돌아간다.
const ACT_COL := Color("8fe3ff")
const BREAK_COL := Color("b4f77f")
const BLOCK_COL := Color("e6e6e6")   # 내 공격이 막힘: 은빛
var plaque_tw: Tween
func _plaque_msg(text: String, col: Color, hold := 1.1) -> void:
	if plaque_tw and plaque_tw.is_valid():
		plaque_tw.kill()
	acting = true
	intent_lbl.text = text
	intent_lbl.add_theme_font_size_override("font_size", 28)
	_plaque_color(col)
	ip_panel.offset_left = -250.0; ip_panel.offset_right = 250.0   # 칸 크기는 예고 때와 똑같이, 글과 색만 바뀐다
	plaque_tw = ip_panel.create_tween()
	plaque_tw.tween_interval(hold)
	plaque_tw.tween_callback(func():
		acting = false
		_refresh_intent())

func _enemy_turn() -> void:
	main.sfx("whoosh", -6.0)
	await _show_banner("상대의 차례")
	var act := intent
	_plaque_msg(act["n"] + "!", ACT_COL, 1.8 if act["t"] == "atk" else 1.1)   # 피해 글씨가 떠 있는 동안 기술 이름도 남아 있게
	await get_tree().create_timer(BEAT).timeout
	if act["t"] == "atk":
		var tw := create_tween()
		tw.tween_property(enemy_sprite, "scale", Vector2(1.06, 1.06), 0.18)
		tw.parallel().tween_property(enemy_sprite, "position", enemy_base + Vector2(0, 36), 0.18)
		tw.tween_property(enemy_sprite, "scale", Vector2.ONE, 0.22)
		tw.parallel().tween_property(enemy_sprite, "position", enemy_base, 0.22)
		await get_tree().create_timer(0.18).timeout
		var dmg := 0
		var hits: int = 3 if act.get("sp", "") == "multi" else 1
		for h in hits:
			var d: int = int(act["v"])
			if act.get("sp", "") != "pierce":
				var blocked: int = min(shield, d)
				shield -= blocked
				d -= blocked
			dmg += d
			if hits > 1 and h < hits - 1:
				main.sfx("punch")
				await get_tree().create_timer(0.15).timeout
		main.hp = max(0, main.hp - dmg)
		if dmg > 0: took_dmg = true
		if act.get("sp", "") == "drain" and dmg > 0:
			e_hp = min(int(enemy["hp"]), e_hp + dmg)
			_float_text("체력 +%d" % dmg, "foe", Color("9ae08a"))
		if act.has("poison") and dmg > 0:
			poison_turns = int(act["poison"])
			poison_fresh = true
		if act.get("sp", "") == "sap":
			sap_next = 1
		if act.get("sp", "") == "glare":
			glare_next = 1
		main.sfx("hurt_heavy" if act.get("heavy", false) else ("hurt" if dmg > 0 else "block"))
		if dmg > 0:
			flash.color = Color(0.7, 0.08, 0.05, 0.45 if act.get("heavy", false) else 0.3)
			create_tween().tween_property(flash, "color:a", 0.0, 0.45)
			_float_text("체력 -%d" % dmg, "me", Color("ff6a5a"))
			if act.has("poison"):
				_float_text("중독되었다! (%d턴)" % poison_turns, "me", Color("c890f0"))
		else:
			_float_text("모두 막아냈다!", "me", Color("b8d4f0"))
	else:
		e_block += int(act["v"])
		main.sfx("block")
	e_turn_no += 1
	if act.get("heavy", false):
		e_charge = 0
	elif not act.has("sp"):
		e_charge += 1
		e_move_idx += 1
	_pick_intent()
	_refresh()
	await _check_charm()
	await get_tree().create_timer(BEAT).timeout
	if main.hp <= 0:
		await get_tree().create_timer(0.5).timeout   # 체력이 다 깎이는 모습까지 보여 주고
		over = true
		main.sfx("gong")
		if opts.get("lose_ok", false):
			main.stat_add("losses")
			await _show_banner("패배…")
			main.hp = max(1, main.max_hp / 2)
			main.end_battle(self)
			if on_win.is_valid():
				on_win.call()
			return
		if enemy.get("boss", false): main.stat_add("boss_losses")
		main.game_over(main.fmt("{alias|은} 그만 쓰러지고 말았다…" if main.disguised() else "{name|은} 그만 쓰러지고 말았다…"))
		return
	_begin_my_turn()

# ── 끝 ──────────────────────────────────────────────────
var took_dmg := false

func _win() -> void:
	over = true
	main.stat_add("wins")
	# 칭호용 기록
	if not enemy.get("boss", false): main.stat_add("kills")
	if turn <= 1: main.stat_add("one_turn")
	if not took_dmg: main.stat_add("no_dmg")
	if main.hp <= 5: main.stat_add("close_call")
	main.sfx("victory")
	main.coins += int(enemy["coin"])
	var gain := "엽전 +%d푼" % enemy["coin"]
	if enemy.get("boss", false) and main.chapter <= 2:   # 초반(1~2장) 큰 싸움 보상: 약병 1개
		main.potions += 1
		gain += " · 약병 +1"
	var tw := create_tween()
	tw.tween_property(enemy_sprite, "modulate:a", 0.0, 0.7)
	create_tween().tween_property(foot_shadow, "modulate:a", 0.0, 0.7)
	await tw.finished
	await _show_banner("승리!")
	if opts.get("no_reward", false):
		if enemy["coin"] > 0 or gain.contains("약병"):
			main.popup("%s 물리쳤다!\n\n(%s)" % [main.josa(enemy["name"], "을", "를"), gain.trim_prefix("엽전 +0푼 · ")], "계속", func():
				main.end_battle(self)
				if on_win.is_valid():
					on_win.call(), "", "", "", true)
		else:
			main.end_battle(self)
			if on_win.is_valid():
				on_win.call()
		return
	main.popup("%s 물리쳤다!\n\n(%s)" % [main.josa(enemy["name"], "을", "를"), gain.trim_prefix("엽전 +0푼 · ")], "전리품 챙기기", func():
		main.choose_reward(func():
			main.end_battle(self)
			if on_win.is_valid():
				on_win.call()), "", "", "", true)

var plaque_line: StyleBoxTexture
func _plaque_color(col: Color) -> void:   # 이름표의 글씨와 테두리를 같은 색으로
	intent_lbl.add_theme_color_override("font_color", col)
	plaque_line.modulate_color = col
	ip_panel.queue_redraw()

var acting := false   # 적이 기술을 쓰는 중 (이름표에 기술 이름이 떠 있음)
func _refresh_intent() -> void:
	intent_lbl.text = _intent_text()
	# 긴 예고(특수기 설명 등)는 글자를 줄여 화면 안 한 줄에 맞춘다
	var isz := 28
	while isz > 20 and intent_lbl.get_theme_font("font").get_string_size(intent_lbl.text, HORIZONTAL_ALIGNMENT_LEFT, -1, isz).x > 600:
		isz -= 1
	intent_lbl.add_theme_font_size_override("font_size", isz)
	# 창은 늘 화면 가운데: 글 폭에 맞춰 양쪽을 똑같이 (최소 500)
	var iw: float = max(500.0, ip_panel.get_combined_minimum_size().x)
	ip_panel.offset_left = -iw / 2.0; ip_panel.offset_right = iw / 2.0
	_plaque_color(Color("ff9a80") if (intent.get("heavy", false) or intent.has("sp")) else main.GOLD)

## 체력 막대: 바로 깎이지 않고, 줄어든 만큼 다른 색으로 바뀐 채 잠깐 머물다가 천천히 깎인다. 회복은 찰 만큼 연둣빛으로 먼저 보여 주고 천천히 차오른다.
const HP_LOST := {"foe": Color("ffd66b"), "me": Color("ff6b4a")}
const HP_GAIN := Color("b9f58a")
var hp_shown := {}   # 지금 막대에 보이는 체력
var hp_goal := {}
var hp_ghost := {}
var hp_tw := {}
func _hp_draw(side: String) -> void:
	var foe := side == "foe"
	var bar: ProgressBar = e_hp_bar if foe else p_hp_bar
	var mx: float = maxf(1.0, float(enemy["hp"] if foe else main.max_hp))
	var shown: float = hp_shown[side]
	var goal: float = hp_goal[side]
	bar.value = minf(shown, goal) / mx
	var g: ColorRect = hp_ghost[side]
	g.visible = absf(shown - goal) > 0.01
	g.color = HP_LOST[side] if shown > goal else HP_GAIN
	g.anchor_left = clampf(minf(shown, goal) / mx, 0.0, 1.0); g.anchor_right = clampf(maxf(shown, goal) / mx, 0.0, 1.0)
	g.offset_left = 0; g.offset_right = 0
	var n := int(ceil(shown - 0.001))
	if foe:
		e_hp_lbl.text = "체력 %d / %d" % [n, enemy["hp"]]
	else:
		p_hp_lbl.text = "체력 %d / %d · 남은 상소 %d" % [n, main.max_hp, draw_pile.size()]

func _hp_to(side: String, v: int) -> void:
	if not hp_shown.has(side):   # 싸움 시작: 움직임 없이 바로
		var g := ColorRect.new()
		g.color = HP_LOST[side]
		g.anchor_bottom = 1.0; g.offset_top = 3; g.offset_bottom = -3
		g.mouse_filter = Control.MOUSE_FILTER_IGNORE
		(e_hp_bar if side == "foe" else p_hp_bar).add_child(g)
		hp_ghost[side] = g
		hp_shown[side] = float(v); hp_goal[side] = float(v)
	elif int(hp_goal[side]) != v:
		hp_goal[side] = float(v)
		if hp_tw.has(side) and hp_tw[side].is_valid():
			hp_tw[side].kill()
		var from: float = hp_shown[side]
		var tw := create_tween()
		hp_tw[side] = tw
		tw.tween_interval(0.35)
		tw.tween_method(func(x: float):
			hp_shown[side] = x
			_hp_draw(side), from, float(v), 0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_hp_draw(side)

func _refresh() -> void:
	_hp_to("foe", e_hp)
	e_block_lbl.text = "막기 %d" % e_block if e_block > 0 else ""
	for i in charge_row.get_child_count():
		var seg: Panel = charge_row.get_child(i)
		var sb := StyleBoxFlat.new()
		sb.set_corner_radius_all(3)
		sb.border_color = main.GOLD; sb.set_border_width_all(2)
		sb.bg_color = Color("d9602a") if i < e_charge else Color("2a1a10")
		seg.add_theme_stylebox_override("panel", sb)
	if not acting:
		_refresh_intent()
	_hp_to("me", main.hp)
	energy_lbl.text = "기력 " + "●".repeat(energy) + "○".repeat(max(0, BASE_ENERGY - energy))
	charm_lbl.modulate.a = 1.0 if charm_ready else 0.0
	shield_lbl.text = "막기 %d" % shield if shield > 0 else ""
	poison_lbl.text = "중독 %d" % poison_turns if poison_turns > 0 else ""
	potion_btn.text = "약병 %d" % (main.potions + main.potions_small)
	potion_btn.disabled = not my_turn or main.potions + main.potions_small <= 0
	end_btn.disabled = not my_turn
	for k in card_row.get_children():
		if k.has_meta("entry"):
			var en: Dictionary = k.get_meta("entry")
			var gone: bool = not hand.has(en)
			k.disabled = gone or not my_turn
			k.mouse_filter = Control.MOUSE_FILTER_IGNORE if gone else Control.MOUSE_FILTER_STOP
			k.self_modulate = Color(1, 1, 1) if (gone or energy >= int(GameData.stats(en["id"], en["lv"])["cost"])) else Color(0.6, 0.6, 0.6)

## 싸움 글씨: 움직이지 않고 정해진 자리에 뜬다.
## me = 주인공 상태창 바로 위("나의 차례" 아래), foe = 맨 위 적 상태창 이름 줄의 맨 오른쪽 한 자리. 둘 다 늘 한 칸만.
const ME_BOX := Vector2(500, 70)   # 내 알림 칸: 적 "다음 수" 이름표와 같은 크기
const CARD_COL := {"jumeok": Color("ffc27a"), "baldda": Color("ff9d5c"), "pum": Color("8fd0ff"), "gyeot": Color("ffa9c8"), "gochu": Color("b4f77f"), "nalchi": Color("f0c040")}
var nm_lbl: Label   # 적 이름 줄
var float_now := {"me": null, "foe": null}   # 지금 떠 있는 글 (각각 한 칸)
const ME_GAP := 850   # 내 알림이 잇달아 생기면 앞 글을 이만큼(1000분의 1초) 보여 주고 바꾼다
var me_next_at := 0

## 네모칸 이름표 (글씨와 테두리가 같은 색) — 적 이름표와 같은 그림
func _me_box(t: String, col: Color) -> PanelContainer:
	var b := PanelContainer.new()
	b.add_theme_stylebox_override("panel", main.plaque_style())
	var line: StyleBoxTexture = main.tex_box("plaque_line", 22, 14)
	line.modulate_color = col
	b.draw.connect(func(): line.draw(b.get_canvas_item(), Rect2(Vector2.ZERO, b.size)))
	var l: Label = main.make_label(t, 28, col, true)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(l)
	b.custom_minimum_size = ME_BOX
	return b

func _float_text(t: String, side: String, col: Color, stay := 0.0, card := false) -> void:   # stay: 또렷하게 머무는 시간(초), card: 내가 쓴 기술 (기다리지 않고 바로 바뀜)
	if side == "me":   # 늘 한 칸: 앞 글을 잠깐 보여 준 뒤 그 자리에서 새 글로 바뀐다
		var now := Time.get_ticks_msec()
		if not card and now < me_next_at:
			create_tween().tween_callback(_show_float.bind(t, side, col, stay)).set_delay((me_next_at - now) / 1000.0)
			me_next_at += ME_GAP
			return
		me_next_at = now if card else now + ME_GAP
	_show_float(t, side, col, stay)

func _show_float(t: String, side: String, col: Color, stay: float) -> void:
	if is_instance_valid(float_now[side]):   # 적도 나도 한 자리: 앞 글을 지우고 그 자리에
		float_now[side].queue_free()
	var l: Control = _me_box(t, col) if side == "me" else main.ink_text(main.make_label(t, 40, col, true), 8)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	float_now[side] = l
	add_child(l)
	# 글자 길이와 상관없이 가운데 정렬, 화면 밖으로 나가지 않게
	var sz: Vector2 = l.get_combined_minimum_size()
	if side == "me":
		l.size = sz
		l.position = Vector2(clampf((size.x - sz.x) / 2.0, 12.0, maxf(12.0, size.x - sz.x - 12.0)), my_panel.position.y - 12.0 - sz.y)
	else:   # 적 상태창 안: 이름 줄의 맨 오른쪽
		var row: Control = nm_lbl
		var ry: float = row.global_position.y - global_position.y + row.size.y / 2.0
		var right: float = e_hp_bar.global_position.x - global_position.x + e_hp_bar.size.x
		if e_block > 0:   # "막기 10"이 아직 남아 있으면 그 왼쪽에
			right -= e_block_lbl.get_minimum_size().x + 18.0
		l.position = Vector2(right - sz.x, ry - sz.y / 2.0)
	# 체력 숫자(체력 -12)는 짧게, 기술 이름·알림 글은 읽을 수 있게 조금 더
	var num := t.begins_with("체력 ")
	var hold := stay if stay > 0.0 else (0.9 if num else 1.4)
	var tw := l.create_tween()
	tw.tween_interval(hold)
	tw.tween_property(l, "modulate:a", 0.0, 0.3)
	tw.tween_callback(l.queue_free)
