"""바다 지도(7장 board6 / 9장 board7) 칸을 고른 간격으로 다시 놓는다.
항구는 제자리에 두고, 항구와 항구 사이를 약 77px 간격으로 똑같이 나눈다. 원본은 65칸짜리 옛 판(git 3e22bb3)."""
import json, math, subprocess
W, H, STEP = 3783.5, 2714.0, 77.0
OLD = '3e22bb3'
PORTS = [0, 1, 2, 10, 12, 24, 36, 52, 64]
DAYS = [14, 7, 21, 24, 36, 36, 48, 24]
MORE = {3: ['buff', 'empty', 'empty', 'item'], 5: ['empty', 'buff', 'empty', 'empty'],
        6: ['empty', 'buff', 'empty', 'item', 'empty', 'rest', 'empty', 'buff']}

def leg(total, n):
    c = [round(total * k / n) for k in range(n + 1)]
    return [c[k + 1] - c[k] for k in range(n)]

def build(f, ports, days, more):
    d = json.loads(subprocess.check_output(['git', 'show', f'{OLD}:assets/data/{f}.json']))
    N = d['nodes']
    if f == 'board6': N[45].update(type='story', sid='C7_SCURVY')   # 기니 앞바다: 괴혈병 이야기
    P = [(n['x'] * W, n['y'] * H) for n in N]
    out = [dict(N[0])]; old_map = {0: 0}
    for s, (a, b) in enumerate(zip(ports, ports[1:])):
        arc = [0.0]
        for i in range(a + 1, b + 1): arc.append(arc[-1] + math.dist(P[i], P[i - 1]))
        L = arc[-1]; n = max(1, round(L / STEP)); base = len(out) - 1
        slot = {}                                      # 새 칸(1..n-1) → 옛 칸
        keep = [i for i in range(a + 1, b) if N[i]['type'] != 'empty' or N[i].get('name')]
        assert len(keep) <= n - 1, (f, s, len(keep), n)
        lo = 1
        for q, i in enumerate(keep):                    # 순서를 지키며 가장 가까운 새 칸으로
            k = min(max(round(arc[i - a] / L * n), lo), n - 1 - (len(keep) - 1 - q))
            slot[k] = i; lo = k + 1
        free = [k for k in range(1, n) if k not in slot]
        ex = [t for t in more.get(s, []) if t != 'empty']
        extra = {free[round((q + 1) * len(free) / (len(ex) + 1)) - (1 if len(free) == 1 else 0)]: t for q, t in enumerate(ex)} if ex and free else {}
        ds = leg(days[s], n)
        for k in range(1, n + 1):
            t = L * k / n; j = next(j for j in range(1, len(arc)) if arc[j] >= t - 1e-6)
            r = (t - arc[j - 1]) / (arc[j] - arc[j - 1]); A, B = P[a + j - 1], P[a + j]
            node = dict(N[b]) if k == n else dict(N[slot[k]]) if k in slot else {'type': extra.get(k, 'empty')}
            node['x'] = round((A[0] + (B[0] - A[0]) * r) / W, 5); node['y'] = round((A[1] + (B[1] - A[1]) * r) / H, 5)
            node['days'] = ds[k - 1]; out.append(node)
        for k, i in slot.items(): old_map[i] = base + k
        for i in range(a + 1, b + 1):
            if i not in old_map: old_map[i] = base + n if i == b else base + min(max(round(arc[i - a] / L * n), 1), n - 1)
    d['nodes'] = out; d['old_map'] = [old_map[i] for i in range(len(N))]
    json.dump(d, open(f'assets/data/{f}.json', 'w'), ensure_ascii=False)
    g = [math.dist((out[i]['x'] * W, out[i]['y'] * H), (out[i - 1]['x'] * W, out[i - 1]['y'] * H)) for i in range(1, len(out))]
    print(f, len(out) - 1, '칸', '간격 %.0f~%.0f' % (min(g), max(g)), '날', sum(n.get('days', 0) for n in out))
    print('  ', ' '.join(f"{i}:{n['type'][:6]}" + (f"[{n['name']}]" if n.get('name') else '') for i, n in enumerate(out) if n['type'] != 'empty'))

build('board6', PORTS, DAYS, MORE)
R = [64 - p for p in PORTS][::-1]
build('board7', R, DAYS[::-1], {7 - k: v for k, v in MORE.items()})
