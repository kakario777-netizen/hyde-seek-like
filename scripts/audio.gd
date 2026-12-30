extends Node
## 배경음·효과음 관리. 파일: res://assets/audio/bgm/<이름>.ogg, res://assets/audio/sfx/<이름>.ogg

const FADE := 1.2
var bgm_a: AudioStreamPlayer
var bgm_b: AudioStreamPlayer
var current_bgm := ""
var cur_p: AudioStreamPlayer = null   # 지금 곡을 맡은 플레이어
var fade_tw: Tween = null
var sfx_players: Array = []
var bgm_volume := 0.7
var sfx_volume := 0.9
var _cache := {}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for n in ["BGM", "SFX"]:
		if AudioServer.get_bus_index(n) == -1:
			AudioServer.add_bus()
			AudioServer.set_bus_name(AudioServer.bus_count - 1, n)
			AudioServer.set_bus_send(AudioServer.bus_count - 1, "Master")
	bgm_a = _player("BGM"); bgm_b = _player("BGM")
	for i in 8:
		sfx_players.append(_player("SFX"))
	apply_volume()

func _player(bus: String) -> AudioStreamPlayer:
	var p := AudioStreamPlayer.new()
	p.bus = bus
	add_child(p)
	return p

func _load(kind: String, name: String) -> AudioStream:
	var key := kind + "/" + name
	if _cache.has(key):
		return _cache[key]
	var path := "res://assets/audio/%s/%s.ogg" % [kind, name]
	var s: AudioStream = load(path) if ResourceLoader.exists(path) else null
	_cache[key] = s
	return s

func _db(v: float) -> float:
	return -80.0 if v <= 0.001 else linear_to_db(v)

func apply_volume() -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("BGM"), _db(bgm_volume))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), _db(sfx_volume))

## 배경음 바꾸기 (같은 곡이면 그대로)
## 장면이 넘어가는 순간 곡 이름이 잠깐 다른 것으로 바뀌었다 돌아와도 끊기지 않게, 곡이 정해진 뒤에 튼다
const SETTLE := 0.15
const RESUME_SEC := 600.0   # 이 시간 안에 같은 곡으로 돌아오면 듣던 데서 이어서
const FROM_START := ["battle", "boss_battle", "tension", "title"]   # 늘 처음부터 트는 곡
var playing_bgm := ""       # 실제로 흐르는 곡 (current_bgm 은 틀기로 한 곡)
var settle := -1.0
var left_at := {}           # 곡 → [멈춘 자리, 멈춘 시각]

func bgm(name: String) -> void:
	if name == current_bgm:
		return
	current_bgm = name
	settle = SETTLE

func _process(delta: float) -> void:
	if settle < 0.0:
		return
	settle -= delta
	if settle < 0.0 and current_bgm != playing_bgm:
		_switch(current_bgm)

func _switch(name: String) -> void:
	var s: AudioStream = _load("bgm", name) if name != "" else null
	# 곡이 빠르게 연달아 바뀌어도 새 곡이 끊기지 않게: 앞 페이드를 멈추고, 맡은 플레이어를 직접 기억한다
	if fade_tw and fade_tw.is_valid():
		fade_tw.kill()
	var old: AudioStreamPlayer = cur_p if cur_p else bgm_a
	var nw: AudioStreamPlayer = bgm_b if old == bgm_a else bgm_a
	var now := Time.get_ticks_msec() / 1000.0
	if old.playing and playing_bgm != "":
		left_at[playing_bgm] = [old.get_playback_position(), now]
	playing_bgm = name
	nw.stop()
	fade_tw = create_tween().set_parallel()
	if old.playing:
		fade_tw.tween_property(old, "volume_db", -40.0, FADE)
	cur_p = nw
	if s == null:
		fade_tw.chain().tween_callback(old.stop)
		return
	if s is AudioStreamOggVorbis:
		s.loop = true
	var from := 0.0
	if left_at.has(name) and not name in FROM_START and now - left_at[name][1] < RESUME_SEC:
		from = left_at[name][0]
	nw.stream = s
	nw.volume_db = -40.0
	nw.play(from)
	fade_tw.tween_property(nw, "volume_db", 0.0, FADE)
	fade_tw.chain().tween_callback(old.stop)

## 효과음. pitch_var: 음높이를 조금씩 흔들어 반복감 줄이기
func sfx(name: String, vol_db := 0.0, pitch_var := 0.06) -> void:
	var s: AudioStream = _load("sfx", name)
	if s == null:
		return
	for p in sfx_players:
		if not p.playing:
			p.stream = s
			p.volume_db = vol_db
			p.pitch_scale = 1.0 + randf_range(-pitch_var, pitch_var)
			p.play()
			return
	var p0: AudioStreamPlayer = sfx_players[0]
	p0.stream = s; p0.volume_db = vol_db; p0.play()
