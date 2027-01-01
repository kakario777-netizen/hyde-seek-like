extends Control
## 화면 전환과 조선풍 공용 UI (한지·목각 테두리·놋쇠 장석·상소문 카드)

var TITLE_FONT: FontFile = load("res://assets/fonts/SongMyung-Regular.ttf")
var BODY_FONT: FontFile = load("res://assets/fonts/GowunBatang-Bold.ttf")
var HANJA_FONT: FontFile = load("res://assets/fonts/Hanja-Subset.otf")
var HANJA_FONT2: FontFile = load("res://assets/fonts/Hanja-Extra.ttf")   # 廣州 등 모자란 한자
const StoryScreen := preload("res://scripts/story_screen.gd")
const BoardScreen := preload("res://scripts/board_screen.gd")
const StageScreen := preload("res://scripts/stage_screen.gd")
const BattleScreen := preload("res://scripts/battle_screen.gd")
const TitleScreen := preload("res://scripts/title_screen.gd")
const AudioMgr := preload("res://scripts/audio.gd")

const INK := Color("231a14")
const INK_SOFT := Color("5a4030")
const GOAL_BROWN := Color("6b3a1e")
const RED := Color("9a2c22")
const GOLD := Color("d9b45a")
const LIGHT := Color("f3e6c8")
const STEP_WORD := ["", "한", "두", "세", "네", "다섯", "여섯"]

# 진행 상태
var hero_name := "연이"
var raining := false      # 지금 대화·장면에 비가 내리는가 (대사의 "rain" 키로 켜고 끔)
var stage_rain := false   # 지금 맵이 비 오는 맵인가

## 배경 그림에 맞는 날리기 효과(꽃잎·단풍·눈·꽃씨). 없는 배경이거나 비가 오면 null
var scene_fx := {}   # 이 이야기에서 배경마다 따로 정한 효과 (대사의 "fx" 키). 없으면 배경 이름 그대로
func note_fx(line: Dictionary, first := false) -> void:
	if first and line.has("bg"):
		scene_fx = {}
	if line.has("fx") and line.has("bg"):
		scene_fx[line["bg"]] = line["fx"]

func fx_for(bg: String) -> String:
	return scene_fx.get(bg, bg)

func make_fx(bg: String, where := "talk") -> Control:
	if where == "talk":
		bg = fx_for(bg)
	var FX: Script = load("res://scripts/bg_fx.gd")
	if raining or not FX.shows(bg, where):
		return null
	var f: Control = FX.new()
	f.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	f.setup(bg, where)
	return f

func make_rain() -> Control:
	return load("res://scripts/rain_fx.gd").new()
var max_hp := 50
var hp := 50
## 엽전: 들어오고 나간 양을 엔딩 기록용으로 함께 센다 (불러오기·새 게임 중에는 세지 않음)
var track_stats := false
var coins := 0:
	set(v):
		if track_stats:
			if v > coins:
				stat_add("coin_in", v - coins)
			elif v < coins:
				stat_add("coin_out", coins - v)
		coins = v

## 플레이 기록 (세이브마다 따로)
var play_sec := 0.0
var stats := {}
var app_active := true

func stat_add(key: String, n := 1) -> void:
	stats[key] = int(stats.get(key, 0)) + n

func stat_card(id: String) -> void:
	var cu: Dictionary = stats.get("cards", {})
	cu[id] = int(cu.get(id, 0)) + 1
	stats["cards"] = cu

func _process(delta: float) -> void:
	if app_active and phase != "title":
		play_sec += delta

static func fmt_time(sec: float) -> String:
	var m := int(sec) / 60
	return "%d시간 %d분" % [m / 60, m % 60] if m >= 60 else "%d분" % m
var potions := 2        # 탕약(약병) — 최대 체력의 60% 회복 (최소 40)

func potion_heal() -> int:
	return maxi(40, roundi(max_hp * 0.6))
var potions_small := 0  # 묽은 탕약(2단계, 체력 회복 +20)
var herbs := 0          # 약초 주머니 (맵에서 주운 약초가 계속 쌓임)
var deck: Array = []
var chapter := 1
var stage_idx := 0
var flags := {}
var next_energy := 0   # 다음 전투 첫 차례 기력 보너스
var next_guard := 0    # 다음 전투 시작 막기

var current: Control
var board: Control  # 전투 동안 보드를 숨겨 두었다가 되돌림

var audio: Node

func _ready() -> void:
	get_tree().create_timer(1.0).timeout.connect(func(): load("res://scripts/boot.gd").mark_ok())
	BODY_FONT.fallbacks = [HANJA_FONT, HANJA_FONT2]
	TITLE_FONT.fallbacks = [BODY_FONT, HANJA_FONT, HANJA_FONT2]
	audio = AudioMgr.new()
	add_child(audio)
	load_settings()
	var bg := TextureRect.new()
	bg.texture = ui("hanji_dark")
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.modulate = Color(0.45, 0.36, 0.3)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	_setup_autosave()
	show_title()
	_debug_capture()

# 개발용: godot ... -- capture=board out=파일.png  → 해당 화면을 찍고 종료
func _debug_capture() -> void:
	var args := {}
	for a in OS.get_cmdline_user_args():
		var kv: PackedStringArray = a.split("=")
		if kv.size() == 2:
			args[kv[0]] = kv[1]
	if not args.has("capture"):
		return
	deck = make_deck(GameData.START_DECK)
	match args["capture"]:
		"name": ask_name(Callable())
		"settings":
			font_idx = int(args.get("font", "0")); apply_font()
			open_settings()
		"story": play_story(GameData.PROLOGUE.slice(int(args.get("from", "5"))), show_title)
		"end": play_story(GameData.CHAPTER1_END.slice(int(args.get("from", "0"))), show_title)
		"board":
			chapter = int(args.get("ch", "1"))
			stage_idx = int(args.get("st", "0"))
			start_board()
			if args.has("pos"):   # 확인용: 그 칸에 말을 세워 본다
				await get_tree().create_timer(0.3).timeout
				board.pos = int(args["pos"]); board.token.position = board._node_px(board.pos)
				board._set_ship(board._at_sea(board.pos), false)
				board.token_pic.flip_h = board.on_ship and board._node_px(board.pos + 1).x < board._node_px(board.pos).x
				board._focus(board.token.position, false, 0.0)
		"flow":
			# 자동으로 버튼·대사를 넘기며 흐름이 끊기지 않는지 확인
			chapter = int(args.get("ch", "1"))
			stage_idx = int(args.get("st", "0"))
			start_board()
			await get_tree().create_timer(1.5).timeout
			if args.has("clear"):
				board._stage_clear()
			if args.has("chclear"):
				chapter_clear()
			for k in int(args.get("steps", "40")):
				await get_tree().create_timer(0.5).timeout
				var clicked := false
				for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
					for b in l.find_children("*", "Button", true, false):
						if b.is_visible_in_tree() and not b.disabled:
							b.pressed.emit(); clicked = true; break
					if clicked: break
				if not clicked and current and current.has_method("_advance"):
					current.typing = false
					if current.waiting_choice:
						for b in current.choice_box.get_children():
							b.pressed.emit(); break
					else:
						current._advance()
			print("FLOW chapter=", chapter, " stage=", stage_idx, " phase=", phase, " screen=", current.get_script().resource_path.get_file() if current else "none")
		"stageintro":   # 맵 시작 목표 팝업 확인용
			chapter = int(args.get("ch", "1"))
			stage_idx = int(args.get("st", "0"))
			last_goal = args.get("goal", "")
			start_board()
			await get_tree().create_timer(1.5).timeout
			if args.has("next"):
				for b in get_tree().root.find_children("*", "Button", true, false):
					if b.text == "다음" or b.name == "TapNext":
						b.pressed.emit(); break
				await get_tree().create_timer(0.8).timeout
		"stagewalk":
			chapter = int(args.get("ch", "1"))
			stage_idx = int(args.get("st", "0"))
			start_board()
			await get_tree().create_timer(1.0).timeout
			if is_instance_valid(get_tree().root.find_child("Panel", true, false)):
				pass
			await get_tree().create_timer(1.2).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			board.busy = false
			if args.has("fork"):
				for i in board.tiles.size():
					if board.tiles[i]["next"].size() > 1:
						board.pos = i; board.token.position = board.tile_center(i); break
			board._deal()
			if args.has("boss"):   # 확인용: 보스 칸을 화면에 비춰 본다
				for i in board.tiles.size():
					if board.tiles[i]["type"] == "boss":
						board._focus(board.tile_center(i), false); break
			if args.has("boss"):
				args["still"] = "1"
			if args.has("brewhint"):
				herbs = 6
				board._brew_hint()
			if args.has("brew"):
				herbs = 6; coins = 12
				show_brew(board._update_hud)
			await get_tree().create_timer(0.8).timeout
			if not args.has("still"):
				board.card_row.get_child(0).pressed.emit()
			if args.has("pop"):   # 이야기 칸 팝업 확인용
				var tk: Dictionary = board._talk_at(int(args["pop"]))
				if args.has("pic"): tk = {"who": "복면 하수인", "pic": args["pic"], "text": "비켜라. 대비마마께 가는 길은 여기서 끝이다."}
				popup(tk["text"] + "\n\n(약병 +1)", "고맙습니다", Callable(), tk["who"], tk.get("pic", ""))
			if args.has("say"):   # 동행 말주머니 확인용
				await get_tree().create_timer(2.5).timeout
				if args.has("long"):
					board._bubble(board.follower, "할아버지가 늘 그랬어. 바닷바람 맞고 자란 약초가 제일 독하고 제일 귀하다고. 조심해서 캐야 해!")
				else:
					board.comp_say("herb")
		"voyage":
			chapter = 7; stage_idx = 0
			start_board()
			await get_tree().create_timer(1.5).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			var vi := -1
			for i in board.nodes.size():
				if board.nodes[i].get("type", "") == "voyage":
					vi += 1
					if vi == int(args.get("v", "0")):
						start_voyage(board.nodes[i]["stage"], func(): print("VOYAGE_BACK"))
						break
			await get_tree().create_timer(1.8).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			board.busy = false
			board._deal()
			if args.has("finish"):
				board._stage_clear()
				await get_tree().create_timer(0.5).timeout
				for k in 20:
					for cl in get_tree().root.find_children("*", "CanvasLayer", true, false):
						var bs: Array = cl.find_children("*", "Button", true, false)
						if bs.size() > 0:
							bs[0].pressed.emit(); break
					await get_tree().create_timer(0.25).timeout
				print("BOARD_IS_WORLD ", board.get_script().resource_path, " cleared=", board.cleared.keys())
		"records":
			hero_name = "연이"; play_sec = 26640.0
			stats = {"brew_small": 18, "brew_big": 9, "herbs": 212, "coin_in": 864, "coin_out": 731, "wins": 96, "losses": 2, "cards": {"jumeok": 48, "pum": 30}}
			show_records(func(): open_title_book())
		"titlebook":
			open_title_book()
		"titlebg":
			seed(int(args.get("seed", "1")))
			show_title()
			if args.has("gal"):
				await get_tree().create_timer(0.5).timeout
				current._open_gallery()
		"slots":
			show_title()
		"cards":
			var bg := ColorRect.new(); bg.color = Color("3a2c22"); bg.set_anchors_preset(Control.PRESET_FULL_RECT); add_child(bg)
			var hb := HBoxContainer.new(); hb.position = Vector2(12, 120); hb.add_theme_constant_override("separation", 10); add_child(hb)
			for lv in [1, 2, 3]:
				hb.add_child(card_button({"id": "baldda", "lv": lv}))
			var hb2 := HBoxContainer.new(); hb2.position = Vector2(12, 420); hb2.add_theme_constant_override("separation", 10); add_child(hb2)
			for lv in [4, 5]:
				hb2.add_child(card_button({"id": "baldda", "lv": lv}))
		"chstory":
			chapter = int(args.get("ch", "2"))
			stage_idx = int(args.get("st", str(stage_idx)))
			if args.has("flag"): flags[args["flag"]] = true
			var all_l: Array = StoryData.lines(args.get("key", "CH2_INTRO"))
			var fr := int(args.get("from", "0"))
			var sl: Array = all_l.slice(fr)
			if not sl.is_empty() and not sl[0].has("bg"):   # 중간부터 볼 때도 그 장면의 배경을 이어서
				for j in range(fr - 1, -1, -1):
					if all_l[j].has("bg"):
						sl[0] = sl[0].duplicate(); sl[0]["bg"] = all_l[j]["bg"]; break
			play_story(sl, show_title)
		"chpop":
			chapter = int(args.get("ch", "2"))
			start_board()
			await get_tree().create_timer(0.6).timeout
			dialog_chain(StoryData.lines(args.get("key", "C2_DOGYEOL")).slice(int(args.get("from", "0"))), Callable())
		"battle":
			chapter = int(args.get("ch", "1"))
			stage_idx = int(args.get("st", "0"))
			start_board()
			start_battle(args.get("enemy", "pojol"), Callable(), {"ally": args.get("ally", ""), "lose_ok": args.has("lose")})
			if args.has("clean"):
				await get_tree().create_timer(0.5).timeout
				for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
					l.queue_free()
			if args.has("sp"):
				await get_tree().create_timer(0.6).timeout
				current.e_turn_no = 2
				current._pick_intent()
				current._refresh()
			if args.has("auto"):
				var bs = current
				await get_tree().create_timer(3.0).timeout
				for k in 3:
					var kids: Array = bs.card_row.get_children()
					for b in kids:
						if not b.disabled:
							b.pressed.emit(); break
					await get_tree().create_timer(1.0).timeout
				bs._end_my_turn()
		"walk":
			start_board()
			await get_tree().create_timer(2.0).timeout
			var kids: Array = board.card_row.get_children()
			kids[0].pressed.emit()
		"bag":
			deck.append({"id": "jumeok", "lv": 2})
			start_board()
			await get_tree().create_timer(0.9).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			show_bag()
		"shop":
			coins = 9
			start_board()
			await get_tree().create_timer(0.9).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			coins = 60; goods = {"smoke": 2, "charm": 1}
			open_shop(Callable(), "보따리장수", board.data.get("bg", "jangteo"))
			if args.has("bag"):
				for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
					l.queue_free()
				show_goods()
			elif args.has("buy"):
				await get_tree().create_timer(0.3).timeout
				var bs: Array = get_tree().root.find_children("*", "Button", true, false).filter(func(b): return b.text.ends_with("푼"))
				bs[1].pressed.emit()
		"reward":
			start_board()
			choose_reward(Callable())
		"talk":
			start_board()
			var t: Dictionary = GameData.TALKS[int(args.get("n", "0"))]
			popup(t["text"], "고맙습니다", Callable(), t["who"], t["pic"])
		"event":
			start_board()
			await get_tree().create_timer(0.5).timeout
			dialog_chain(GameData.STORY2 if args.get("n", "1") == "2" else GameData.STORY1, Callable())
		"menu":
			start_board()
			await get_tree().create_timer(1.0).timeout
			save_game("1")
			open_slots("load")
		"loadtest":
			coins = 7; hero_name = "수정"; alias_name = "막동"
			start_board()
			await get_tree().create_timer(1.5).timeout
			board.pos = 12; board.days_left = 20
			save_game("2")
			hero_name = "x"; coins = 0
			load_game("2")
			await get_tree().create_timer(1.5).timeout
			print("LOADTEST ", hero_name, " ", alias_name, " ", coins, " pos=", board.pos, " days=", board.days_left)
		"loadtest2":
			chapter = int(args.get("ch", "3")); stage_idx = int(args.get("st", "1"))
			start_board()
			await get_tree().create_timer(1.5).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			board.pos = 9; board.turns_left = 7; board.cleared[3] = true
			print("BEFORE pos=", board.pos, " turns=", board.turns_left, " seed=", board.map_seed, " phase=", phase)
			save_game("3")
			var sd := read_save("3")
			print("SAVED phase=", sd.get("phase"), " has_board=", sd.has("board"), " ver=", sd.get("ver"))
			load_game("3")
			await get_tree().create_timer(1.5).timeout
			print("AFTER pos=", board.pos, " turns=", board.turns_left, " seed=", board.map_seed, " cleared=", board.cleared.keys())
		"loadtest3":
			chapter = 7; stage_idx = 0
			start_board()
			await get_tree().create_timer(1.5).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			var vi := -1
			for i in board.nodes.size():
				if board.nodes[i].get("type", "") == "voyage":
					vi = i; break
			board.pos = vi
			start_voyage(board.nodes[vi]["stage"], func(): print("BACK"))
			await get_tree().create_timer(1.5).timeout
			for l in get_tree().root.find_children("*", "CanvasLayer", true, false):
				l.queue_free()
			board.pos = 7; board.turns_left = 5
			print("BEFORE vi=", vi, " sub=", sub_stage.get("map"), " pos=", board.pos)
			save_game("3")
			load_game("3")
			await get_tree().create_timer(2.0).timeout
			print("AFTER sub=", sub_stage.get("map"), " pos=", board.pos, " turns=", board.turns_left, " world_pos=", world_board.pos if world_board else -1)
		"over":
			start_board()
			game_over("해가 저물었다.\n\"게 섰거라! 통금 시각에 어딜 쏘다니느냐!\"\n순라꾼에게 붙잡히고 말았다…", "sunra")
	await get_tree().create_timer(float(args.get("wait", "1.6"))).timeout
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(args.get("out", "user://shot.png"))
	get_tree().quit()

# ── 화면 전환 ───────────────────────────────────────────
func _swap(screen: Control, keep_old := false) -> void:
	if current and not keep_old:
		current.queue_free()
	elif current:
		current.hide()
		current.process_mode = Node.PROCESS_MODE_DISABLED
	current = screen
	screen.set("main", self)
	add_child(screen)
	screen.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

func show_title() -> void:
	if board:
		board.queue_free(); board = null
	_swap(TitleScreen.new())

func new_game() -> void:
	ask_name(func():
		track_stats = false
		max_hp = 50; hp = 50; coins = 20; potions = 5; potions_small = 0; herbs = 8
		play_sec = 0.0; stats = {}; track_stats = true
		chapter = 1; stage_idx = 0; flags = {"hp_plus10": true}; next_energy = 0; next_guard = 0; goods = {}
		deck = make_deck(GameData.START_DECK)
		phase = "prologue"
		play_story(chapter_lines("intro"), start_board))

func ch_cfg() -> Dictionary:
	return StoryData.CHAPTERS.get(chapter, StoryData.CHAPTERS[1])

func chapter_lines(key: String) -> Array:
	return StoryData.lines(ch_cfg().get(key, ""))

func make_deck(ids: Array) -> Array:
	var d := []
	for id in ids:
		d.append({"id": id, "lv": 1})
	return d

func play_story(lines: Array, on_done: Callable) -> void:
	raining = false
	stage_rain = false
	var s := StoryScreen.new()
	s.lines = lines
	s.on_done = on_done
	_swap(s)

## 지금 맵이 세계 지도 보드인가 (7장 전체, 또는 장 중간의 귀향 만리길 같은 보드 맵)
func board_cfg() -> Dictionary:
	var c := ch_cfg()
	var st: Array = c.get("stages", [])
	if not c.get("world", false) and stage_idx < st.size() and st[stage_idx].has("board"):
		var d: Dictionary = st[stage_idx].duplicate()
		d["title"] = c.get("title", "")
		d["stage_board"] = true
		return d
	return c

func is_world_board() -> bool:
	return ch_cfg().get("world", false) or board_cfg().get("stage_board", false)

func start_board() -> void:
	hp = max_hp
	_charm_enter()
	_mark_map_items()
	last_dialog_bg = ""
	next_energy = 0; next_guard = int(flags.get("story_guard", 0))   # 이야기에서 받은 막기는 다음 맵 첫 전투까지 남긴다
	board = BoardScreen.new() if is_world_board() else StageScreen.new()
	phase = "board"
	_swap(board)
	autosave.call_deferred("자동 저장")

## opts: {"lose_ok": 져도 이야기 진행, "ally": 동료 id}
## 지금 함께 다니는 동료 (전투 도움 대신 대화로 함께한다)
func companion() -> String:
	if not sub_stage.is_empty():   # 항해 중 들르는 맵: 그 장의 동행이 따라온다
		return sub_stage.get("ally", ch_cfg().get("stage_ally", ""))
	var st: Array = ch_cfg().get("stages", [])
	var a: String = ch_cfg().get("stage_ally", "")
	if stage_idx < st.size() and st[stage_idx].has("ally"):
		a = st[stage_idx]["ally"]
	elif a == "seohwi" and flags.has("wed_dogyeol"):
		a = "dogyeol"   # 윤도결을 고른 뒤의 추억 길은 윤도결과 함께
	return a

## 동행 그림: 맵에 따라 옷차림이 다르면(ally_pic) 그 그림으로
func comp_pic() -> String:
	var c: Dictionary = StoryData.COMPANION.get(companion(), {})
	var st: Array = ch_cfg().get("stages", [])
	if not sub_stage.is_empty() and sub_stage.has("ally_pic"):
		return sub_stage["ally_pic"]
	if sub_stage.is_empty() and stage_idx < st.size() and st[stage_idx].has("ally_pic"):
		return st[stage_idx]["ally_pic"]
	return c.get("pic", "")

var last_dialog_bg := ""
var comp_k := 0
## 동행이 말없이 따라오는 맵 (예: 6장 비 내리는 밤길의 서휘)
func quiet_ally() -> bool:
	var ch: Dictionary = StoryData.CHAPTERS.get(chapter, {})
	var sts: Array = ch.get("stages", [])
	return stage_idx >= 0 and stage_idx < sts.size() and sts[stage_idx].get("quiet_ally", false)

func comp_line(kind: String) -> String:
	if quiet_ally():
		return ""
	var c: Dictionary = StoryData.COMPANION.get(companion(), {})
	var arr: Array = c.get(kind, [])
	if arr.is_empty():
		return ""
	comp_k += 1
	return arr[comp_k % arr.size()]

const FINAL_COMP := {
	"baegun": [{"who": "{alias}", "pose": "hero_disguise_angry", "text": "서휘. 이건… 제가 끝내야 해요."},
		{"who": "서휘", "pose": "seohwi", "text": "…그래. 이건 네 싸움이다.\n나는 저 문 앞을 지키겠다. 아무도 못 들어오게."}],
	"shadow": [{"who": "{name}", "pose": "hero_girl_angry", "text": "나리, 저 사람의 패거리를 막아 주세요.\n의원님은… 제가 되찾을 거예요."},
		{"who": "윤도결", "pose": "jongsagwan", "text": "가라. 포졸들과 내가 뒤를 막는다.\n허 의원은 네가 데려와라."}],
}

## 지금 맵을 가리키는 이름
func charm_key() -> String:
	return "charm@%d/%d/%s" % [chapter, stage_idx, str(sub_stage.get("map", sub_stage.get("name", "")))]

## 조개 부적은 한 번 빛나면 두세 맵 뒤에 다시 찬다 (charm_rest: 앞으로 몇 맵을 더 지나야 하는지)
func charm_ready() -> bool:
	return bool(flags.get("c7_gave", false)) and int(flags.get("charm_rest", 0)) <= 0

func charm_used() -> void:
	flags["charm_rest"] = randi_range(2, 3)

## 새 맵에 들어설 때 하나씩 줄인다. 쓰러져서 같은 맵을 다시 할 때는 그 맵에 처음 들어왔을 때로 되돌린다
func _charm_enter() -> void:
	if flags.get("charm_map", "") == charm_key():
		flags["charm_rest"] = int(flags.get("charm_in", 0))
		return
	flags["charm_map"] = charm_key()
	flags["charm_rest"] = maxi(0, int(flags.get("charm_rest", 0)) - 1)
	flags["charm_in"] = flags["charm_rest"]

func start_battle(enemy_id: String, on_win: Callable, opts := {}) -> void:
	# 싸움 직전 주머니 상태를 기억해 둔다 — 지고 "다시 하기"를 누르면 약병을 쓰기 전으로 되돌린다
	battle_snap = {"potions": potions, "potions_small": potions_small, "herbs": herbs, "charm_rest": int(flags.get("charm_rest", 0)), "story_guard": int(flags.get("story_guard", 0))}
	var comp := companion()
	if enemy_id in ["shadow_s", "seohwi"]:
		comp = ""   # 화엄골 대숲의 한밤 / 약방 서휘 첫 대결: 동행(다래)은 곁에 없다 (동행 대사 없음)
	if comp != "" and not opts.get("comp_done", false) and not opts.has("me_name") and not quiet_ally():
		var c: Dictionary = StoryData.COMPANION.get(comp, {})
		opts = opts.duplicate(); opts["comp_done"] = true
		var me := "{alias}" if disguised() else "{name}"
		var pre: Array = FINAL_COMP.get(enemy_id, [])
		if pre.is_empty() and c.has("pre"):
			pre = [{"who": me, "pic": hero_pose(), "text": comp_line("pre_me")}, {"who": c["name"], "pic": comp_pic(), "text": comp_line("pre")}]
		# 대장(보스·중간보스)과 싸운 뒤에는 동행의 한마디를 띄우지 않는다 (싸우기 전 대사는 그대로)
		var is_boss: bool = GameData.ENEMIES.get(enemy_id, {}).get("boss", false)
		var post_line: String = comp_line("post") if not (is_boss or FINAL_COMP.has(enemy_id) or enemy_id in ["jeong_shadow1", "jeong_shadow"]) else ""
		var win := on_win
		if post_line != "":
			win = func(): dialog_chain([{"who": c["name"], "pic": comp_pic(), "text": post_line}], on_win)
		dialog_chain(pre, func(): start_battle(enemy_id, win, opts))
		return
	if goods_count("charm") > 0:
		use_goods("charm"); next_guard += 10
	if goods_count("pill") > 0:
		use_goods("pill"); next_energy += 1
	var b := BattleScreen.new()
	var stl: Array = ch_cfg().get("stages", [])
	if stage_idx < stl.size() and stl[stage_idx].has("me_name") and not opts.has("me_name"):
		opts = opts.duplicate(); opts["me_name"] = stl[stage_idx]["me_name"]
	if not opts.has("ally"):
		var st: Array = ch_cfg().get("stages", [])
		if stage_idx < st.size() and st[stage_idx].has("ally"):
			opts = opts.duplicate(); opts["ally"] = st[stage_idx]["ally"]
		elif ch_cfg().has("stage_ally"):
			opts = opts.duplicate(); opts["ally"] = ch_cfg()["stage_ally"]
	# 맵 끝(도착 칸)의 싸움: 지면 맵 처음이 아니라 그 싸움부터 다시
	if opts.get("retry_here", false) and not opts.get("lose_ok", false) and not retry_cb.is_valid():
		var h_eid := enemy_id
		var h_win := on_win
		var h_opts := opts
		retry_cb = func(): start_battle(h_eid, h_win, h_opts)
		on_win = func():
			retry_cb = Callable()
			h_win.call()
	# 만리길 큰 판에서 진 싸움: 그 칸에서 그 싸움부터 다시
	elif is_world_board() and world_board == null and board is BoardScreen and not retry_cb.is_valid():
		var r_eid := enemy_id
		var r_win := on_win
		var r_opts := opts
		retry_cb = func(): start_battle(r_eid, r_win, r_opts)
		on_win = func():
			retry_cb = Callable()
			r_win.call()
	b.enemy_id = enemy_id
	b.on_win = on_win
	b.opts = opts
	autosave()
	_swap(b, true)

## 만리길 판 → 여정 맵(작은 맵) → 다시 판으로
var sub_stage: Dictionary = {}
var world_board: Control = null
var voyage_done: Callable

## 쉼터 칸: 조선 땅에서는 주막(주모), 그 밖에서는 장소에 맞게
func rest_event(bg := "") -> Dictionary:
	var ev: Dictionary = GameData.REST.duplicate()
	if bg in ["deck", "deck_night", "sea", "holland_port"]:
		ev["title"] = "선실"; ev.erase("pic")
		ev["text"] = "선실 해먹에 몸을 누이고 한숨 푹 잤다.\n뱃사람이 끓여 준 수프에 기운이 돈다.\n\n(체력 회복 +20)"
	elif bg in ["island", "canary_island"]:   # 바타비아·카나리아 섬마을
		ev["title"] = "섬마을 오두막"; ev.erase("pic")
		ev["text"] = "마을 사람이 오두막 그늘을 내주어 잠시 쉬어 갔다.\n따끈한 죽 한 그릇에 기운이 돈다.\n\n(체력 회복 +20)"
	elif bg == "palace_night":   # 몰래 들어간 밤의 궁궐
		ev["title"] = "숨 고르기"; ev.erase("pic")
		ev["text"] = "빈 전각 툇마루 밑에 몸을 숨기고 잠시 숨을 골랐다.\n\n(체력 회복 +20)"
	elif (chapter == 7 and bg != "river_road") or bg in ["yanjing", "port"]:
		ev["title"] = "객잔"; ev.erase("pic")
		ev["text"] = "길가 객잔에 들러 잠시 쉬어 갔다.\n낯선 땅의 따뜻한 국수에 기운이 돈다.\n\n(체력 회복 +20)"
	elif chapter == 8 or bg in ["holland", "holland_night", "holland_autumn", "holland_coast", "holland_winter", "holland_winter_road", "holland_spring_hill", "holland_summer_hill", "mill_moon", "holland_port", "holland_tulip_town", "dutch_mill_hut"]:   # 화란 땅 (마지막 장 첫 맵들 포함)
		ev["title"] = "여관"; ev.erase("pic")
		ev["text"] = "풍차 옆 작은 여관에 들러 잠시 쉬어 갔다.\n따끈한 빵과 수프에 기운이 돈다.\n\n(체력 회복 +20)"
	elif bg in ["castle", "vault", "corridor", "corridor_fog", "castle_workshop", "cheonsugak"]:
		ev["title"] = "숨 고르기"; ev.erase("pic")
		ev["text"] = "빈 곳간 구석에 몸을 숨기고 잠시 숨을 골랐다.\n\n(체력 회복 +20)"
	return ev

## 맵 사건 고르기: 다래가 곁에 없으면 다래가 나오는 사건은 빼고
## 아직 수배 중인가 (5장 궁에 들어가 의녀가 된 뒤로는 수배가 풀림)
func still_wanted() -> bool:
	return chapter < 5 or (chapter == 5 and stage_idx == 0)

func pick_event(pool: Array) -> Dictionary:
	if companion().begins_with("darae"):
		var dk: Array = pool.filter(func(ev): return not (ev.get("title", "") == "관아 검문" and not still_wanted()))
		return (dk if not dk.is_empty() else pool).pick_random()
	var ok: Array = pool.filter(func(ev): return ev.get("pic", "") != "friend" and not str(ev.get("text", "")).contains("다래") and not (ev.get("title", "") == "관아 검문" and not still_wanted()))
	return (ok if not ok.is_empty() else pool).pick_random()

func start_voyage(cfg: Dictionary, on_done: Callable, restore := {}) -> void:
	world_board = board
	sub_stage = cfg
	voyage_done = on_done
	if restore.is_empty():   # 불러오기가 아니라 새로 들어갈 때
		_charm_enter()
		_mark_map_items()
		hp = max_hp   # 바다 지도에서 작은 맵으로 들어갈 때도 체력을 다 채운다
	var s := StageScreen.new()
	s.restore = restore
	board = s
	_swap(s, true)
	autosave.call_deferred()

func end_voyage() -> void:
	if board and is_instance_valid(board):
		board.queue_free()
	board = world_board
	world_board = null
	sub_stage = {}
	current = board
	board.process_mode = Node.PROCESS_MODE_INHERIT
	board.show()
	hp = max_hp   # 작은 맵(항구·마을)을 마치고 바다 지도로 돌아가면 체력을 다 채운다
	if board.has_method("_update_hud"):
		board._update_hud()
	if voyage_done.is_valid():
		voyage_done.call()
	autosave.call_deferred()

func end_battle(battle: Control) -> void:
	battle.queue_free()
	current = board
	board.process_mode = Node.PROCESS_MODE_INHERIT
	board.show()
	autosave.call_deferred()

func chapter_clear() -> void:
	if board:
		board.queue_free(); board = null
	current = null
	phase = "ending"
	var cfg := ch_cfg()
	play_story(chapter_lines("end"), func():
		if cfg.has("end_battle"):
			_end_duel(cfg)
		elif cfg.has("epilogue"):
			play_story(StoryData.lines(cfg["epilogue"]), func():
				show_records(func():
					phase = "title"
					show_title()))
		else:
			_next_chapter())

## 엔딩 기록 화면
const CARD_TITLE := {"jumeok": "붓끝이 매서운 의원", "baldda": "붓끝이 매서운 의원", "gyeot": "붓끝이 매서운 의원", "nalchi": "붓끝이 매서운 의원",
	"pum": "철벽 상소의 의원", "gochu": "꾀 많은 의원"}

## 칭호 목록: 위에 있을수록 먼저 붙는 칭호. 한 번 끝낼 때 조건이 맞는 칭호는 모두 모음에 들어간다.
const TITLES := [
	["불패의 의녀", "한 번도 쓰러지지 않고 끝내기"],
	["꺾이지 않는 의원", "쓰러진 전투 1~3번으로 끝내기"],
	["칠전팔기 의원", "쓰러진 전투 10번 이상으로 끝내기"],
	["내의원 탕약 장인", "탕약 30첩 이상 달이기"],
	["팔도 약초꾼", "약초 150뿌리 이상 모으기"],
	["한양 제일 알뜰 의원", "모은 엽전의 절반 이상 남기기"],
	["통 큰 의원", "모은 엽전의 90% 이상 쓰기"],
	["붓끝이 매서운 의원", "공격 상소를 가장 많이 올리기"],
	["철벽 상소의 의원", "품밟기를 가장 많이 올리기"],
	["꾀 많은 의원", "고춧가루를 가장 많이 올리기"],
	["한 방의 의원", "첫 차례 안에 적을 쓰러뜨린 전투 30번"],
	["상처 하나 없이", "체력이 하나도 안 깎인 채 이긴 전투 20번"],
	["아슬아슬한 의원", "체력 5 이하로 버티다 이긴 전투 10번"],
	["대장 사냥꾼", "한 판에서 대장전을 한 번도 지지 않고 모두 이기기"],
	["골목의 해결사", "일반 적 50명 쓰러뜨리기 (대장 제외)"],
	["한양 왈패들의 악몽", "일반 적 120명 쓰러뜨리기 (대장 제외)"],
	["팔도에 이름난 주먹 의원", "일반 적 200명 쓰러뜨리기 (대장 제외)"],
	["발 빠른 의원", "남은 시각 보너스를 300푼 이상 받기"],
	["들키지 않는 그림자", "감시꾼 눈에 한 번도 들키지 않고 끝내기"],
	["참견쟁이 의원", "동네 사람 말 거는 칸 40번 밟기"],
	["느긋한 여행자", "플레이 시간 10시간 넘기기"],
	["돌아온 의원", "완주 3번"],
	["서휘의 반려", "서휘와 혼례를 올리기"],
	["윤도결의 반려", "윤도결과 혼례를 올리기"],
	["두 길을 걸은 의원", "서휘 결말과 윤도결 결말을 둘 다 보기 (여러 판에 걸쳐 모음)"],
	["한양의 의원", "다른 칭호 없이 끝내기"],
	["허씨 약방의 주인", "다른 칭호를 모두 모으기 (「한양의 의원」 제외)"],
]

func _title_ok(name: String) -> bool:
	var lost := int(stats.get("losses", 0))
	var bs := int(stats.get("brew_small", 0)); var bb := int(stats.get("brew_big", 0))
	var cin := int(stats.get("coin_in", 0)); var cout := int(stats.get("coin_out", 0))
	var top := _top_card()
	match name:
		"불패의 의녀": return lost == 0
		"꺾이지 않는 의원": return lost >= 1 and lost <= 3
		"칠전팔기 의원": return lost >= 10
		"내의원 탕약 장인": return bs + bb >= 30
		"팔도 약초꾼": return int(stats.get("herbs", 0)) >= 150
		"한양 제일 알뜰 의원": return cin > 0 and cout * 2 <= cin
		"통 큰 의원": return cin > 0 and cout * 10 >= cin * 9
		"붓끝이 매서운 의원", "철벽 상소의 의원", "꾀 많은 의원": return top != "" and CARD_TITLE.get(top, "") == name
		"한 방의 의원": return int(stats.get("one_turn", 0)) >= 30
		"상처 하나 없이": return int(stats.get("no_dmg", 0)) >= 20
		"아슬아슬한 의원": return int(stats.get("close_call", 0)) >= 10
		"대장 사냥꾼": return int(stats.get("boss_losses", 0)) == 0
		"골목의 해결사": return int(stats.get("kills", 0)) >= 50
		"한양 왈패들의 악몽": return int(stats.get("kills", 0)) >= 120
		"팔도에 이름난 주먹 의원": return int(stats.get("kills", 0)) >= 200
		"발 빠른 의원": return int(stats.get("time_bonus", 0)) >= 300
		"들키지 않는 그림자": return int(stats.get("spotted", 0)) == 0
		"참견쟁이 의원": return int(stats.get("talks", 0)) >= 40
		"느긋한 여행자": return play_sec >= 36000.0
		"돌아온 의원": return int(title_book().get("_clears", 0)) + 1 >= 3
		"두 길을 걸은 의원":
			var bk := title_book()
			var ends: Array = bk.get("_endings", [])
			var me := "dogyeol" if flags.has("wed_dogyeol") else "seohwi"
			return ("seohwi" in ends or bk.has("서휘의 반려") or me == "seohwi") and ("dogyeol" in ends or bk.has("윤도결의 반려") or me == "dogyeol")
		"서휘의 반려": return not flags.has("wed_dogyeol")
		"윤도결의 반려": return flags.has("wed_dogyeol")
	return false

func earned_titles() -> Array:
	var out: Array = []
	var spouse: Array = []
	for t in TITLES:
		if not t[0] in ["한양의 의원", "허씨 약방의 주인"] and _title_ok(t[0]):
			(spouse if t[0].ends_with("의 반려") else out).append(t[0])
	if out.is_empty():
		out.append("한양의 의원")
	# 최종 칭호: 이번 판 칭호와 칭호 모음을 합쳐 다른 칭호를 모두 모았으면
	var book := title_book()
	var all_ok := true
	for t in TITLES:
		if not t[0] in ["허씨 약방의 주인", "한양의 의원"] and not (book.has(t[0]) or t[0] in out or t[0] in spouse):
			all_ok = false
	if all_ok:
		out.push_front("허씨 약방의 주인")
	return out + spouse   # 반려 칭호는 대표 칭호가 되지 않고 모음에만 들어간다

func ending_title() -> String:
	return earned_titles()[0]

## 칭호 모음 (세이브와 상관없이 이 기기에 모두 모인다)
const TITLE_BOOK := "user://titles.json"

func title_book() -> Dictionary:
	if not FileAccess.file_exists(TITLE_BOOK):
		return {}
	var d = JSON.parse_string(FileAccess.get_file_as_string(TITLE_BOOK))
	if not d is Dictionary:
		return {}
	if d.has("한양 숨바꼭질의 주인"):   # 옛 게임 이름으로 받은 칭호를 새 이름으로 잇는다
		d["허씨 약방의 주인"] = d["한양 숨바꼭질의 주인"]
		d.erase("한양 숨바꼭질의 주인")
	return d

func _record_titles() -> Array:
	var book := title_book()
	var fresh: Array = []
	var today := Time.get_date_string_from_system()
	for t in earned_titles():
		if not book.has(t):
			book[t] = {"date": today, "hero": hero_name}
			fresh.append(t)
	book["_clears"] = int(book.get("_clears", 0)) + 1
	var ends: Array = book.get("_endings", [])
	var me := "dogyeol" if flags.has("wed_dogyeol") else "seohwi"
	if not me in ends:
		ends.append(me)
	book["_endings"] = ends
	var f := FileAccess.open(TITLE_BOOK, FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify(book))
	return fresh

func open_title_book() -> void:
	var o := _overlay("칭호 모음")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var book := title_book()
	var got := 0
	for t in TITLES:
		if book.has(t[0]):
			got += 1
	vb.add_child(_note("모은 칭호 %d / %d  ·  완주 %d번" % [got, TITLES.size(), int(book.get("_clears", 0))], RED))
	var sc := ScrollContainer.new()
	sc.custom_minimum_size = Vector2(600, 860)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	sc.scroll_deadzone = 8
	var list := VBoxContainer.new()
	list.mouse_filter = Control.MOUSE_FILTER_PASS
	list.add_theme_constant_override("separation", 10)
	list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sc.add_child(list)
	vb.add_child(sc)
	for t in TITLES:
		var has: bool = book.has(t[0])
		var row := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color("f3e6c8") if has else Color("cfccc6")
		sb.border_color = Color("b0883a") if has else Color("a3a09a")
		sb.set_border_width_all(3); sb.set_corner_radius_all(10); sb.set_content_margin_all(14)
		row.add_theme_stylebox_override("panel", sb)
		row.mouse_filter = Control.MOUSE_FILTER_PASS   # 칸 위에서 끌어도 목록이 내려가게
		var col := VBoxContainer.new()
		col.mouse_filter = Control.MOUSE_FILTER_PASS
		if has:
			col.add_child(make_label("「%s」" % t[0], 30, RED))
		# 못 얻은 칭호는 이름 없이 조건만, 회색으로
		var sub := "%s\n%s · %s 때 얻음" % [t[1], str(book[t[0]].get("date", "")), str(book[t[0]].get("hero", ""))] if has else "조건: %s" % t[1]
		var dl := make_label(sub, 22, INK_SOFT if has else Color("7d7a75"))
		dl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		col.add_child(dl)
		row.add_child(col)
		list.add_child(row)
	var close := make_button("닫기", 30)
	close.custom_minimum_size = Vector2(300, 84)
	close.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close.pressed.connect(func(): layer.queue_free())
	vb.add_child(close)

func _top_card() -> String:
	var cu: Dictionary = stats.get("cards", {})
	var best := ""; var n := 0
	for k in cu:
		if int(cu[k]) > n:
			n = int(cu[k]); best = k
	return best

func show_records(cb: Callable) -> void:
	var top := _top_card()
	var cu: Dictionary = stats.get("cards", {})
	var card_txt := "%s (%d회)" % [GameData.CARDS[top]["name"], int(cu[top])] if top != "" else "—"
	var t := "━━ 허씨 약방 · 완 ━━\n%s\n\n" % hero_name
	t += "플레이 시간   %s\n" % fmt_time(play_sec)
	t += "달인 탕약   %d첩\n" % (int(stats.get("brew_small", 0)) + int(stats.get("brew_big", 0)))
	t += "모은 약초   %d뿌리\n" % int(stats.get("herbs", 0))
	t += "모은 엽전   %d푼\n" % int(stats.get("coin_in", 0))
	t += "쓴 엽전   %d푼\n" % int(stats.get("coin_out", 0))
	t += "가장 많이 올린 상소   %s\n" % card_txt
	t += "이긴 전투   %d번 · 쓰러진 전투 %d번" % [int(stats.get("wins", 0)), int(stats.get("losses", 0))]
	_record_titles()   # 칭호 모음은 뺐지만, 어떤 엔딩을 봤는지 기록은 남긴다(처음 화면 그림에 씀)
	popup(t, "처음 화면으로", cb, "여정의 기록", "", "", true)

## 장 끝의 싸움(예: 다래와의 다툼) — 이기든 지든 이야기는 이어진다
func _end_duel(cfg: Dictionary) -> void:
	var holder := Control.new()
	board = holder
	add_child(holder)
	retry_cb = func():   # 지면 이 싸움부터 다시
		holder.queue_free(); board = null
		_end_duel(cfg)
	start_battle(cfg["end_battle"], func():
		retry_cb = Callable()
		holder.queue_free(); board = null
		play_story(StoryData.lines(cfg.get("end_after", "")), _next_chapter), {"no_reward": true})

## 작은 맵 하나를 끝내고 다음 맵으로
func next_stage() -> void:
	stage_idx += 1
	if board:
		board.queue_free(); board = null
	current = null
	start_board()

func _next_chapter() -> void:
	if StoryData.CHAPTERS.has(chapter + 1):
		chapter += 1
		stage_idx = 0
		phase = "prologue"
		play_story(chapter_lines("intro"), start_board)
		autosave.call_deferred("새 장 자동 저장")
	else:
		phase = "title"
		show_title()

var retry_cb := Callable()   # 장 끝 싸움처럼 맵 밖에서 진 경우: 그 싸움부터 다시
var battle_snap := {}        # 싸움 직전의 약병·묽은 탕약·약초 수

## 맵에 들어설 때의 주머니: 쓰러져서 맵 처음부터 다시 할 때, 그 맵에서 쓴 것을 돌려준다 (저장에도 함께 남는다)
func _mark_map_items() -> void:
	flags["map_in"] = {"key": charm_key(), "potions": potions, "herbs": herbs, "coins": coins, "goods": goods.duplicate()}

func _restore_map_items(key: String) -> void:
	if not battle_snap.is_empty():
		potions = maxi(potions, int(battle_snap["potions"]))
		potions_small = maxi(potions_small, int(battle_snap["potions_small"]))
		herbs = maxi(herbs, int(battle_snap["herbs"]))
	var s: Dictionary = flags.get("map_in", {})
	if s.get("key", "") != key:
		return
	potions = maxi(potions, int(s["potions"]))
	herbs = maxi(herbs, int(s["herbs"]))
	coins = maxi(coins, int(s["coins"]))
	for id in s["goods"]:
		goods[id] = maxi(goods_count(id), int(s["goods"][id]))

func game_over(reason: String, pic := "") -> void:
	popup(reason + "\n\n다시 도전하시겠습니까?", "다시 하기", func():
		if retry_cb.is_valid():
			var cb := retry_cb
			retry_cb = Callable()
			if current and current != board:
				current.queue_free()
			current = null
			hp = max_hp
			if not battle_snap.is_empty():   # 이 싸움에서 쓴 약병은 되돌려 준다
				potions = int(battle_snap["potions"])
				potions_small = int(battle_snap["potions_small"])
				herbs = int(battle_snap["herbs"])
				flags["charm_rest"] = int(battle_snap.get("charm_rest", 0))
				if int(battle_snap.get("story_guard", 0)) > 0:   # 이야기에서 받은 막기도 다시 하면 되살린다
					next_guard = int(battle_snap["story_guard"]); flags["story_guard"] = next_guard
			stat_add("losses")
			cb.call()
			return
		# 만리길 여정 맵(작은 맵)에서 쓰러짐: 큰 판 처음이 아니라 그 작은 맵 처음부터
		if world_board and is_instance_valid(world_board) and not sub_stage.is_empty():
			_restore_map_items(charm_key())
			var sc: Dictionary = sub_stage
			var vd: Callable = voyage_done
			if current and current != board:
				current.queue_free()
			if board and is_instance_valid(board):
				board.queue_free()
			board = world_board
			world_board = null
			sub_stage = {}
			current = null
			hp = max_hp
			stat_add("losses")
			start_voyage(sc, vd)
			return
		if board and current != board:
			current.queue_free()
		if board:
			board.queue_free(); board = null
		current = null
		_restore_map_items(charm_key())
		stat_add("losses")
		start_board(), "", pic, "", true)

# ── 이름 ────────────────────────────────────────────────
var alias_name := ""

func alias() -> String:
	return alias_name if alias_name != "" else hero_name.left(1) + "돌이"

## 이름 뒤 조사: 받침이 있으면 앞엣것, 없으면 뒤엣것 (예: josa("군졸", "이", "가") → "군졸이")
func josa(word: String, with_b: String, without_b: String) -> String:
	return word + (with_b if _has_batchim(word) else without_b)

func _has_batchim(word: String) -> bool:
	word = compose_hangul(word.strip_edges())
	if word.is_empty():
		return false
	var c := word.unicode_at(word.length() - 1)
	if c >= 0x11A8 and c <= 0x11C2:   # 낱자로 남은 받침
		return true
	if c >= 0x3131 and c <= 0x314E:   # 자판에서 따로 찍힌 자음(ㄱ~ㅎ)
		return true
	return c >= 0xAC00 and c <= 0xD7A3 and (c - 0xAC00) % 28 != 0

## 폰 자판에 따라 '산'이 'ㅅ+ㅏ+ㄴ' 낱자로 들어오는 경우가 있어, 한 글자로 합친다
func compose_hangul(t: String) -> String:
	var out := ""
	var i := 0
	while i < t.length():
		var c := t.unicode_at(i)
		if c >= 0x1100 and c <= 0x1112 and i + 1 < t.length():
			var v := t.unicode_at(i + 1)
			if v >= 0x1161 and v <= 0x1175:
				var code := 0xAC00 + ((c - 0x1100) * 21 + (v - 0x1161)) * 28
				i += 2
				if i < t.length():
					var tt := t.unicode_at(i)
					if tt >= 0x11A8 and tt <= 0x11C2:
						code += tt - 0x11A7
						i += 1
				out += String.chr(code)
				continue
		out += String.chr(c)
		i += 1
	return out

## "{name}", "{alias}", "{name|은}" 처럼 조사까지 맞춰 바꿔 준다
func fmt(text: String) -> String:
	const PAIRS := {"은": ["은", "는"], "이": ["이", "가"], "을": ["을", "를"], "과": ["과", "와"], "아": ["아", "야"], "이다": ["이다", "다"], "예요": ["이에요", "예요"], "로": ["으로", "로"]}
	var re := RegEx.new()
	re.compile("\\{(name|alias)(?:\\|([^}]+))?\\}")
	var out := text
	for m in re.search_all(text):
		var word: String = hero_name if m.get_string(1) == "name" else alias()
		var josa := ""
		if m.get_string(2) != "" and PAIRS.has(m.get_string(2)):
			josa = PAIRS[m.get_string(2)][0 if _has_batchim(word) else 1]
			if m.get_string(2) == "로" and _has_batchim(word) and (word.unicode_at(word.length() - 1) - 0xAC00) % 28 == 8:
				josa = "로"   # ㄹ 받침 뒤엔 '로' (예: 하늘로)
		out = out.replace(m.get_string(0), word + josa)
	return out

func _name_edit(text: String, max_len: int) -> LineEdit:
	var edit := LineEdit.new()
	edit.text = text
	edit.max_length = max_len
	edit.alignment = HORIZONTAL_ALIGNMENT_CENTER
	edit.custom_minimum_size = Vector2(360, 92)
	edit.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	edit.add_theme_font_override("font", TITLE_FONT)
	edit.add_theme_font_size_override("font_size", 48)
	edit.add_theme_color_override("font_color", INK)
	edit.add_theme_color_override("caret_color", RED)
	var sb := tex_box("button", 34, 16)
	edit.add_theme_stylebox_override("normal", sb)
	edit.add_theme_stylebox_override("focus", sb)
	return edit

func ask_name(cb: Callable) -> void:
	var o := _overlay("이름 짓기")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	vb.add_child(_note("누명을 쓰고 쫓기게 될 소녀의 이름"))
	var edit := _name_edit(hero_name, 4)
	vb.add_child(edit)
	vb.add_child(_note("사내아이로 변장했을 때 쓸 이름"))
	var edit2 := _name_edit(alias(), 5)
	vb.add_child(edit2)
	var touched := {"v": alias_name != ""}
	edit.text_changed.connect(func(t: String):
		if not touched["v"]:
			var n := t.strip_edges()
			edit2.text = (n.left(1) if n != "" else "연") + "돌이")
	edit2.text_changed.connect(func(_t): touched["v"] = true)
	var ok := make_button("이 이름으로 시작", 32)
	ok.custom_minimum_size = Vector2(0, 100)
	vb.add_child(ok)
	ok.pressed.connect(func():
		# 폰 자판에서 마지막 글자가 아직 조합 중이어도 입력을 확정시킨 뒤 읽는다
		edit.release_focus(); edit2.release_focus()
		DisplayServer.virtual_keyboard_hide()
		var n := compose_hangul(edit.text.strip_edges())
		hero_name = n if n != "" else "연이"
		var a2 := compose_hangul(edit2.text.strip_edges())
		alias_name = a2 if a2 != "" and a2 != hero_name.left(1) + "돌이" else ""
		if a2 != "" and touched["v"]:
			alias_name = a2
		layer.queue_free()
		if cb.is_valid():
			cb.call())

const DISGUISED := [2, 3, 4, 7, 8]

## 지금 장에 맞는 주인공 전신 그림 (남장·의녀·어른·평상복)
## 지금 남장 중인가 (마지막 장도 화란에 있는 동안 — 마지막 왕진 길·떠나는 항구 — 은 아직 남장)
func disguised() -> bool:
	# 5장도 궁궐에 들어가기 전(한양으로 돌아가는 길·창덕궁 가는 길)까지는 남장
	return chapter in DISGUISED or (chapter == 9 and not grown()) or (chapter == 5 and stage_idx == 0)

func hero_pose() -> String:
	if disguised():
		return "hero_disguise"
	if grown():
		return "hero_adult"
	if chapter in DISGUISED:
		return "hero_disguise"
	var st: Array = ch_cfg().get("stages", [])
	if sub_stage.is_empty() and stage_idx < st.size() and str(st[stage_idx].get("hero_chibi", "")) == "hero":
		return "hero_girl"   # 맵에서 평상복으로 다니는 길이면 대화 그림도 평상복
	return "hero"   # 5장은 illust()가 의녀 옷 그림으로 바꿔 준다

## 한양 땅에 다시 발을 디딘 뒤(마지막 장 도착 장면부터) 어른 모습
func grown() -> bool:
	return chapter >= 10 or (chapter == 9 and (stage_idx >= 5 or flags.has("grown")))   # 9장: 약초 들판·왕진·튤립 밭·항구·만리길 뒤

func token_name() -> String:
	return "token_disguise" if disguised() else "token_hero"

func face_name() -> String:
	if disguised():
		return "face_dutch" if dutch_dress() else "face_token"   # 화란 옷으로 갈아입은 뒤엔 화란 남장 얼굴
	return "face_adult" if grown() else "face_hero"   # 한양에 돌아온 뒤에는 어른 얼굴

func is_placeholder(pic: String) -> bool:
	return pic in StoryData.PLACEHOLDERS

## "(준비중)" 표시 붙이기
func tag_placeholder(parent: Control, pic: String) -> void:
	if not is_placeholder(pic):
		return
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", plaque_style())
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.top_level = false
	p.set_anchors_preset(Control.PRESET_CENTER_TOP)
	p.offset_left = -90; p.offset_right = 90; p.offset_top = 8; p.offset_bottom = 68
	var l := make_label("(준비중)", 26, GOLD, true)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.add_child(l)
	p.name = "PlaceholderTag"
	p.z_index = 5
	parent.add_child(p)

## 이야기 줄에 붙은 보상·효과 적용
func apply_line_effects(line: Dictionary) -> void:
	if line.has("coin"): coins += int(line["coin"])
	if line.has("potion"): potions += int(line["potion"])
	if line.has("herb"): herbs = mini(HERB_MAX, herbs + int(line["herb"]))
	if line.has("guard"):
		next_guard += int(line["guard"])
		flags["story_guard"] = int(flags.get("story_guard", 0)) + int(line["guard"])
	if line.has("maxhp"): max_hp += int(line["maxhp"])
	if line.has("heal"): hp = min(max_hp, hp + int(line["heal"]))
	if line.has("good"): goods[line["good"]] = goods_count(line["good"]) + int(line.get("n_good", 1))
	if line.has("flag"):
		flags[line["flag"]] = true
		if line["flag"] == "pin" and board != null and is_instance_valid(board) and "token_pic" in board and board.token_pic != null and grown():   # 맵에서 걷던 주인공도 바로 뒤꽂이를 꽂는다
			board.token_pic.texture = chibi_only("hero_adult")
	if line.has("good") or line.has("coin") or line.has("potion") or line.has("herb") or line.has("maxhp"):
		sfx("good")

## 맵 대화칸: 이야기 대화창(이름 바로 아래 4줄, 화면 눌러 넘김) + 받은 것은 따로 한 줄
func talk_chain(talk: Dictionary, cb: Callable) -> void:
	var lines := [{"who": talk["who"], "pic": talk.get("pic", ""), "text": talk["text"]}]
	lines.append_array(talk.get("more", []))   # 왕진처럼 몇 마디 주고받는 대화
	var got := []
	if talk.has("coin"): got.append("엽전 +%d푼" % talk["coin"])
	if talk.has("potion"): got.append("약병 +%d" % talk["potion"])
	if talk.has("herb"): got.append("약초 +%d" % talk["herb"])
	if talk.has("heal"): got.append("체력 +%d" % talk["heal"])
	if talk.has("good"):   # 보따리 물건 (짚신·삿갓 등)
		for g in SHOP_GOODS:
			if g["id"] == talk["good"]: got.append("%s 1개\n%s" % [g["name"], str(g["desc"]).replace("\n", " ")])
	if not got.is_empty():
		var r := {"who": "", "text": "(" + ((str(talk["gift"]) + ": ") if talk.has("gift") else "") + " · ".join(got) + ")"}
		for k in ["coin", "potion", "herb", "heal", "good"]:
			if talk.has(k): r[k] = talk[k]
		lines.append(r)
	dialog_chain(lines, cb)

## 팝업으로 이어지는 짧은 이야기. line: {who, pic, text, bg, choices:[{text,set}], if, ifnot}
## 장면 배경음: 검은 사내·삿갓 백운이 나오면 무서운 곡, "music" 줄은 그 곡으로
const SCENE_MUSIC := {"shadow": "dread_shadow", "baegun_boss": "dread_sakgat"}
var chain_music := ""
func line_music(line: Dictionary) -> void:
	if line.has("music"):
		bgm(line["music"]); return
	var p: String = line.get("pic", line.get("pose", ""))
	if SCENE_MUSIC.has(p):
		bgm(SCENE_MUSIC[p])

func dialog_chain(lines: Array, cb: Callable, i := 0, bg := "") -> void:
	if i == 0 and audio and audio.current_bgm in ["battle", "boss_battle"] and board and is_instance_valid(board) and board.has_method("_map_music") \
			and not (lines.size() > 0 and lines[0].has("music")):   # 싸움이 끝난 뒤 대화: 전투 음악 대신 맵 음악으로
		bgm(board._map_music())
	if i == 0:
		raining = stage_rain
	while i < lines.size():
		var ln: Dictionary = lines[i]
		if ln.has("if") and not flags.has(ln["if"]):
			i += 1; continue
		if ln.has("ifnot") and flags.has(ln["ifnot"]):
			i += 1; continue
		break
	if i >= lines.size():
		if chain_music != "" and audio and audio.current_bgm != chain_music and audio.current_bgm in SCENE_MUSIC.values() + ["sad_farewell", "heart_flutter", "lonely_night", "yakbang_day", "darae_cheer", "tension", "night"]:
			bgm(chain_music)   # 대화가 끝나면 원래 배경음으로
		chain_music = ""
		raining = stage_rain
		if cb.is_valid():
			cb.call()
		return
	var line: Dictionary = lines[i]
	if not line.has("choices") and not line.get("_paged", false) and not line["text"].begins_with("【목표】"):
		var pages: Array = paginate(fmt(line["text"]), 30, 520.0, 4)
		if pages.size() > 1:
			lines = lines.duplicate()
			lines.remove_at(i)
			var parts: Array = split_line(line, pages)
			for k in parts.size():
				lines.insert(i + k, parts[k])
			line = lines[i]
	var nbg: String = line.get("bg", bg)
	if line.has("rain"):
		raining = bool(line["rain"])
	note_fx(line, i == 0)
	if line.has("bg"):
		last_dialog_bg = line["bg"]   # 싸우기 직전 대화 장소 = 전투 배경
	apply_line_effects(line)
	if i == 0:
		chain_music = audio.current_bgm if audio else ""
	line_music(line)
	var next := func(): dialog_chain(lines, cb, i + 1, nbg)
	if line.has("choices"):
		popup_choices(line["text"], line["choices"], func(k: int):
			var st: String = line["choices"][k].get("set", "")
			if st != "":
				flags[st] = true
			next.call(), fmt(line.get("who", "")), line.get("pic", line.get("pose", "")), nbg)
	else:
		if line["text"].begins_with("【목표】"):
			last_goal = line["text"].trim_prefix("【목표】").strip_edges()
		popup(line["text"], "다음", next, fmt(line.get("who", "")), line.get("pic", line.get("pose", "")), nbg,
			line["text"].begins_with("【목표】"))

## 선택 단추 글이 길면 두 줄로 나눠, 창이 화면 밖으로 밀려 나가지 않게 한다
const CHOICE_W := 470.0
func fit_choice(t: String) -> String:
	var f: Font = make_label("", 28, INK).get_theme_font("font")
	if t.contains("\n") or f.get_string_size(t, HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x <= CHOICE_W:
		return t
	var cut := t.rfind(" (")   # 괄호 설명이 있으면 그 앞에서
	if cut < 0 or f.get_string_size(t.substr(0, cut), HORIZONTAL_ALIGNMENT_LEFT, -1, 28).x > CHOICE_W:
		cut = -1
		for i in t.length():   # 가운데에 가장 가까운 띄어쓰기에서
			if t[i] == " " and (cut < 0 or abs(i - t.length() / 2) < abs(cut - t.length() / 2)):
				cut = i
	return t if cut < 0 else t.substr(0, cut) + "\n" + t.substr(cut + 1)

## 약병을 쓰는 선택(potion_cost): 모자라면 단추에 알려 주고 못 고르게 한다
func choice_label(c: Dictionary) -> String:
	var cost := int(c.get("potion_cost", 0))
	var t: String = fmt(c["text"])
	if cost > potions:
		t = t.replace("(약병 -%d)" % cost, "(약병 없음)")
	var hc := int(c.get("herb_cost", 0))   # 약초는 모자라면 있는 만큼만 (둘 다 못 골라 막히지 않게)
	if hc > herbs:
		t = t.replace(" (약초 -%d)" % hc, " (약초 -%d)" % herbs if herbs > 0 else "")
	return t

func pay_choice(c: Dictionary) -> void:
	potions -= int(c.get("potion_cost", 0))
	herbs -= mini(herbs, int(c.get("herb_cost", 0)))

func popup_choices(text: String, choices: Array, cb: Callable, title := "", pic := "", bg := "") -> void:
	var o := _overlay(title, bg, pic, true)
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var l := make_label(smart_breaks(fmt(text), 30, 520.0), 30, GOAL_BROWN if text.begins_with("【목표】") else INK)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size = Vector2(540, 0)
	l.add_theme_constant_override("line_spacing", 8)
	if pic != "":   # 고정 크기 창: 남는 칸은 글이 채우고 글은 세로 가운데
		l.size_flags_vertical = Control.SIZE_EXPAND_FILL
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	vb.add_child(l)
	for k in choices.size():
		var cost := int(choices[k].get("potion_cost", 0))
		var b := make_button(fit_choice(choice_label(choices[k])), 28)
		b.disabled = cost > potions
		b.custom_minimum_size = Vector2(0, 92)
		vb.add_child(b)
		var idx := k
		b.pressed.connect(func():
			layer.queue_free()
			pay_choice(choices[idx])
			cb.call(idx))

# ── 그림 불러오기 ───────────────────────────────────────
func ui(name: String) -> Texture2D:
	return load("res://assets/ui/%s.png" % name)

func icon(name: String) -> Texture2D:
	return load("res://assets/ui/icons/%s.png" % name)

## 맵 위에 서는 데포르메(SD) 그림. 없으면 null
const CHIBI_OF := {"jigekkun_worried": "jigekkun", "jigekkun_concern": "jigekkun", "yakjae_concern": "yakjae", "jumo_worried": "jumo", "yeotjangsu_worried": "yeotjangsu", "hero_dutch_sad": "hero_dutch", "hero_dutch_surprised": "hero_dutch", "hero_dutch_angry": "hero_dutch", "hero_dutch_hair": "hero_dutch", "hero_dutch_hair_surprised": "hero_dutch", "hero_adult": "hero_adult", "hero_adult_sad": "hero_adult", "hero_adult_surprised": "hero_adult", "hero_angry": "hero", "hero_sad": "hero", "hero_surprised": "hero", "hero_disguise_angry": "hero_disguise", "hero_disguise_sad": "hero_disguise", "hero_disguise_surprised": "hero_disguise",
	"seohwi": "seohwi_calm", "seohwi_battle": "seohwi", "seohwi_dutch": "seohwi_dutch", "seohwi_sad": "seohwi_calm", "seohwi_dutch_sad": "seohwi_dutch", "seohwi_return_sad": "seohwi_return", "jongsagwan": "dogyeol", "jongsagwan_battle": "dogyeol", "jongsagwan_blush": "dogyeol",
	"heo": "heo", "heo_ill": "heo", "pojol_battle": "pojol", "friend_worried": "friend", "darae_court": "friend", "baegun_boss": "baegun_boss", "addict": "addict", "bamtol_happy": "bamtol", "bamtol_scared": "bamtol", "shadow": "shadow", "jumo": "jumo", "yakjae": "yakjae"}

## 진짜 데포르메 그림만 (없으면 null)
## 마지막 장: 한양으로 돌아온 서휘는 새 차림으로
## 화란에서 갈아입은 화란 사내아이 옷 (8장 서휘가 옷을 내준 뒤 ~ 9장 한양 산자락 장터에서 치마저고리를 사기 전까지)
func dutch_dress() -> bool:
	return (chapter == 8 and (flags.has("dutch") or stage_idx >= 2)) or (chapter == 9 and not grown())   # 8장 역병 마을 맵 첫머리에서 갈아입음

const DUTCH_OF := {"hero_disguise": "hero_dutch", "hero_disguise_sad": "hero_dutch_sad", "hero_disguise_surprised": "hero_dutch_surprised",
	"hero_disguise_angry": "hero_dutch_angry", "hero_disguise_hair": "hero_dutch_hair", "hero_disguise_hair_surprised": "hero_dutch_hair_surprised"}

func _ret(name: String) -> String:
	name = _ret0(name)
	if dutch_dress() and DUTCH_OF.has(name):
		var dn: String = DUTCH_OF[name]
		# 화란에서 두 해가 지난 9장부터는 어른 얼굴 (모자 쓴 화란 옷)
		if chapter == 9 and not dn.begins_with("hero_dutch_hair") and ResourceLoader.exists("res://assets/chars/%s.png" % dn.replace("hero_dutch", "hero_dutch_adult")):
			return dn.replace("hero_dutch", "hero_dutch_adult")
		if ResourceLoader.exists("res://assets/chars/%s.png" % dn):   # 그림이 아직 없으면 조선 남장 그대로
			return dn
	return name

func _ret0(name: String) -> String:
	if chapter == 8 and name in ["seohwi", "seohwi_battle"]:
		return "seohwi_dutch"   # 화란의 서휘는 화란 옷차림
	if chapter == 8 and name == "seohwi_sad":
		return "seohwi_dutch_sad"
	if chapter >= 9 and name == "seohwi_sad":
		return "seohwi_return_sad"
	if chapter >= 9 and name in ["seohwi", "seohwi_battle"]:
		return "seohwi_return"
	if chapter >= 9 and name == "friend":
		return "darae_adult"   # 돌아온 뒤의 다래는 어른 모습
	if grown() and name == "hero":
		return "hero_adult"
	if grown() and name == "hero_sad":
		return "hero_adult_sad"
	if grown() and name == "hero_surprised":
		return "hero_adult_surprised"   # 돌아온 뒤의 주인공은 어른 모습 (길막 대사 등에서 어린 그림이 섞이지 않게)
	if grown() and name == "hero_angry":
		return "hero_adult_tense"
	if chapter >= 9 and not grown() and name.begins_with("hero_adult"):   # 돌아오는 뱃길까지는 패랭이 벗은 남장 옷 그대로
		return "hero_disguise_hair_surprised" if name in ["hero_adult_tense", "hero_adult_surprised"] else "hero_disguise_hair"
	return name

func chibi_only(name: String) -> Texture2D:
	name = _ret(name)
	if wears_pin() and CHIBI_OF.get(name, name) == "hero_adult":
		name = "hero_adult_pin"
	var p := "res://assets/chibi/%s.png" % CHIBI_OF.get(name, name)
	if not ResourceLoader.exists(p) and name.begins_with("hero_dutch"):
		p = "res://assets/chibi/hero_dutch.png" if ResourceLoader.exists("res://assets/chibi/hero_dutch.png") else "res://assets/chibi/hero_disguise.png"
	return load(p) if ResourceLoader.exists(p) else null

func chibi(name: String) -> Texture2D:
	name = _ret(name)
	if wears_pin() and CHIBI_OF.get(name, name) == "hero_adult":
		name = "hero_adult_pin"
	var p := "res://assets/chibi/%s.png" % CHIBI_OF.get(name, name)
	if ResourceLoader.exists(p):
		return load(p)
	# 데포르메가 없으면 여백을 잘라 낸 전신 그림 (키를 맞추기 위해)
	var q := "res://assets/mapfig/%s.png" % name
	if not ResourceLoader.exists(q) and name.begins_with("hero_dutch"):
		q = "res://assets/chibi/hero_dutch.png" if ResourceLoader.exists("res://assets/chibi/hero_dutch.png") else "res://assets/chibi/hero_disguise.png"
	return load(q) if ResourceLoader.exists(q) else null

## 대화창: 문장이 끝나면(마침표·물음표·느낌표) 다음 문장은 새 줄에서
func sentence_breaks(t: String) -> String:
	var re := RegEx.new()
	re.compile("([.?!。]+[\"'」)]?) +(?=\\S)")
	return re.sub(t, "$1\n", true)

## 창 폭을 넘는 줄은 띄어쓰기 자리에서 넘긴다 (한 낱말이 두 줄로 쪼개지지 않게)
## 줄 수는 가장 적게, 그 안에서 줄 길이가 고르고 문장이 끝나는 자리에서 넘어가게 고른다
func space_wrap(t: String, fsize: int, width: float) -> String:
	var font: Font = ThemeDB.fallback_font
	var out: Array = []
	for para in t.split("\n"):
		if font.get_string_size(para, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize).x <= width:
			out.append(para)
			continue
		var words: PackedStringArray = para.split(" ", false)
		var n := words.size()
		var best: Array = []
		best.resize(n + 1); best.fill(INF)
		var prev: Array = []
		prev.resize(n + 1); prev.fill(-1)
		best[0] = 0.0
		var line_pen := width * width * 4.0
		for j in range(1, n + 1):
			for i in range(j - 1, -1, -1):
				var seg := " ".join(words.slice(i, j))
				var w: float = font.get_string_size(seg, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize).x
				if w > width:
					break
				var slack := width - w
				var c: float = line_pen + (slack * slack if j < n else slack * slack * 0.5)
				if j < n:
					var last: String = words[j - 1]
					if last.ends_with(".") or last.ends_with("?") or last.ends_with("!") or last.ends_with(".)") or last.ends_with("…"):
						c -= width * width * 0.12   # 문장이 끝나는 자리에서 넘기면 좋다
				if best[i] + c < best[j]:
					best[j] = best[i] + c
					prev[j] = i
		if prev[n] == -1:   # 한 낱말이 창보다 긴 경우: 그대로 둔다
			out.append(para)
			continue
		var cuts: Array = []
		var k := n
		while k > 0:
			cuts.push_front(" ".join(words.slice(prev[k], k)))
			k = prev[k]
		out.append_array(cuts)
	return "\n".join(out)

## 문장 끝 줄바꿈을 넣되, 그러면 너무 길어질 때(max_lines 초과)는 넣지 않는다
func smart_breaks(t: String, fsize: int, width: float, max_lines := 4) -> String:
	return space_wrap(t, fsize, width)   # 문장마다 줄을 끊지 않는다: 써 둔 줄바꿈만 지키고, 창 폭만큼 채운 뒤 띄어쓰기에서 넘긴다
	var broken := sentence_breaks(t)
	if broken == t:
		return t
	var font: Font = ThemeDB.fallback_font   # 설정에서 고른 글꼴
	var lines := 0
	for para in broken.split("\n"):
		var w: float = font.get_string_size(para, HORIZONTAL_ALIGNMENT_LEFT, -1, fsize).x
		lines += max(1, int(ceil(w / max(1.0, width))))
	return broken if lines <= max_lines else t

const FIG_SIZE := {
	"mapo_thug": 0.8, "merchant_gang": 0.88, "sanjeok": 0.9, "heukdu": 0.95, "pirate_captain": 0.92, "baetsaram": 0.88,
	"seohwi_dutch": 0.94, "seohwi_dutch_sad": 0.94, "seohwi_dutch_sick": 0.94,
	"redhair_sailor": 0.93, "redhair_sailor_sad": 0.9,
	"bamtol": 0.92, "bamtol_happy": 0.92, "bamtol_scared": 0.92,
	"jigekkun": 0.9, "jigekkun_concern": 0.9, "jigekkun_worried": 0.85,
	"yakjae": 0.92, "yakjae_concern": 0.92, "yeotjangsu": 0.88, "yeotjangsu_worried": 0.88,
	"muljangsu": 0.9, "anak": 0.88, "village_man": 0.85}

## 대화 그림 키 비율: 남자 어른 1.0 기준, 주인공·여자는 조금 작게, 아이는 더 작게
func fig_scale(name: String) -> float:
	# 따로 안 적으면 1.0(제일 크게)이 되므로, 새 인물 그림을 넣으면 꼭 여기에 적는다 (tools/lineup.py 로 모두 세워 놓고 비교)
	# 기준: 갓 쓴 윤도결 1.0, 맨머리 어른 남자 키 950~975, 얼굴 크기가 서로 비슷하게
	if FIG_SIZE.has(name):
		return FIG_SIZE[name]
	if name == "dutch_child_sick":
		return 0.38   # 주저앉은 아이 (아래 아이 크기보다 먼저 봐야 함)
	if name.begins_with("maknae"):
		return 0.72   # 도토리: 남장 주인공 턱쯤 오는 키
	if name.begins_with("dutch_child") or name.begins_with("island_child") or name == "children" or name.begins_with("suni"):
		return 0.66
	if name.begins_with("hero_adult"):
		return 0.86   # 어른 주인공: 서휘·윤도결 어깨 위쯤 오는 키
	if name == "hero_dutch_hair_blush":
		return 0.92
	if (name.begins_with("hero_disguise") and not name.begins_with("hero_disguise_hair")) or (name.begins_with("hero_dutch") and not name.begins_with("hero_dutch_hair")):
		return 0.88   # 남장 주인공 (패랭이 포함 원래 크기)
	if name.begins_with("hero_court"):
		return 0.82   # 의녀 옷 주인공은 평상복 주인공과 같은 크기
	if name.begins_with("hero"):
		return 0.82   # 여자 옷·머리 푼 모습은 패랭이가 없으니 남장 주인공 몸 크기에 맞춤
	if name == "darae_prison":
		return 0.56   # 무릎 꿇은 모습
	if name == "daebi_ill":
		return 0.6    # 보료에 기대 앉은 모습
	if name == "daebi_smile":
		return 0.72
	# 어른 다래: 그림마다 얼굴 크기가 달라서, 서서 우는 모습 얼굴 크기에 맞춤
	if name == "darae_adult_cry": return 0.85
	if name == "darae_adult_court_cry": return 0.85
	if name == "darae_adult": return 0.85
	if name == "darae_casual": return 0.85
	if name == "darae_casual_pout": return 0.82   # 뾰로통한 다래: 머리가 조금 커서 얼굴 크기에 맞춤
	if name == "darae_court": return 0.82   # 주인공(0.82)과 같은 키
	if name == "gyosu_uigwan": return 0.93   # 교수 의관: 얼굴이 커서 정 의관·허 의원 얼굴 크기에 맞춤
	if name == "gungnyeo": return 0.82   # 궁녀: 다래·주인공 키에 맞춤
	if name == "naegwan": return 0.87   # 내관: 교수 의관과 같은 어른 키
	if name == "jangteo_girls": return 0.72   # 장터 처녀 둘 (나란히 선 한 장)
	if name == "friend_sad": return 0.75   # 우는 얼굴: 고개를 숙여 얼굴이 커 보여 조금 줄임
	if name.begins_with("friend"): return 0.8   # 어린 다래 (모든 표정): 머리가 커 보여 조금 줄임 — 표정마다 얼굴 크기를 같게
	if name.begins_with("friend") or name.begins_with("darae") or name.begins_with("jumo"):   # 주모는 웃는 얼굴·걱정하는 얼굴 같은 키로
		return 0.86
	if name.begins_with("dutch_baker"): return 0.84
	if name.begins_with("dutch_miller"): return 0.8
	if name == "cheong_merchant": return 0.9   # 가짜 인삼 장수: 팔을 벌린 넓은 자세라 줄임
	if name == "village_halmeoni": return 0.66   # 약초 캐는·정려 마을 할머니: 머리가 큰 그림이라 다른 인물 얼굴 크기에 맞춰 줄임
	if name.begins_with("maria_healer"): return 0.8   # 카나리아 마리아 할머니: 등이 굽은 작은 할머니
	if name == "yanjing_elder": return 0.82   # 연경 노인: 등이 굽은 할아버지
	if name == "masked_henchman": return 0.78   # 복면 하수인: 넓게 선 자세라 줄임
	if name == "pojol_battle": return 0.76   # 창 들이미는 포졸: 낮게 웅크린 자세라 줄임
	if name == "pojol": return 1.0
	if name == "dutch_fisherman": return 0.84
	if name == "dutch_woman": return 0.8
	if name == "dutch_sick_man":
		return 0.84   # 화란 사람들: 주인공과 어울리는 크기로
	if name == "dutch_sick_woman":
		return 0.8
	if name == "dutch_child_sick":
		return 0.5    # 주저앉은 아이
	if name == "rat":
		return 0.5
	if name == "addict" or name == "addict_well":
		return 0.85   # 중독된 사내: 꾸부정하게 서 있어 반듯한 어른보다 작게
	if name == "gatekeeper":
		return 0.95   # 성 문지기(흑룡파 왈패): 덩치 큰 사내
	if name == "haejeok_young":
		return 0.78   # 해적 졸개: 전투 화면과 비슷한 크기로
	if name == "baegun_exile_cry":
		return 0.8    # 허리 숙여 책 내미는 모습: 얼굴을 바구니 든 모습과 맞춤
	if name.begins_with("baegun_exile"):
		return 0.95
	if name in ["seohwi", "seohwi_battle", "seohwi_return", "seohwi_sad", "seohwi_return_sad"]:
		return 0.94   # 모자 없는 서휘: 윤도결(갓 포함)보다 조금 작게
	if name == "walpae":
		return 0.92
	if name == "baegun":
		return 0.96   # 상냥한 백운: 지팡이 짚고 꼿꼿이 선 모습 (상투 포함)
	return 1.0

## 궁에 있는 동안(제5장)은 주인공이 궁 옷차림 그림으로 (그림이 있을 때만)
const COURT_CHAPTERS := [5]

## 의녀 옷은 임금께 의녀로 삼겠다는 명을 받은 뒤부터 (5장 처음 한양 가는 길·궁 가는 길은 평소 옷)
func in_court() -> bool:
	return chapter in COURT_CHAPTERS and (flags.has("court") or stage_idx >= 3)   # 5장: 의녀 시험(2번 맵)에 붙은 뒤부터

## 윤도결이 사 준 매화 뒤꽂이를 꽂고 다니는가 (서휘와 혼인을 약속한 뒤로는 뺀다)
func wears_pin() -> bool:
	return flags.has("pin") and not flags.has("wed_seohwi")

func illust(name: String) -> Texture2D:
	name = _ret(name)
	if name.begins_with("hero_girl"):   # 5장이라도 의녀복 대신 소녀 평상복 그림 그대로 (예: 허 의원 임종·빈소)
		name = "hero" + name.substr(9)
	elif in_court() and (name == "hero" or name.begins_with("hero_")) and not name.begins_with("hero_disguise") and not name.begins_with("hero_adult"):
		var cn := "hero_court" + name.substr(4)
		if ResourceLoader.exists("res://assets/chars/%s.png" % cn):
			name = cn
		elif ResourceLoader.exists("res://assets/chars/hero_court.png"):
			name = "hero_court"
	# 마포 장터에서 윤도결에게 매화 뒤꽂이를 받은 뒤로는 뒤꽂이를 꽂은 그림
	if wears_pin() and name.begins_with("hero_adult") and not name.ends_with("_pin") and ResourceLoader.exists("res://assets/chars/%s_pin.png" % name):
		name += "_pin"
	var p := "res://assets/chars/%s.png" % name
	if not ResourceLoader.exists(p) and CHAR_FALLBACK.has(name):
		p = "res://assets/chars/%s.png" % CHAR_FALLBACK[name]
	return load(p) if ResourceLoader.exists(p) else null

## 아직 그림이 없을 때 임시로 쓰는 그림
const CHAR_FALLBACK := {"hero_disguise_hair": "hero_disguise_sad", "hero_adult_tense": "hero_adult", "jumo_worried": "jumo", "yeotjangsu_worried": "yeotjangsu"}

## 인물이 화면 가득 차서 잘리는 그림: 한 겹 작게 줄여 가운데에 얹고, 뒤는 같은 그림을 흐리게 깐다
## 화면이 그림보다 길쭉해 양옆이 잘릴 때 어느 쪽을 보여 줄지 (0 = 왼쪽 끝, 0.5 = 가운데)
const BG_ALIGN := {}

func align_cover(name: String, under: TextureRect) -> void:
	if not BG_ALIGN.has(name) or under.texture == null:
		return
	under.stretch_mode = TextureRect.STRETCH_SCALE
	var fit := func():
		var W: float = under.get_parent().size.x
		var H: float = under.get_parent().size.y
		var tw: float = under.texture.get_width()
		var th: float = under.texture.get_height()
		var k: float = max(W / tw, H / th)
		under.set_anchors_preset(Control.PRESET_TOP_LEFT)
		under.size = Vector2(tw * k, th * k)
		under.position = Vector2((W - tw * k) * float(BG_ALIGN[name]), (H - th * k) * 0.5)
	fit.call_deferred()

const BG_SHRINK := {}

## 인물이 디딜 땅이 시작되는 높이 (그림 위 0 ~ 아래 1). 여기 적힌 배경은 두 발이 모두 땅 위에 오도록 배경을 위로 올린다
const GROUND_TOP := {"castle": 0.772, "holland": 0.745, "holland_autumn": 0.745, "holland_first_snow": 0.745, "holland_night": 0.745,
	"jangteo": 0.725, "jangteo_autumn": 0.725, "mapo_warehouse": 0.86, "vault": 0.775, "den": 0.80, "den2": 0.80, "den2_night": 0.80,
	"dogyeol_valley": 0.73, "canary_island": 0.73, "stream": 0.715, "stream_clear": 0.715, "stream_flood": 0.745, "stream_day": 0.725, "holland_tulip_town": 0.76}
const FOOT_ROOM := 115.0   # 앞발 끝에서 이만큼 위부터 땅이어야 뒤쪽 발도 땅을 딛는다
## feet_y에 발끝이 오는 인물을 위해 배경을 얼마나 올릴지
func ground_lift(name: String, feet_y: float) -> float:
	var t: Texture2D = backdrop(name) if GROUND_TOP.has(name) else null
	if t == null:
		return 0.0
	var v: Vector2 = get_viewport().get_visible_rect().size
	var sc: float = maxf(v.x / t.get_width(), v.y / t.get_height())
	var y: float = v.y / 2.0 + (float(GROUND_TOP[name]) - 0.5) * t.get_height() * sc
	return clampf(y - (feet_y - FOOT_ROOM), 0.0, 340.0)
func set_lift(up: float, b: TextureRect) -> void:
	# 왼쪽 앞에 좌판이 있는 장터: 화면 밖으로 잘려 있던 오른쪽만큼 옆으로 비켜, 좌판을 밟지 않게 한다
	var dx := 0.0
	if up > 0.0 and b.texture and b.texture.resource_path.get_file().begins_with("jangteo"):
		var v: Vector2 = get_viewport().get_visible_rect().size
		dx = maxf(0.0, (v.y * b.texture.get_width() / b.texture.get_height() - v.x) / 2.0)
	# 이때 칸 너비가 그림 비율과 똑같아져, 늘어나지 않는다
	b.stretch_mode = TextureRect.STRETCH_SCALE if dx > 0.0 else TextureRect.STRETCH_KEEP_ASPECT_COVERED
	var go: float = clampf(up / 80.0, 0.0, 1.0)   # 올라가는 만큼 함께 옆으로
	b.offset_left = -dx * (1.0 + go); b.offset_right = dx * (1.0 - go)
	b.offset_top = -up; b.offset_bottom = -up
	# 올린 만큼 비는 맨 아래(대화창 뒤)는 같은 땅을 뒤집어 이어 붙인다
	var tail: TextureRect = b.get_node_or_null("GroundTail")
	if tail == null and up > 0.0:
		tail = TextureRect.new()
		tail.name = "GroundTail"
		tail.expand_mode = TextureRect.EXPAND_IGNORE_SIZE; tail.stretch_mode = b.stretch_mode
		tail.flip_v = true
		tail.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tail.anchor_right = 1.0; tail.anchor_top = 1.0; tail.anchor_bottom = 2.0
		b.add_child(tail)
	if tail:
		tail.stretch_mode = b.stretch_mode
		tail.visible = up > 0.0
		tail.texture = b.texture

func shrink_overlay(parent: Control, name: String, under: TextureRect) -> void:
	var old := parent.get_node_or_null("ShrinkPic")
	if old:
		old.queue_free()
	under.self_modulate = Color.WHITE
	if not BG_SHRINK.has(name) or under.texture == null:
		return
	var k: float = BG_SHRINK[name]
	under.self_modulate = Color(0.45, 0.4, 0.38)
	var t := TextureRect.new()
	t.name = "ShrinkPic"
	t.texture = under.texture
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	t.anchor_left = (1.0 - k) / 2.0; t.anchor_right = 1.0 - (1.0 - k) / 2.0
	t.anchor_top = 1.0 - k - 0.03; t.anchor_bottom = 1.0 - 0.03   # 아래로 붙여 제목 글씨와 얼굴이 안 겹치게
	t.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(t)
	parent.move_child(t, under.get_index() + 1)

const BG_FALLBACK := {"palace_yard": "gangnyeong", "donhwamun": "palace_yard", "new_home": "mountain", "dutch_classroom": "dutch_child_room", "stream_day": "jangteo", "grave_path": "grave", "yakbang_calm": "yakbang", "palace_night": "palace", "naeuiwon": "yakbang", "mapo_warehouse": "den",
	"flash_plague": "village_outside", "flash_carried": "mountain", "flash_seohwi_parents": "island", "flash_dogyeol": "alley"}

func backdrop(name: String) -> Texture2D:
	var p := "res://assets/bg/%s.jpg" % name
	if not ResourceLoader.exists(p) and BG_FALLBACK.has(name):
		p = "res://assets/bg/%s.jpg" % BG_FALLBACK[name]
	return load(p) if ResourceLoader.exists(p) else null

func tex_rect(t: Texture2D, sz: Vector2) -> TextureRect:
	var r := TextureRect.new()
	r.texture = t
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	r.custom_minimum_size = sz
	r.size = sz
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return r

# ── 스타일 ──────────────────────────────────────────────
func tex_box(name: String, margin: int, content: int, mod := Color.WHITE) -> StyleBoxTexture:
	var sb := StyleBoxTexture.new()
	sb.texture = ui(name)
	sb.set_texture_margin_all(margin)
	sb.set_content_margin_all(content)
	sb.modulate_color = mod
	return sb

func panel_style() -> StyleBoxTexture:
	var sb := tex_box("panel", 74, 64)
	sb.content_margin_top = 58; sb.content_margin_bottom = 58
	return sb

func bar_style() -> StyleBoxTexture:
	return tex_box("bar", 46, 30)

func plaque_style() -> StyleBoxTexture:
	var sb := tex_box("plaque", 22, 14)
	sb.content_margin_left = 30; sb.content_margin_right = 30
	return sb

func make_label(text: String, size := 28, color := INK, title := false) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)
	if title:
		l.add_theme_font_override("font", TITLE_FONT)
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return l

func make_button(text: String, size := 30) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_override("font", TITLE_FONT)
	b.add_theme_font_size_override("font_size", size)
	for c in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
		b.add_theme_color_override(c, INK)
	b.add_theme_color_override("font_disabled_color", Color(INK, 0.45))
	b.add_theme_stylebox_override("normal", tex_box("button", 34, 22))
	b.add_theme_stylebox_override("hover", tex_box("button", 34, 22))
	b.add_theme_stylebox_override("focus", tex_box("button", 34, 22))
	b.add_theme_stylebox_override("pressed", tex_box("button_pressed", 34, 22))
	b.add_theme_stylebox_override("disabled", tex_box("button", 34, 22, Color(1, 1, 1, 0.55)))
	b.focus_mode = Control.FOCUS_NONE
	b.pressed.connect(func(): sfx("click", -8.0))
	return b

func sfx(name: String, vol_db := 0.0) -> void:
	if audio:
		audio.sfx(name, vol_db)

func bgm(name: String) -> void:
	if audio:
		audio.bgm(name)

func ink_text(l: Label, outline := 10) -> Label:
	l.add_theme_color_override("font_outline_color", INK)
	l.add_theme_constant_override("outline_size", outline)
	return l

# ── 상소문 카드 ─────────────────────────────────────────
func _sangso_button(paper: String, w: int, h: int) -> Button:
	var b := Button.new()
	b.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS  # 손가락을 대는 순간 눌림
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(w, h)
	for st in ["normal", "hover", "focus"]:
		b.add_theme_stylebox_override(st, tex_box(paper, 0, 0))
	b.add_theme_stylebox_override("pressed", tex_box(paper, 0, 0, Color(0.85, 0.8, 0.72)))
	b.add_theme_stylebox_override("disabled", tex_box(paper, 0, 0, Color(0.62, 0.58, 0.55)))
	return b

func _card_box(b: Button) -> VBoxContainer:
	var vb := VBoxContainer.new()
	vb.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	vb.offset_top = 10; vb.offset_bottom = -12; vb.offset_left = 8; vb.offset_right = -8
	vb.alignment = BoxContainer.ALIGNMENT_CENTER
	vb.add_theme_constant_override("separation", 2)
	vb.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(vb)
	return vb

func _center(c: Control) -> CenterContainer:
	var cc := CenterContainer.new()
	cc.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cc.add_child(c)
	return cc

func card_button(entry: Dictionary, w := 162, h := 270) -> Button:
	var c: Dictionary = GameData.stats(entry["id"], entry["lv"])
	# 단계가 오를수록 종이가 연한 미색에서 짙은 황토색으로 (1~5단계)
	var paper: String = ["sangso", "sangso_gold", "sangso_red", "sangso_sky", "sangso_5"][clampi(int(entry["lv"]), 1, 5) - 1]
	var b := _sangso_button(paper, w, h)
	b.action_mode = BaseButton.ACTION_MODE_BUTTON_PRESS  # 손가락이 조금 움직여도 눌리게
	var vb := _card_box(b)
	var s := h / 270.0
	var cost := make_label("기력 " + "●".repeat(c["cost"]), int(18 * s), RED)
	cost.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(cost)
	vb.add_child(_center(tex_rect(icon(c["icon_ui"]), Vector2(84, 84) * s)))
	var nm := make_label(c["name"], int(30 * s), INK, true)
	nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(nm)
	if entry["lv"] >= 2:
		var st := make_label("★".repeat(entry["lv"]), int(18 * s), RED)
		st.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		vb.add_child(st)
	var ds := make_label(c["desc"], int(19 * s), INK_SOFT)
	ds.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(ds)
	return b

## 행보 상소: 두루마리 그림 한 장에 발자국·걸음 수·行步 낙관이 다 그려져 있다
func step_card(v: int, w := 196, h := 270) -> Button:
	return _sangso_button("haengbo_%d" % clampi(v, 1, 6), w, h)

# ── 겹창 ────────────────────────────────────────────────
## bg: 뒤에 깔 배경 그림 이름, pic: 위쪽에 세울 인물 일러스트 이름
## 인물이 서는 겹창 대화창의 고정 크기
const OVERLAY_TALK_W := 660
const OVERLAY_TALK_H := 480   # 제목+글 4줄+버튼이 딱 들어가는 높이
const OVERLAY_TALK_H_TAP := 372   # 버튼 없는 이어지는 대화: 이름+글 4줄이 딱 들어가는 높이

func _overlay(title: String, bg := "", pic := "", bottom := false) -> Array:
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	var bt: Texture2D = backdrop(bg) if bg != "" else null
	var bg_pic: TextureRect = null
	if bt:
		var b := TextureRect.new()
		bg_pic = b
		b.texture = bt
		b.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		b.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
		b.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		layer.add_child(b)
	# 아이템·편지·회상 같은 한 장면 그림 위에서는 인물 전신을 띄우지 않는다 (그림을 가리지 않게)
	var scene_ill: bool = bg.begins_with("item_") or bg in ["wedding", "family", "wedding_dogyeol", "family_dogyeol", "flash_plague", "flash_carried", "flash_seohwi_parents", "flash_dogyeol", "heo_letter", "seohwi_note", "seohwi_note_spring", "captain_letter"]
	# 한 장면 그림은 어둡게 덮지 않는다 (이야기 화면과 같은 밝기로)
	if not (bt and scene_ill):
		var dim := ColorRect.new()
		dim.color = Color(0.08, 0.05, 0.03, 0.3 if bt else 0.62)
		dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		layer.add_child(dim)
	var fx: Control = make_fx(bg) if bt else null   # 꽃잎·눈 날리기: 어둡게 덮은 막보다 앞, 인물 뒤
	if fx:
		layer.add_child(fx)
	var pt: Texture2D = illust(pic) if pic != "" and title != "전투" and not scene_ill else null
	var fig: AspectRatioContainer = null
	if pt:
		# 인물은 발끝이 대화창 바로 위에 닿게 (아래 정렬)
		fig = AspectRatioContainer.new()
		fig.ratio = float(pt.get_width()) / max(1.0, float(pt.get_height()))
		fig.stretch_mode = AspectRatioContainer.STRETCH_FIT
		fig.alignment_vertical = AspectRatioContainer.ALIGNMENT_END
		fig.anchor_right = 1.0; fig.anchor_bottom = 0.6
		fig.offset_top = 40; fig.offset_left = 30; fig.offset_right = -30
		fig.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var r := TextureRect.new()
		r.texture = pt
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		r.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fig.add_child(r)
		if bt:
			preload("res://scripts/foot_shadow.gd").attach(r)
		fig.modulate.a = 0.0
		layer.add_child(fig)
		tag_placeholder(r, pic)
		create_tween().tween_property(fig, "modulate:a", 1.0, 0.4)
	if raining and bt:
		layer.add_child(make_rain())
	var center: Container
	# 전신 인물이 나올 때, 또는 편지·회상 같은 한 장면 그림 위에서는 대화창을 아래로 (그림을 가리지 않게)
	var ill: bool = scene_ill
	if pt or ill:
		# 그림이 있는 대화창은 화면 맨 아래에
		var col := VBoxContainer.new()
		col.alignment = BoxContainer.ALIGNMENT_END
		col.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		col.offset_bottom = -26
		center = col
	else:
		center = CenterContainer.new()
		center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(center)
	var panel := PanelContainer.new()
	panel.add_theme_stylebox_override("panel", panel_style())
	panel.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	if fig:   # 인물이 서는 대화창은 글 길이와 상관없이 크기 고정 (창이 들쑥날쑥하면 인물 키도 따라 바뀌므로)
		panel.custom_minimum_size = Vector2(OVERLAY_TALK_W, OVERLAY_TALK_H)
	elif ill:   # 아이템·회상 같은 한 장면 그림 위: 이야기 화면의 그림 장면 대화창과 같은 크기·여백
		center.offset_left = 8; center.offset_right = -8; center.offset_bottom = -16
		panel.size_flags_horizontal = Control.SIZE_FILL
		panel.custom_minimum_size = Vector2(0, 402)
		var ss: StyleBoxTexture = panel_style()
		ss.content_margin_top = 52; ss.content_margin_bottom = 78
		ss.content_margin_left = 74; ss.content_margin_right = 74
		panel.add_theme_stylebox_override("panel", ss)
	center.add_child(panel)
	if fig:
		var fsc: float = fig_scale(pic)
		var fit := func():
			if is_instance_valid(fig) and is_instance_valid(panel):
				# 발끝은 대화창 위, 키는 인물마다 (여자·아이는 조금 작게)
				var bottom_y: float = panel.global_position.y - 6   # 발끝이 대화창 테두리에 가리지 않게
				fig.anchor_top = 0.0; fig.anchor_bottom = 0.0
				fig.offset_bottom = bottom_y
				fig.offset_top = bottom_y - 1040.0 * fsc   # 이야기 화면과 똑같은 크기로
				if is_instance_valid(bg_pic):
					set_lift(ground_lift(bg, bottom_y), bg_pic)
		panel.item_rect_changed.connect(fit)
	var vb := VBoxContainer.new()
	vb.add_theme_constant_override("separation", 18)
	panel.add_child(vb)
	if title != "":
		var t := make_label(title, 42, RED, true)
		t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		vb.add_child(t)
	sfx("scroll", -6.0)
	panel.modulate.a = 0.0
	panel.pivot_offset = Vector2(300, 300)
	var tw := create_tween()
	tw.tween_property(panel, "modulate:a", 1.0, 0.3)
	return [layer, vb]

func _note(text: String, color := INK_SOFT) -> Label:
	var l := make_label(text, 26, color)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size = Vector2(540, 0)
	return l

func popup(text: String, button_text := "확인", cb := Callable(), title := "", pic := "", bg := "", centered := false) -> void:
	var o := _overlay(title, bg, pic, not centered)
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var l := make_label(smart_breaks(fmt(text), 30, 520.0), 30, GOAL_BROWN if text.begins_with("【목표】") else INK)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size = Vector2(540, 0)
	l.add_theme_constant_override("line_spacing", 8)
	if pic != "" and button_text == "다음":   # 이어지는 대화: 이름 바로 아래부터 글 4줄, 창은 한 칸 낮게
		vb.get_parent().custom_minimum_size.y = OVERLAY_TALK_H_TAP
		vb.add_theme_constant_override("separation", 6)
	elif pic == "" and (bg in ["wedding", "family", "wedding_dogyeol", "family_dogyeol", "flash_plague", "flash_carried", "flash_seohwi_parents", "flash_dogyeol", "heo_letter"] or bg.begins_with("item_")):   # 그림 장면 대화창: 이야기 화면처럼 글은 왼쪽 위부터
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		l.custom_minimum_size = Vector2(0, 0)
		l.add_theme_font_size_override("font_size", 33)
		l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	elif pic != "":   # 고정 크기 창: 남는 칸은 글이 채우고 글은 세로 가운데
		l.size_flags_vertical = Control.SIZE_EXPAND_FILL
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	if text == "":   # 글 없이 제목과 버튼만 (예: 방황하는 밤길의 전투) — 창 너비는 보통 창과 같게
		l.queue_free()
		var sp := Control.new()
		sp.custom_minimum_size = Vector2(540, 0)
		sp.mouse_filter = Control.MOUSE_FILTER_IGNORE
		vb.add_child(sp)
	else:
		vb.add_child(l)
	if button_text == "다음":   # 이어지는 대화: 버튼 없이 화면 아무 데나 누르면 다음, 창 모서리에 붉은 ▼
		var panel: Control = vb.get_parent()
		var holder := Control.new()
		holder.mouse_filter = Control.MOUSE_FILTER_IGNORE
		panel.add_child(holder)
		var arw := make_label("▼", 32, RED)
		arw.mouse_filter = Control.MOUSE_FILTER_IGNORE
		arw.anchor_left = 1.0; arw.anchor_right = 1.0; arw.anchor_top = 1.0; arw.anchor_bottom = 1.0
		arw.offset_left = -12; arw.offset_right = 20; arw.offset_top = -42; arw.offset_bottom = -8   # 붉은 안쪽 테두리 바로 안, 가장 구석
		holder.add_child(arw)
		var tap := Button.new()
		tap.name = "TapNext"
		tap.flat = true
		tap.focus_mode = Control.FOCUS_NONE
		tap.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		var empty := StyleBoxEmpty.new()
		for st in ["normal", "hover", "pressed", "focus", "disabled"]:
			tap.add_theme_stylebox_override(st, empty)
		layer.add_child(tap)
		var done := [false]
		tap.pressed.connect(func():
			if done[0]:
				return
			done[0] = true
			layer.queue_free()
			if cb.is_valid():
				cb.call())
		return
	var b := make_button(button_text)
	b.custom_minimum_size = Vector2(0, 96)
	vb.add_child(b)
	b.pressed.connect(func():
		layer.queue_free()
		if cb.is_valid():
			cb.call())

## 긴 글을 창에 들어가는 줄 수(max_lines)씩 나눈다. 다 들어가면 그대로 한 장.
## 문단(\n)째로 넣다가 넘치면 다음 장으로, 한 문단이 너무 길면 줄 단위로 자른다.
func paginate(t: String, fsize: int, width: float, max_lines := 4) -> Array:
	# 창에 다 안 들어가는 글은 한 줄만 남지 않게, 줄 수가 비슷하도록 나눈다.
	# 자르는 자리는 써 둔 줄바꿈 → 문장 끝 → 쉼표 순으로 좋다. (낱말 사이는 다른 길이 없을 때만)
	if _line_n(t, fsize, width) <= max_lines:
		return [t]
	for depth in [1, 2, 3]:
		var units: Array = _page_units(t, depth)   # [글, 앞 글과 잇는 말("\n"/" "), 여기서 자를 때의 벌점]
		var n := units.size()
		var cost := {}   # "i,j" → 줄 수
		var least := int(ceil(_line_n(t, fsize, width) / float(max_lines)))
		for pc in [least, least + 1]:
			var avg: float = _line_n(t, fsize, width) / float(pc)
			var best: Array = []
			var prev: Array = []
			for k in pc + 1:
				var r1 := []; r1.resize(n + 1); r1.fill(INF); best.append(r1)
				var r2 := []; r2.resize(n + 1); r2.fill(-1); prev.append(r2)
			best[0][0] = 0.0
			for k in range(1, pc + 1):
				for b in range(k, n + 1):
					for a in range(b - 1, k - 2, -1):
						var key := a * 1000 + b
						if not cost.has(key):
							cost[key] = _line_n(_join_units(units, a, b), fsize, width)
						var ln: int = cost[key]
						if ln > max_lines:
							break
						if best[k - 1][a] == INF:
							continue
						var c: float = best[k - 1][a] + (ln - avg) * (ln - avg) + (units[a][2] if a > 0 else 0.0) + (6.0 if ln == 1 else 0.0)
						if c < best[k][b]:
							best[k][b] = c
							prev[k][b] = a
			if best[pc][n] == INF or (best[pc][n] >= 6.0 and depth < 3):   # 한 줄짜리가 남으면 더 잘게 나눠 다시
				continue
			var pages := []
			var e := n
			for k in range(pc, 0, -1):
				pages.push_front(_join_units(units, prev[k][e], e))
				e = prev[k][e]
			return pages
	return [t]

func _line_n(t: String, fsize: int, width: float) -> int:
	return space_wrap(t, fsize, width).split("\n").size()

func _join_units(units: Array, a: int, b: int) -> String:
	var out := ""
	for k in range(a, b):
		out += (units[k][1] if k > a else "") + units[k][0]
	return out

## 글을 자를 수 있는 토막으로: 1 = 줄바꿈·문장 끝, 2 = 쉼표까지, 3 = 띄어쓰기까지
func _page_units(t: String, depth: int) -> Array:
	var out := []
	for para in t.split("\n"):
		var cur := ""
		var glue := "\n"; var pen := 0.0
		for w in para.split(" ", false):
			cur = w if cur == "" else cur + " " + w
			var tail: String = w.rstrip("\"'」)”’")
			var next := -1.0
			if tail.ends_with(".") or tail.ends_with("?") or tail.ends_with("!") or (tail.ends_with("…") and depth >= 2):
				next = 0.6
			elif depth >= 2 and tail.ends_with(","):
				next = 1.6
			elif depth >= 3:
				next = 4.0
			if next >= 0.0:
				out.append([cur, glue, pen])
				cur = ""; glue = " "; pen = next
		if cur != "":
			out.append([cur, glue, pen])
	return out

## 이야기 한 줄을 여러 장으로 나눌 때: 첫 장은 배경·음악·인물, 마지막 장은 보상 등 효과
func split_line(line: Dictionary, pages: Array) -> Array:
	var out := []
	for i in pages.size():
		var d: Dictionary
		if i == pages.size() - 1:
			d = line.duplicate()
			if i > 0:
				for k in ["bg", "music", "label"]:
					d.erase(k)
		else:
			d = {}
			for k in ["who", "pic", "pose", "if", "ifnot", "box"] + (["bg", "music", "label"] if i == 0 else []):
				if line.has(k):
					d[k] = line[k]
		d["text"] = pages[i]
		d["_paged"] = true
		out.append(d)
	return out

# ── 전투 보상: 상소 셋 중 하나 ───────────────────────────
func choose_reward(cb: Callable) -> void:
	var o := _overlay("전리품")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	vb.add_child(_note("보따리에 넣을 상소를 하나 고르십시오"))
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 12)
	vb.add_child(row)
	var done := func():
		layer.queue_free()
		if cb.is_valid():
			cb.call()
	for i in 3:
		var e := {"id": GameData.REWARD_POOL.pick_random(), "lv": 1}
		var b := card_button(e, 172, 286)
		row.add_child(b)
		b.pressed.connect(func():
			sfx("card_play")
			deck.append(e)
			done.call())
	var skip := make_button("그냥 지나간다", 28)
	skip.custom_minimum_size = Vector2(0, 88)
	vb.add_child(skip)
	skip.pressed.connect(done)

# ── 엽전 표시 ───────────────────────────────────────────
func coin_plaque() -> Array:
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", plaque_style())
	p.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 10)
	p.add_child(hb)
	var ic := tex_rect(icon("coin"), Vector2(40, 40))
	ic.modulate = Color(1.0, 0.85, 0.45)
	hb.add_child(ic)
	var l := make_label("", 32, GOLD, true)
	hb.add_child(l)
	var upd := func():
		l.text = "엽전 %d푼 · 약초 %d · 약병 %d" % [coins, herbs, potions + potions_small]
	upd.call()
	return [p, upd]

# ── 보따리: 같은 상소 두 장을 엽전 내고 합치기 ──────────────
const UPGRADE_COST := [0, 5, 10, 15, 20]   # ★1→★2 5푼 … ★4→★5 20푼

## ── 약탕관: 약초 4개 + 엽전으로 탕약 달이기 ──────────────
const BREW_HERBS := 4
const BREW_SMALL := 2
const HERB_MAX := 12   # 약탕관에 보관할 수 있는 약초 수
const BREWS := [{"key": "big", "name": "탕약", "lv": "3단계", "heal": 40, "cost": 0, "herbs": 4}]

func show_brew(cb := Callable()) -> void:
	var o := _overlay("약탕관")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var info := make_label("", 30, INK)
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	vb.add_child(info)
	var slots := GridContainer.new()
	slots.columns = 4
	slots.add_theme_constant_override("h_separation", 14)
	slots.add_theme_constant_override("v_separation", 10)
	var slot_c := CenterContainer.new()
	slot_c.add_child(slots)
	vb.add_child(slot_c)
	var herb_tex: Texture2D = load("res://assets/ui/tiles/deco_herb.png")
	var cells: Array = []
	for k in HERB_MAX:
		var pc := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color("efe2c4"); sb.set_corner_radius_all(14)
		sb.border_color = Color("8a6a3a"); sb.set_border_width_all(3)
		pc.add_theme_stylebox_override("panel", sb)
		pc.custom_minimum_size = Vector2(96, 96)
		var r := TextureRect.new()
		r.texture = herb_tex
		r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		r.custom_minimum_size = Vector2(90, 100)
		pc.add_child(r)
		slots.add_child(pc)
		cells.append(r)
	var msg := make_label("", 26, INK_SOFT)
	msg.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	msg.custom_minimum_size = Vector2(540, 0)
	vb.add_child(msg)
	var btns: Array = []
	var refresh := func():
		info.text = "가진 약초 %d개 · 엽전 %d푼\n탕약(약병) %d병" % [herbs, coins, potions]
		for k in cells.size():
			cells[k].modulate = Color(1, 1, 1, 1) if k < herbs else Color(0.3, 0.3, 0.3, 0.35)
		for b in btns:
			b.modulate = Color.WHITE if herbs >= int(b.get_meta("need")) else Color(0.6, 0.6, 0.6)
		if cb.is_valid():
			cb.call()
	for br in BREWS:
		var need: int = int(br["herbs"])
		var b := make_button(("%s 달이기 (체력 %d 회복)\n약초 %d개 사용" % [br["name"], potion_heal(), need]) + ("" if int(br["cost"]) == 0 else " · %d푼" % br["cost"]), 26)
		b.set_meta("need", need)
		b.custom_minimum_size = Vector2(0, 104)
		vb.add_child(b)
		btns.append(b)
		b.pressed.connect(func():
			if herbs < need:
				msg.text = "약초가 %d개 더 필요합니다." % (need - herbs)
				msg.add_theme_color_override("font_color", RED)
				return
			if coins < int(br["cost"]):
				msg.text = "엽전이 모자랍니다 (%d푼 필요)" % br["cost"]
				msg.add_theme_color_override("font_color", RED)
				return
			herbs -= need
			coins -= int(br["cost"])
			stat_add("brew_small" if br["key"] == "small" else "brew_big")
			if br["key"] == "small":
				potions_small += 1
			else:
				potions += 1
			sfx("potion")
			msg.text = "보글보글… %s 한 병을 달였습니다!" % br["name"]
			msg.add_theme_color_override("font_color", INK_SOFT)
			refresh.call())
	var close := make_button("닫기", 28)
	close.custom_minimum_size = Vector2(0, 80)
	vb.add_child(close)
	close.pressed.connect(func(): layer.queue_free())
	refresh.call()

## 달일 때 김이 피어오르는 연출
func _steam(at: Control) -> void:
	for k in 5:
		var l := make_label("～", 44, Color(1, 1, 1, 0.9), true)
		at.add_child(l)
		l.top_level = true
		l.global_position = at.global_position + Vector2(at.size.x * (0.2 + 0.15 * k), 10)
		var tw := l.create_tween().set_parallel()
		tw.tween_property(l, "global_position:y", l.global_position.y - 90, 0.9).set_delay(0.08 * k)
		tw.tween_property(l, "modulate:a", 0.0, 0.9).set_delay(0.08 * k)
		tw.chain().tween_callback(l.queue_free)

func show_bag(cb := Callable()) -> void:
	var o := _overlay("상소 합치기")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var cp := coin_plaque()
	vb.add_child(cp[0])
	var info := _note("")
	vb.add_child(info)
	var scroll := ScrollContainer.new()
	scroll.custom_minimum_size = Vector2(560, 760)
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.scroll_deadzone = 18
	vb.add_child(scroll)
	var grid := GridContainer.new()
	grid.mouse_filter = Control.MOUSE_FILTER_PASS
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 10)
	scroll.add_child(grid)
	var close := make_button("닫기", 30)
	close.custom_minimum_size = Vector2(0, 86)
	vb.add_child(close)
	close.pressed.connect(func():
		layer.queue_free()
		if cb.is_valid():
			cb.call())
	var state := {"sel": -1, "msg": ""}
	var rebuild := func(self_ref: Callable) -> void:
		for ch in grid.get_children():
			ch.queue_free()
		cp[1].call()
		info.text = "상소 %d장 · 같은 상소(같은 ★) 두 장을 누르면\n엽전을 내고 한 장으로 합쳐집니다\n★2 5푼 · ★3 10푼 · ★4 15푼 · ★5 20푼" % deck.size()
		if state["msg"] != "":
			info.text = state["msg"]
		var sel: int = state["sel"]
		for i in deck.size():
			var b := card_button(deck[i], 132, 220)
			# 스크롤 안의 상소: 끌면 스크롤, 떼면 선택
			b.action_mode = BaseButton.ACTION_MODE_BUTTON_RELEASE
			b.mouse_filter = Control.MOUSE_FILTER_PASS
			if i == sel:
				b.modulate = Color(1.0, 0.82, 0.55)
			grid.add_child(b)
			var idx := i
			b.pressed.connect(func():
				_bag_tap(idx, state)
				self_ref.call(self_ref))
	_sort_deck()
	rebuild.call(rebuild)

func _sort_deck() -> void:
	deck.sort_custom(func(a, b): return a["id"] < b["id"] or (a["id"] == b["id"] and int(a["lv"]) > int(b["lv"])))

func _bag_tap(i: int, state: Dictionary) -> void:
	var sel: int = state["sel"]
	state["msg"] = ""
	if sel == -1 or sel == i:
		state["sel"] = -1 if sel == i else i
		return
	var a: Dictionary = deck[sel]
	var b: Dictionary = deck[i]
	if a["id"] != b["id"] or int(a["lv"]) != int(b["lv"]):
		state["sel"] = i
		return
	if int(a["lv"]) >= GameData.MAX_LV:
		state["sel"] = -1
		state["msg"] = "이미 가장 강한 상소입니다 (★5)"
		return
	var cost: int = UPGRADE_COST[int(a["lv"])]
	if coins < cost:
		state["sel"] = -1
		state["msg"] = "엽전이 모자랍니다! (합치기 %d푼 · 지금 %d푼)" % [cost, coins]
		return
	coins -= cost
	var nlv: int = int(a["lv"]) + 1
	var id: String = a["id"]
	for k in [max(sel, i), min(sel, i)]:
		deck.remove_at(k)
	deck.append({"id": id, "lv": nlv})
	sfx("upgrade")
	_sort_deck()
	state["sel"] = -1
	state["msg"] = "%s %s 완성! (엽전 -%d푼)" % [GameData.CARDS[id]["name"], "★".repeat(nlv), cost]

# ── 장터 ────────────────────────────────────────────────
const CARD_PRICE := 4
const POTION_PRICE := 10

## 보따리장수가 파는 물건
const SHOP_GOODS := [
	{"id": "herb_bundle", "name": "약초 꾸러미", "price": 9, "stock": 3, "icon": "herb", "desc": "약초 2개\n4개를 모으면 탕약 한 병"},
	{"id": "potion_big", "name": "탕약", "price": 17, "stock": 3, "icon": "potion", "desc": "약병 1개\n최대 체력의 60% 회복"},
	{"id": "shoes", "name": "새 짚신", "price": 16, "icon": "step", "desc": "다음 맵 남은 시각 +3"},
	{"id": "smoke", "name": "연막 주머니", "price": 18, "icon": "gochu", "desc": "길막이 하나를\n싸우지 않고 지나감"},
	{"id": "hat", "name": "삿갓 그늘", "price": 15, "icon": "debuff", "desc": "감시꾼에게\n한 번 들켜도 무사"},
	{"id": "charm", "name": "호신 부적", "price": 17, "icon": "buff", "desc": "다음 전투 시작 때\n막기 10"},
	{"id": "pill", "name": "각성 환", "price": 19, "icon": "yak", "desc": "다음 전투 첫 차례\n기력 +1"},
	{"id": "ginseng", "name": "산더덕", "price": 25, "icon": "herb", "desc": "최대 체력 +5\n(장마다 1개)"},
]
var goods := {}   # 가지고 있는 물건 개수

func goods_count(id: String) -> int:
	return int(goods.get(id, 0))

func use_goods(id: String) -> void:
	goods[id] = maxi(0, goods_count(id) - 1)

## 보따리: 보따리장수에게서 산 물건 보기
func show_goods(cb := Callable()) -> void:
	var o := _overlay("보따리")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var cp := coin_plaque()
	vb.add_child(cp[0])
	vb.add_child(_note("탕약은 [마시기]로 바로 마실 수 있고, 다른 물건은 필요할 때 저절로 쓰입니다.\n체력 %d/%d" % [hp, max_hp]))
	var any := false
	for g in SHOP_GOODS:
		if g["id"] in ["ginseng", "herb_bundle"]:
			continue   # 인삼은 사는 즉시 먹고, 약초 꾸러미는 약탕관에 바로 들어감
		var n := goods_count(g["id"])
		if g["id"] == "potion_big":
			n = potions
		var pc := PanelContainer.new()
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color("f3e6c8") if n > 0 else Color("d8d2c6"); sb.border_color = Color("9a7a4a")
		sb.set_border_width_all(3); sb.set_corner_radius_all(10); sb.set_content_margin_all(10)
		pc.add_theme_stylebox_override("panel", sb)
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 12)
		pc.add_child(row)
		var tex: Texture2D = load("res://assets/ui/tiles/deco_herb.png") if g["icon"] == "herb" else icon(g["icon"])
		row.add_child(tex_rect(tex, Vector2(52, 52)))
		var col := VBoxContainer.new()
		col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(col)
		col.add_child(make_label(g["name"], 26, RED if n > 0 else INK_SOFT))
		col.add_child(make_label(str(g["desc"]).replace("\n", " "), 20, INK_SOFT))
		row.add_child(make_label("×%d" % n, 32, INK if n > 0 else INK_SOFT))
		if g["id"] == "potion_big" and n > 0:
			var big: bool = g["id"] == "potion_big"
			var drink := make_button("마시기", 22)
			drink.custom_minimum_size = Vector2(104, 60)
			drink.disabled = hp >= max_hp
			row.add_child(drink)
			drink.pressed.connect(func():
				if big:
					potions -= 1
				else:
					potions_small -= 1
				hp = mini(max_hp, hp + (potion_heal() if big else 20))
				sfx("potion")
				if current and current.has_method("_update_hud"):
					current._update_hud()
				layer.queue_free()
				show_goods(cb))
		pc.modulate = Color.WHITE if n > 0 else Color(1, 1, 1, 0.6)
		vb.add_child(pc)
		if n > 0:
			any = true
	if not any:
		vb.add_child(_note("아직 가진 물건이 없습니다.\n보따리장수를 만나면 살 수 있어요."))
	var close := make_button("닫기", 30)
	close.custom_minimum_size = Vector2(0, 86)
	vb.add_child(close)
	close.pressed.connect(func():
		layer.queue_free()
		if cb.is_valid():
			cb.call())

func _goods_tile(g: Dictionary, msg: Label, refresh: Callable) -> Control:
	var pc := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color("f3e6c8"); sb.border_color = Color("9a7a4a")
	sb.set_border_width_all(3); sb.set_corner_radius_all(10); sb.set_content_margin_all(10)
	pc.add_theme_stylebox_override("panel", sb)
	pc.custom_minimum_size = Vector2(300, 0)
	pc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	pc.add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 8)
	v.add_child(top)
	var tex: Texture2D = load("res://assets/ui/tiles/deco_herb.png") if g["icon"] == "herb" else icon(g["icon"])
	top.add_child(tex_rect(tex, Vector2(48, 48)))
	var nm := make_label(g["name"], 28, RED)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(nm)
	# 지금 가진 개수
	var have := make_label("", 21, INK_SOFT)
	var have_n := func() -> int:
		match g["id"]:
			"herb_bundle": return herbs
			"potion_big": return potions
			"ginseng": return -1
		return goods_count(g["id"])
	var show_have := func():
		var n: int = have_n.call()
		have.text = "" if n < 0 else "(보유 %d)" % n
	show_have.call()
	top.add_child(have)
	var d := make_label(g["desc"], 21, INK_SOFT)
	d.custom_minimum_size = Vector2(0, 58)
	v.add_child(d)
	var stock := [int(g.get("stock", 1))]   # 한 번 만날 때 살 수 있는 수 (약초 꾸러미·탕약은 3개, 나머지는 1개)
	var price_txt := func() -> String:
		return ("%d푼 · %d개 남음" % [g["price"], stock[0]]) if int(g.get("stock", 1)) > 1 else "%d푼" % g["price"]
	var buy := make_button(price_txt.call(), 24)
	buy.custom_minimum_size = Vector2(0, 56)
	v.add_child(buy)
	if g["id"] == "ginseng" and int(flags.get("ginseng_ch", 0)) == chapter:
		buy.disabled = true; buy.text = "이번 장에 샀음"; pc.modulate = Color(0.8, 0.8, 0.8)
	buy.pressed.connect(func():
		if coins < int(g["price"]):
			msg.text = "엽전이 모자랍니다 (%s %d푼)" % [g["name"], g["price"]]
			msg.add_theme_color_override("font_color", RED)
			return
		if g["id"] == "ginseng" and int(flags.get("ginseng_ch", 0)) == chapter:
			msg.text = "산더덕은 이번 장에 이미 샀습니다."
			msg.add_theme_color_override("font_color", RED)
			return
		if g["id"] == "herb_bundle" and herbs + 2 > HERB_MAX:
			msg.text = "약탕관에 약초 둘 자리가 없습니다. (최대 %d개)" % HERB_MAX
			msg.add_theme_color_override("font_color", RED)
			return
		coins -= int(g["price"])
		sfx("coin")
		if g["id"] == "herb_bundle":
			herbs += 2
			msg.text = "약초 꾸러미를 샀습니다! 약탕관에 약초 %d개" % herbs
		elif g["id"] == "potion_big":
			potions += 1
			msg.text = "탕약을 샀습니다! (약병 %d)" % potions
		elif g["id"] == "ginseng":
			flags["ginseng_ch"] = chapter
			max_hp += 5; hp += 5
			msg.text = "산더덕을 노릇하게 구워 먹었다! 최대 체력 +5 (지금 %d)" % max_hp
		else:
			goods[g["id"]] = goods_count(g["id"]) + 1
			msg.text = "%s 샀습니다! (가진 것 %d개)" % [josa(str(g["name"]), "을", "를"), goods_count(g["id"])]
		show_have.call()
		stock[0] -= 1
		if stock[0] > 0:
			buy.text = price_txt.call()
		else:
			buy.disabled = true
			buy.text = "다 샀음" if int(g.get("stock", 1)) > 1 else "샀음"
			pc.modulate = Color(0.8, 0.8, 0.8)
		msg.add_theme_color_override("font_color", INK_SOFT)
		refresh.call())
	return pc

func open_shop(cb: Callable, place := "장터", bg := "jangteo") -> void:
	var o := _overlay(place, bg)
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var cp := coin_plaque()
	vb.add_child(cp[0])
	var refresh: Callable = cp[1]
	var msg := _note("필요한 물건을 골라 보세요.")
	vb.add_child(msg)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 12)
	grid.add_theme_constant_override("v_separation", 12)
	vb.add_child(grid)
	for g in SHOP_GOODS:
		grid.add_child(_goods_tile(g, msg, refresh))
	var leave := make_button("%s를 떠난다" % place if place == "장터" else "다시 길을 나선다", 28)
	leave.custom_minimum_size = Vector2(0, 86)
	vb.add_child(leave)
	leave.pressed.connect(func():
		layer.queue_free()
		if cb.is_valid():
			cb.call())

# ── 저장 / 불러오기 ─────────────────────────────────────
const SLOTS := ["auto", "1", "2", "3"]
const AUTOSAVE_SEC := 300.0
var phase := "title"     # title / prologue / board / ending
var autosave_timer: Timer

func _setup_autosave() -> void:
	autosave_timer = Timer.new()
	autosave_timer.wait_time = AUTOSAVE_SEC
	autosave_timer.autostart = true
	autosave_timer.timeout.connect(func(): autosave("5분 자동 저장"))
	add_child(autosave_timer)
	get_tree().set_auto_accept_quit(false)

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_WM_GO_BACK_REQUEST:
			autosave("종료 자동 저장")
			get_tree().quit()
		NOTIFICATION_APPLICATION_PAUSED, NOTIFICATION_APPLICATION_FOCUS_OUT:
			app_active = false
			autosave("화면 전환 자동 저장")
		NOTIFICATION_APPLICATION_RESUMED, NOTIFICATION_APPLICATION_FOCUS_IN:
			app_active = true

func _save_path(slot: String) -> String:
	return "user://save_%s.json" % slot

func snapshot() -> Dictionary:
	var d := {"ver": 2, "s9m": true, "gift5": true, "coin50": true, "gift2": true, "s6f": true, "phase": phase, "stage_idx": stage_idx, "hero_name": hero_name, "alias_name": alias_name, "max_hp": max_hp, "hp": hp,
		"coins": coins, "potions": potions, "potions_small": potions_small, "herbs": herbs, "deck": deck, "chapter": chapter, "flags": flags,
		"next_energy": next_energy, "next_guard": next_guard, "goods": goods,
		"time": Time.get_datetime_string_from_system(false, true), "play_sec": play_sec, "stats": stats}
	var bd: Control = world_board if (world_board and is_instance_valid(world_board)) else board
	if bd and is_instance_valid(bd):
		d["board"] = bd.get_state()
		d["place"] = bd.place_name()
	# 만리길 판 위의 작은 맵(항구·마을) 안에서 저장하면 그 작은 맵 자리도 함께
	if not sub_stage.is_empty() and board and is_instance_valid(board) and board != bd:
		d["sub"] = sub_stage
		d["sub_board"] = board.get_state()
		d["place"] = board.place_name()
	return d

var last_goal := ""   # 이야기에서 마지막으로 보여 준 목표 (다음 맵 시작 때 다시 띄움)

func can_save() -> bool:
	return phase == "board" or phase == "prologue"

func save_game(slot: String) -> bool:
	if not can_save():
		return false
	var f := FileAccess.open(_save_path(slot), FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(JSON.stringify(snapshot()))
	f.close()
	return true

func autosave(reason := "") -> void:
	if save_game("auto") and reason != "":
		_toast(reason)

func read_save(slot: String) -> Dictionary:
	if not FileAccess.file_exists(_save_path(slot)):
		return {}
	var d = JSON.parse_string(FileAccess.get_file_as_string(_save_path(slot)))
	return d if d is Dictionary else {}

func has_any_save() -> bool:
	for s in SLOTS:
		if FileAccess.file_exists(_save_path(s)):
			return true
	return false

func load_game(slot: String) -> void:
	var d := read_save(slot)
	if d.is_empty():
		return
	track_stats = false
	play_sec = float(d.get("play_sec", 0.0)); stats = d.get("stats", {}); goods = d.get("goods", {})
	hero_name = compose_hangul(str(d.get("hero_name", "연이")).strip_edges()); alias_name = compose_hangul(str(d.get("alias_name", "")).strip_edges())
	max_hp = int(d.get("max_hp", 40)); hp = int(d.get("hp", max_hp))
	coins = int(d.get("coins", 0)); potions = int(d.get("potions", 2))
	potions += int(d.get("potions_small", 0)); potions_small = 0   # 묽은 탕약은 없어짐: 남은 것은 약병으로
	if not d.has("gift5"):   # 임시 선물: 약병을 늘리기 전에 저장한 판은 불러올 때 한 번만 약병 5개
		potions += 5
		_toast.call_deferred("약병 5개를 받았습니다!", 2.4, "potion")
	herbs = mini(int(d.get("herbs", 0)), HERB_MAX)
	chapter = int(d.get("chapter", 1)); flags = d.get("flags", {})
	if chapter >= 7 and not d.has("gift2"):   # 화란 길에서 약병과 돈이 떨어진 판: 불러올 때 한 번만 엽전 50푼과 약병 5개
		coins += 50; potions += 5
		_toast.call_deferred("엽전 50푼과 약병 5개를 받았습니다!", 2.6, "coin")
	track_stats = true
	if not flags.has("hp_plus10"):   # 체력 +10 조정 전 저장
		flags["hp_plus10"] = true; max_hp += 10; hp += 10
	stage_idx = int(d.get("stage_idx", 0))
	if chapter == 6 and stage_idx >= 1 and not d.has("s6f"):   # 서휘 배웅 맵(s6_f)이 끼기 전 저장: 뒤 맵 자리를 한 칸 밀어 맞춤
		stage_idx += 1
	if chapter == 9 and stage_idx >= 10 and not d.has("s9m"):   # 장터 맵(s9_m)이 끼기 전 저장: 뒤 맵 자리를 한 칸 밀어 맞춤
		stage_idx += 1
	next_energy = int(d.get("next_energy", 0)); next_guard = int(d.get("next_guard", 0))
	deck = []
	for e in d.get("deck", []):
		deck.append({"id": str(e["id"]), "lv": int(e["lv"])})
	if deck.is_empty():
		deck = make_deck(GameData.START_DECK)
	if world_board and is_instance_valid(world_board):
		world_board.queue_free()
	world_board = null; sub_stage = {}
	if board:
		board.queue_free(); board = null
	if d.get("phase", "") == "board" and d.has("board") and int(d.get("ver", 1)) >= 2:
		phase = "board"
		board = BoardScreen.new() if is_world_board() else StageScreen.new()
		board.restore = d["board"].duplicate()
		if d.has("sub") and d.has("sub_board") and is_world_board():
			board.restore["in_sub"] = true
		_swap(board)
		if d.has("sub") and d.has("sub_board") and is_world_board():
			var wb: Control = board
			var vidx := int(d["board"].get("pos", 0))
			await get_tree().process_frame
			await get_tree().process_frame
			start_voyage(d["sub"], func():
				wb.cleared[vidx] = true
				wb._dim_marker(vidx)
				wb._end_turn(), d["sub_board"])
	elif stage_idx > 0:
		# 맵을 깬 뒤 이어지는 이야기 도중에 저장됨 → 장 첫 이야기로 되돌아가지 않고 그 이야기부터 다시
		phase = "board"
		var stl: Array = ch_cfg().get("stages", [])
		if stage_idx < stl.size() and stl[stage_idx].get("after_story", false):
			play_story(StoryData.lines(stl[stage_idx].get("after", "")), next_stage)
		else:
			start_board()
	else:
		phase = "prologue"
		play_story(chapter_lines("intro"), start_board)

func _slot_label(slot: String) -> String:
	var d := read_save(slot)
	var head := "자동 저장" if slot == "auto" else "%s번 칸" % slot
	if d.is_empty():
		return "%s\n— 비어 있음 —" % head
	var where := "제%d장 시작" % int(d.get("chapter", 1)) if d.get("phase", "") != "board" else "제%d장 · %s" % [int(d.get("chapter", 1)), d.get("place", "")]
	return "%s · %s\n%s\n%s · 플레이 %s" % [head, d.get("hero_name", ""), where, str(d.get("time", "")).replace("T", " ").left(16), fmt_time(float(d.get("play_sec", 0.0)))]

## mode: "save" 또는 "load"
func open_slots(mode: String, cb := Callable()) -> void:
	var o := _overlay("저장하기" if mode == "save" else "불러오기")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	var msg := _note("5분마다, 그리고 앱을 닫거나 다른 화면으로 넘어갈 때 자동 저장됩니다.")
	vb.add_child(msg)
	for s in SLOTS:
		if mode == "save" and s == "auto":
			continue
		var row := HBoxContainer.new()
		row.custom_minimum_size = Vector2(560, 132)
		row.add_theme_constant_override("separation", 10)
		vb.add_child(row)
		_fill_slot_row(row, s, mode, layer, msg)
	var close := make_button("닫기", 28)
	close.custom_minimum_size = Vector2(0, 86)
	vb.add_child(close)
	close.pressed.connect(func():
		layer.queue_free()
		if cb.is_valid():
			cb.call())

func _fill_slot_row(row: HBoxContainer, slot: String, mode: String, layer: CanvasLayer, msg: Label) -> void:
	for c in row.get_children():
		row.remove_child(c)
		c.queue_free()
	var b := make_button(_slot_label(slot), 23)
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.custom_minimum_size = Vector2(0, 132)
	b.disabled = mode == "load" and read_save(slot).is_empty()
	if slot == "auto":
		b.self_modulate = Color(0.97, 0.89, 0.72)   # 자동 저장은 연한 황토색으로 다른 칸과 구분
	row.add_child(b)
	b.pressed.connect(func():
		if mode == "save":
			if save_game(slot):
				msg.text = "%s번 칸에 저장했습니다." % slot
				_fill_slot_row.call_deferred(row, slot, mode, layer, msg)
		else:
			layer.queue_free()
			load_game(slot))

func open_menu() -> void:
	var o := _overlay("메뉴")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	for item in [["저장하기", "save"], ["불러오기", "load"], ["설정", "settings"], ["처음 화면으로", "title"], ["닫기", "close"]]:
		var b := make_button(item[0], 30)
		b.custom_minimum_size = Vector2(460, 92)
		vb.add_child(b)
		var act: String = item[1]
		b.pressed.connect(func():
			layer.queue_free()
			_menu_act(act))

func _menu_act(act: String) -> void:
	match act:
		"save": open_slots("save")
		"load": open_slots("load")
		"settings": open_settings()
		"title":
			autosave()
			phase = "title"
			show_title()

func _toast(text: String, hold := 1.4, snd := "save") -> void:
	if snd != "":
		sfx(snd, -10.0)
	var layer := CanvasLayer.new()
	layer.layer = 20
	add_child(layer)
	var p := PanelContainer.new()
	p.add_theme_stylebox_override("panel", plaque_style())
	p.anchor_left = 0.5; p.anchor_right = 0.5
	p.offset_left = -200; p.offset_right = 200; p.offset_top = 400
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(p)
	var l := make_label(text, 26, GOLD, true)
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	p.add_child(l)
	p.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(p, "modulate:a", 1.0, 0.3)
	tw.tween_interval(hold)
	tw.tween_property(p, "modulate:a", 0.0, 0.4)
	tw.tween_callback(layer.queue_free)

# ── 설정 (글꼴·소리·대사 속도) ──────────────────────────
const FONTS := [
	{"name": "고운바탕 (기본 · 붓 명조)", "path": "res://assets/fonts/GowunBatang-Bold.ttf"},
	{"name": "나눔명조 (단정한 명조)", "path": "res://assets/fonts/NanumMyeongjo-Bold.ttf"},
	{"name": "연성 (붓글씨 느낌)", "path": "res://assets/fonts/YeonSung-Regular.ttf"},
	{"name": "고운돋움 (읽기 쉬운 고딕)", "path": "res://assets/fonts/GowunDodum-Regular.ttf"},
	{"name": "휴대폰 기본 글꼴", "path": "system"},
]
const TEXT_SPEEDS := [["느리게", 18.0], ["보통", 28.0], ["빠르게", 45.0], ["즉시", 999.0]]
var font_idx := 0
var text_speed_idx := 1

func text_speed() -> float:
	return TEXT_SPEEDS[text_speed_idx][1]

func _font_for(i: int) -> Font:
	var path: String = FONTS[i]["path"]
	var f: Font
	if path == "system":
		var sf := SystemFont.new()
		sf.font_names = PackedStringArray(["sans-serif", "Noto Sans CJK KR", "Roboto"])
		f = sf
	elif ResourceLoader.exists(path):
		f = load(path)
	else:
		f = BODY_FONT
	if f is FontFile or f is SystemFont:
		f.fallbacks = [BODY_FONT, HANJA_FONT, HANJA_FONT2] if f != BODY_FONT else [HANJA_FONT, HANJA_FONT2]
	return f

func apply_font() -> void:
	var f := _font_for(font_idx)
	ThemeDB.fallback_font = f
	var dt := ThemeDB.get_default_theme()
	if dt:
		dt.default_font = f
	var pt := ThemeDB.get_project_theme()
	if pt:
		pt.default_font = f
	get_tree().root.propagate_notification(Control.NOTIFICATION_THEME_CHANGED)

func load_settings() -> void:
	var path := "user://settings.json"
	if FileAccess.file_exists(path):
		var d = JSON.parse_string(FileAccess.get_file_as_string(path))
		if d is Dictionary:
			font_idx = clampi(int(d.get("font", 0)), 0, FONTS.size() - 1)
			text_speed_idx = clampi(int(d.get("speed", 1)), 0, TEXT_SPEEDS.size() - 1)
			audio.bgm_volume = float(d.get("bgm", 0.7))
			audio.sfx_volume = float(d.get("sfx", 0.9))
	audio.apply_volume()
	apply_font()

func save_settings() -> void:
	var f := FileAccess.open("user://settings.json", FileAccess.WRITE)
	if f:
		f.store_string(JSON.stringify({"font": font_idx, "speed": text_speed_idx, "bgm": audio.bgm_volume, "sfx": audio.sfx_volume}))

func _slider(value: float, cb: Callable) -> HSlider:
	var s := HSlider.new()
	s.min_value = 0.0; s.max_value = 1.0; s.step = 0.05; s.value = value
	s.custom_minimum_size = Vector2(380, 56)
	s.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var g := StyleBoxFlat.new()
	g.bg_color = Color("6e4a2e"); g.set_corner_radius_all(6); g.content_margin_top = 8; g.content_margin_bottom = 8
	var fill := StyleBoxFlat.new()
	fill.bg_color = RED; fill.set_corner_radius_all(6); fill.content_margin_top = 8; fill.content_margin_bottom = 8
	s.add_theme_stylebox_override("slider", g)
	s.add_theme_stylebox_override("grabber_area", fill)
	s.add_theme_stylebox_override("grabber_area_highlight", fill)
	var img: Image = ui("node").get_image()
	img.resize(48, 48, Image.INTERPOLATE_LANCZOS)
	var knob := ImageTexture.create_from_image(img)
	s.add_theme_icon_override("grabber", knob)
	s.add_theme_icon_override("grabber_highlight", knob)
	s.value_changed.connect(cb)
	return s

func open_settings(cb := Callable()) -> void:
	var o := _overlay("설정")
	var layer: CanvasLayer = o[0]
	var vb: VBoxContainer = o[1]
	vb.add_child(_note("글꼴", RED))
	var sample := make_label("", 30)
	sample.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sample.custom_minimum_size = Vector2(540, 0)
	var font_btns: Array = []
	for i in FONTS.size():
		var b := make_button("", 24)
		b.custom_minimum_size = Vector2(540, 66)
		vb.add_child(b)
		font_btns.append(b)
		var idx := i
		b.pressed.connect(func():
			font_idx = idx
			apply_font()
			_refresh_settings(font_btns, sample))
	vb.add_child(sample)
	_refresh_settings(font_btns, sample)

	vb.add_child(_note("대사 속도", RED))
	var sp := HBoxContainer.new()
	sp.add_theme_constant_override("separation", 8)
	sp.alignment = BoxContainer.ALIGNMENT_CENTER
	vb.add_child(sp)
	var sp_btns: Array = []
	for i in TEXT_SPEEDS.size():
		var b := make_button(TEXT_SPEEDS[i][0], 24)
		b.custom_minimum_size = Vector2(128, 64)
		sp.add_child(b)
		sp_btns.append(b)
		var idx := i
		b.pressed.connect(func():
			text_speed_idx = idx
			for k in sp_btns.size():
				sp_btns[k].modulate = Color(1, 0.8, 0.55) if k == text_speed_idx else Color.WHITE)
	for k in sp_btns.size():
		sp_btns[k].modulate = Color(1, 0.8, 0.55) if k == text_speed_idx else Color.WHITE

	for row in [["배경음", "bgm"], ["효과음", "sfx"]]:
		var hb := HBoxContainer.new()
		hb.add_theme_constant_override("separation", 14)
		vb.add_child(hb)
		var l := make_label(row[0], 28, RED, true)
		l.custom_minimum_size = Vector2(110, 0)
		hb.add_child(l)
		var key: String = row[1]
		hb.add_child(_slider(audio.bgm_volume if key == "bgm" else audio.sfx_volume, func(v: float):
			if key == "bgm":
				audio.bgm_volume = v
			else:
				audio.sfx_volume = v
				sfx("coin")
			audio.apply_volume()))

	var close := make_button("닫기", 30)
	close.custom_minimum_size = Vector2(0, 86)
	vb.add_child(close)
	close.pressed.connect(func():
		save_settings()
		layer.queue_free()
		if cb.is_valid():
			cb.call())

func _refresh_settings(btns: Array, sample: Label) -> void:
	for i in btns.size():
		btns[i].text = ("● " if i == font_idx else "") + FONTS[i]["name"]
		btns[i].modulate = Color(1, 0.8, 0.55) if i == font_idx else Color.WHITE
	sample.add_theme_font_override("font", _font_for(font_idx))
	sample.text = "약방 문은 부서져 있었다. 흑심단(黑心丹)…"
