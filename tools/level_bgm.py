# 작게 들리던 배경음을 폰 스피커 기준으로 키운다 (길이·반복 이음매는 그대로)
# 실행: python3 tools/level_bgm.py <원본폴더> <출력폴더>
import sys, re, subprocess, numpy as np
from scipy.ndimage import maximum_filter1d
SR = 44100
TARGET = {"travel": -17.0, "battle": -17.2, "boss_battle": -15.8, "story": -17.0, "title": -16.5, "night": -17.5,
    "dread_shadow": -18.0, "dread_sakgat": -18.0, "sea_voyage": -16.5, "tension": -17.0}   # 250Hz 위 소리만 잰 크기(LUFS)
LOW = {"battle": .55, "dread_shadow": .5, "dread_sakgat": .5, "tension": .7, "boss_battle": .85, "sea_voyage": .85}   # 폰에서 안 들리는 아주 낮은 소리 덜기
def load(f):
    ch = int(subprocess.run(["ffprobe","-v","error","-show_entries","stream=channels","-of","csv=p=0",f],capture_output=True,text=True).stdout)
    return np.frombuffer(subprocess.run(["ffmpeg","-v","error","-i",f,"-f","f32le","-"],capture_output=True).stdout, np.float32).reshape(-1, ch).astype(np.float64)
def loud(x, pre="highpass=f=250,highpass=f=250,"):
    r = subprocess.run(["ffmpeg","-hide_banner","-f","f32le","-ar",str(SR),"-ac",str(x.shape[1]),"-i","-","-af",pre+"loudnorm=print_format=summary","-f","null","-"],input=x.astype(np.float32).tobytes(),capture_output=True).stderr.decode()
    return float(re.search(r"Input Integrated:\s+(\S+)", r).group(1))
def smooth(e, sec):   # 앞뒤가 이어지는 부드러운 평균
    n = len(e); k = int(sec*SR); w = np.hanning(k+2)[1:-1]; w /= w.sum(); W = np.zeros(n); W[:k] = w; W = np.roll(W, -(k//2)); return np.fft.irfft(np.fft.rfft(e)*np.fft.rfft(W), n)
def limit(x, c=.80):
    e = maximum_filter1d(np.abs(x).max(1), int(.012*SR), mode="wrap"); g = np.minimum(1, c/np.maximum(e, 1e-6)); g = -maximum_filter1d(-g, int(.03*SR), mode="wrap"); return x*smooth(g, .03)[:, None]
def even(x, r):       # 천천히 고르게: 작은 데는 올리고 큰 데는 살짝 누른다
    e = np.sqrt(np.maximum(smooth((x**2).mean(1), .6), 1e-10)); ref = np.percentile(e, 80); return x*(np.maximum(e, ref*.12)/ref)[:, None]**(-r)
def level(x, name):
    if name in LOW:
        f = np.fft.rfftfreq(len(x), 1/SR); s = LOW[name] + (1-LOW[name])/(1+np.exp(-(f-130)/25)); m = 1 + (.5 if "dread" in name else 0)*np.exp(-(np.log2((f+1)/420)/1.1)**2); x = np.fft.irfft(np.fft.rfft(x, axis=0)*(s*m)[:, None], len(x), axis=0)
    x = even(x, .25); g = 1.0
    for _ in range(7):
        y = limit(x*g); d = TARGET[name]-loud(y); g *= 10**(d/20)
        if abs(d) < .15: break
    return y, 20*np.log10(g)
if __name__ == "__main__":
    for n in TARGET:
        x = load(f"{sys.argv[1]}/{n}.ogg"); y, g = level(x, n); out = f"{sys.argv[2]}/{n}.ogg"
        subprocess.run(["ffmpeg","-v","error","-y","-f","f32le","-ar",str(SR),"-ac",str(x.shape[1]),"-i","-","-c:a","libvorbis","-q:a","4.5",out],input=y.astype(np.float32).tobytes(),check=True)
        z = load(out); hit = np.mean(np.abs(x*10**(g/20)).max(1) > .8)*100
        print(f"{n:13s} 폰 {loud(x):6.1f}->{loud(z):6.1f} 전체 {loud(x,''):6.1f}->{loud(z,''):6.1f} 길이 {len(x)}->{len(z)} 피크 {np.abs(z).max():.2f} 눌린 비율 {hit:.1f}% 이음 {np.abs(x[0]-x[-1]).max():.2f}->{np.abs(z[0]-z[-1]).max():.2f}")
