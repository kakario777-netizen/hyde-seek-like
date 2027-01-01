extends Control
## 인물 발밑 그림자: 그림에서 발이 땅에 닿는 자리를 스스로 찾아, 발마다 바로 밑에 그림자를 깐다.
## 인물 그림(TextureRect)의 자식으로 붙여 그림 뒤에 그린다 → 새 인물 그림을 넣어도 따로 맞출 것이 없다
## 네발짐승: 발 하나하나가 아니라 몸 아래 전체에 깐다 [가운데 x, 바닥 y, 너비]
const BEAST := {"rat": [[0.53, 0.79, 0.5]]}
## 다리를 앞뒤로 크게 벌린 그림: 뒷발이 이만큼(그림 높이 비율) 위에 있어도 발로 본다
const WIDE := {"seohwi_battle": 0.14, "haejeok_young": 0.14}
static var cache := {}
static var blob: GradientTexture2D
var spots: Array = []
var tex: Texture2D

## 인물 그림에 그림자를 붙인다 (이미 있으면 새 그림에 맞춰 바꾼다)
static func attach(pic: TextureRect) -> void:
	var s: Control = pic.get_node_or_null("FootShadow")
	if s == null:
		s = load("res://scripts/foot_shadow.gd").new()
		s.name = "FootShadow"
		s.show_behind_parent = true
		s.mouse_filter = Control.MOUSE_FILTER_IGNORE
		s.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		pic.add_child(s)
	s.tex = pic.texture
	s.spots = find(pic.texture) if pic.texture else []
	if pic.texture:
		s.spots = BEAST.get(pic.texture.resource_path.get_file().get_basename(), s.spots)
	s.queue_redraw()

## 발이 닿는 자리들 [가운데 x, 바닥 y, 너비] — 모두 그림 크기에 대한 비율
static func find(t: Texture2D) -> Array:
	var key: String = t.resource_path
	if key != "" and cache.has(key):
		return cache[key]
	var out: Array = []
	var im: Image = t.get_image()
	if im:
		im = im.duplicate()
		if im.is_compressed():
			im.decompress()
		var h := 320
		var w: int = maxi(8, int(round(float(im.get_width()) * h / im.get_height())))
		im.resize(w, h, Image.INTERPOLATE_BILINEAR)
		var low := PackedInt32Array(); low.resize(w); low.fill(-1)
		var bottom := -1
		for x in w:
			for y in range(h - 1, int(h * 0.7), -1):
				if im.get_pixel(x, y).a > 0.5:
					low[x] = y; bottom = maxi(bottom, y)
					break
		var near: int = int(h * float(WIDE.get(key.get_file().get_basename(), 0.075)))   # 가장 낮은 발에서 이만큼 위까지는 뒤쪽 발로 본다
		var a := -1
		for x in w + 1:
			var on: bool = x < w and low[x] >= 0 and low[x] >= bottom - near
			if on and a < 0:
				a = x
			elif not on and a >= 0:
				if x - a >= maxi(4, int(w * 0.03)):
					var lo := 0
					for k in range(a, x):
						lo = maxi(lo, low[k])
					# 바닥에 거의 닿은 부분만 발 너비로 친다 (펄럭이는 옷자락은 뺀다)
					var l := x; var r := a
					for k in range(a, x):
						if low[k] >= lo - int(h * 0.02):
							l = mini(l, k); r = maxi(r, k)
					out.append([(l + r + 1) / 2.0 / w, float(lo + 1) / h, float(r - l + 1) / w])
				a = -1
	if key != "":
		cache[key] = out
	return out

## 그림 맨 아래 빈 자리의 비율 (발끝이 그림 끝보다 떠 있는 만큼)
static func gap(t: Texture2D) -> float:
	var m := 0.0
	for s in find(t):
		m = maxf(m, s[1])
	return 1.0 - m if m > 0.0 else 0.0

func _draw() -> void:
	if tex == null or spots.is_empty():
		return
	if blob == null:
		var g := Gradient.new()
		g.colors = PackedColorArray([Color(0, 0, 0, 0.9), Color(0, 0, 0, 0.6), Color(0, 0, 0, 0)])
		g.offsets = PackedFloat32Array([0.0, 0.45, 1.0])
		blob = GradientTexture2D.new()
		blob.gradient = g; blob.fill = GradientTexture2D.FILL_RADIAL
		blob.fill_from = Vector2(0.5, 0.5); blob.fill_to = Vector2(1.0, 0.5)
	var ts: Vector2 = tex.get_size()
	var k: float = minf(size.x / ts.x, size.y / ts.y)
	var o: Vector2 = (size - ts * k) / 2.0
	for s in spots:
		var c: Vector2 = o + Vector2(s[0], s[1]) * ts * k
		var w: float = s[2] * ts.x * k * 1.75 + 24.0
		var h: float = clampf(w * 0.25, 20.0, 46.0)
		draw_texture_rect(blob, Rect2(c.x - w / 2.0, c.y - h * 0.56, w, h), false)   # 발바닥에 붙여, 밑으로 살짝만 비친다
