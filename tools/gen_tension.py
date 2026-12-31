# 대치 장면 배경음 (보스와 마주 섰을 때) — 직접 합성
import numpy as np, subprocess, wave, math
SR=44100; rng=np.random.default_rng(21); BPM=92; b=60/BPM; BARS=16; L=BARS*4*b; N=int(L*SR); tail=int(5*SR); T=np.zeros((N+tail,2))
def put(s,t,g=1,pan=0.):
    i=int(t*SR); j=min(len(T),i+len(s)); 
    if i>=len(T): return
    a=(pan+1)*math.pi/4; T[i:j,0]+=s[:j-i]*g*math.cos(a)*1.2; T[i:j,1]+=s[:j-i]*g*math.sin(a)*1.2
def lp(x,fc):
    X=np.fft.rfft(x); f=np.fft.rfftfreq(len(x),1/SR); return np.fft.irfft(X/(1+(f/fc)**4)**.5,len(x))
def bpf(x,lo,hi): 
    X=np.fft.rfft(x); f=np.fft.rfftfreq(len(x),1/SR); return np.fft.irfft(X/(1+(f/hi)**6)**.5*(1-1/(1+(f/lo)**6)**.5),len(x))
D=73.42  # 낮은 라♭·레 언저리
semi=lambda n:D*2**(n/12)
def tt(d): return np.arange(int(d*SR))/SR
def buk(d=1.1,f0=52,h=1.):
    t=tt(d); f=f0+46*np.exp(-t*22); s=np.sin(2*np.pi*np.cumsum(f)/SR)*np.exp(-t*5.2)*.8+np.sin(2*np.pi*np.cumsum(f*2.6)/SR)*np.exp(-t*9)*.55; s+=lp(rng.normal(0,1,len(t)),900)*np.exp(-t*55)*1.2*h; return s
def tick(): t=tt(.12); return bpf(rng.normal(0,1,len(t)),1800,5200)*np.exp(-t*70)
def rim(): t=tt(.2); return (np.sin(2*np.pi*640*t)*.5+np.sin(2*np.pi*1010*t)*.3)*np.exp(-t*42)+bpf(rng.normal(0,1,len(t)),900,3000)*np.exp(-t*60)*.5
def bow(f,d,att=.5,rel=.8,trem=0,bright=9):   # 아쟁: 활로 긋는 낮은 현
    t=tt(d); vib=1+.0045*np.sin(2*np.pi*5.1*t+rng.uniform(0,6))*np.clip(t/.8,0,1); s=np.zeros(len(t))
    for det in (-.0025,.0,.003):
        ph=2*np.pi*np.cumsum(f*(1+det)*vib)/SR+rng.uniform(0,6)
        for k in range(1,bright+1): s+=np.sin(k*ph)/k**1.25
    s+=bpf(rng.normal(0,1,len(t)),f*3,f*9)*.35
    s*=np.clip(t/att,0,1)*np.clip((d-t)/rel,0,1)
    if trem: s*=.55+.45*np.sin(2*np.pi*trem*t)
    return lp(s,1500)*.3
def ggum(f,d=1.3,br=.45):   # 거문고: 술대로 치는 낮은 현
    n=int(SR*d); p=int(SR/f); buf=rng.uniform(-1,1,p); buf=np.convolve(buf,np.ones(4)/4,'same'); o=np.zeros(n); reps=n//p+1; cur=buf.copy()
    for r in range(reps):
        o[r*p:(r+1)*p]=cur[:max(0,min(p,n-r*p))]; cur=.5*(cur+np.roll(cur,1))*.994
    t=np.arange(n)/SR; o*=np.exp(-t*2.6); k=int(.012*SR); o[:k]+=rng.normal(0,1,k)*np.linspace(.12,0,k); o*=np.exp(-t*2.2); return lp(lp(o,420),520)*1.5   # 띵 하는 윗소리를 걷어 낸 둔한 줄 소리
def jing(d=6,g=1):
    t=tt(d); return sum(np.sin(2*np.pi*f*t+p)*a*np.exp(-t*q) for f,a,p,q in ((87,1,0,.7),(174.4,.55,1,.9),(259,.3,2,1.3),(389,.2,3,1.9),(523,.1,1,2.6)))*(1-np.exp(-t*25))*(1+.2*np.sin(2*np.pi*2.7*t))
# 낮게 깔리는 아쟁 (레 ↔ 미♭ 반음으로 조여 오는 느낌)
prog=[0,0,1,0, 0,0,-2,-1, 0,0,1,0, 3,1,-1,-1]
for i,n in enumerate(prog):
    put(bow(semi(n),4*b+.9,.45,.95),i*4*b,.30,-.25); put(bow(semi(n+7),4*b+.9,.7,.95,bright=7),i*4*b,.17,.35)
for i in range(4,16): put(bow(semi(prog[i]+12),4*b+.4,.3,.5,trem=4/b/1.0,bright=6),i*4*b,.15+.014*(i%8),.5)   # 떨리는 현
# 심장 박동 같은 북
for i in range(BARS):
    t=i*4*b; put(buk(),t,.95); put(buk(.8,50,.6),t+.55*b,.55); put(buk(),t+2*b,.78); put(buk(.8,50,.6),t+2.55*b,.45)
    if i%4==3:
        for k,g in enumerate((.3,.38,.46,.56)): put(buk(.5,58),t+(3+k*.25)*b,g)
    if i>=4:
        for k in range(16): put(tick(),t+k*b/4,(.34 if k%4==0 else .17 if k%2==0 else .10)*(1.15 if i>=8 else .8),.45*math.sin(k))
    if i>=8 and i%2==1: put(buk(.45,74,.5),t+1.5*b,.30,-.35); put(buk(.45,66,.5),t+3.5*b,.34,.35)   # 쇳소리 없이 작은북으로
# 거문고 음형
riff=[(0,0),(.75,0),(1.5,3),(2,1),(2.75,0),(3.5,-2)]
for i in range(2,BARS):
    for p,n in riff:
        if (i%4==3 and p>2.6): continue
        put(ggum(semi(12+n+(prog[i] if prog[i] in(1,3) else 0)),1.4),(i*4+p)*b,.62 if p in(0,2) else .42,-.15+.3*(p%1))
# 징과 밀려드는 소리
for i in (0,8): put(lp(jing(),330),i*4*b,.36)
for i in (7,15):
    d=4*b; t=tt(d); s=bpf(rng.normal(0,1,len(t)),300,1800)*(t/d)**2.6; put(s,i*4*b,.32,.0)
# 울림, 이음매 없이 반복 (꼬리를 앞에 겹침)
def rev(x):
    o=np.zeros(len(x)); n=int(1.7*SR); ir=rng.normal(0,1,n)*np.exp(-np.arange(n)/SR*3.6); ir=lp(ir,2600); ir/=np.sqrt((ir**2).sum()); m=len(x)+n; return np.fft.irfft(np.fft.rfft(x,m)*np.fft.rfft(ir,m),m)[:len(x)]
W=np.stack([T[:,c]+.22*rev(T[:,c]) for c in(0,1)],1); O=W[:N].copy(); O[:tail]+=W[N:N+tail]
O=np.stack([O[:,c]-.55*lp(O[:,c],95) for c in(0,1)],1); O=np.tanh(O/np.percentile(np.abs(O),99.6)*.85); O=O/np.abs(O).max()*.89
# 폰 스피커에서도 들리게: 아주 낮은 소리는 덜고 중간 소리(180~900Hz)를 올린 뒤 고르게 키운다
def master(x):
    n=len(x); X=np.fft.rfft(x); f=np.fft.rfftfreq(n,1/SR)+1e-6; g=1+1.5*np.exp(-(np.log2(f/400)/1.15)**2); g*=1-.5*np.exp(-(f/75)**2); g/=(1+(f/5200)**4)**.5; return np.fft.irfft(X*g,n)
O=np.stack([master(O[:,c]) for c in(0,1)],1); k=int(.12*SR); e=np.abs(O).max(1); e=np.convolve(np.r_[e[-k:],e,e[:k]],np.ones(k)/k,'same')[k:-k]; O=O*((e/np.percentile(e,75)+.15)**-.35)[:,None]; O=np.tanh(O/np.percentile(np.abs(O),99)*.95); O=O/np.abs(O).max()*.86
w=wave.open('/tmp/gd/au/t.wav','wb'); w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR); w.writeframes((O*32767).astype(np.int16).tobytes()); w.close(); print(L)
