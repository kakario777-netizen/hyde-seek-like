# 모든 인물 전신을 게임 속 크기로 같은 바닥선에 세워 비교하는 그림을 /tmp/lu*.png 로 만든다 (저장소 맨 위에서 실행)
import re,glob,os,sys
from PIL import Image,ImageDraw,ImageFont
src=open('scripts/main.gd').read(); i=src.index('func fig_scale'); body=src[i:src.index('\n## ',i)]
m=re.search(r'const FIG_SIZE := \{(.*?)\}',src,re.S); FIG_SIZE=eval('{'+m[1]+'}')
py=[]
for l in body.split('\n')[1:]:
    l=l.split('#')[0].rstrip() if '"' not in l.split('#')[0][-1:] else l
    py.append(l)
code='def fs(name):\n'+'\n'.join(py).replace('.begins_with(','.startswith(').replace('.ends_with(','.endswith(').replace(' and not ',' and not ').replace('FIG_SIZE.has(name)','name in FIG_SIZE').replace('\t','    ')
exec(code,globals())
def names():
    skip=('face_','token_')
    return [n for n in sorted(os.path.basename(f)[:-4] for f in glob.glob('assets/chars/*.png')) if not n.startswith(skip) and n!='rat']
F=ImageFont.truetype('/usr/share/fonts/opentype/noto/NotoSansCJK-Bold.ttc',15,index=1)
def disp(n,H=1040,W=760):
    im=Image.open(f'assets/chars/{n}.png').convert('RGBA'); w,h=im.size; s=min(W/w,H*fs(n)/h); bb=im.getchannel('A').point(lambda a:255 if a>40 else 0).getbbox(); return im.crop(bb),s,(bb[3]-bb[1])*s,(bb[2]-bb[0])*s
def sheet(L,out,k=0.42):
    rows=[L[a:a+9] for a in range(0,len(L),9)]; ch=int(1060*k)+22; c=Image.new('RGB',(9*222,ch*len(rows)),(214,205,190)); d=ImageDraw.Draw(c)
    for r,row in enumerate(rows):
        base=ch*(r+1)-4
        for y in range(0,1050,100): d.line([(0,base-y*k),(9999,base-y*k)],fill=(170,160,145) if y%500 else (150,60,60))
        for j,n in enumerate(row):
            im,s,h,w=disp(n); t=im.resize((max(1,int(w*k)),max(1,int(h*k)))); x=j*222+111-t.width//2; c.paste(t,(x,int(base-t.height)),t)
        for j,n in enumerate(row):
            _,s,h,w=disp(n); d.text((j*222+3,ch*r+2),f'{n[:20]} {fs(n)} {int(h)}',font=F,fill=(0,0,0))
    c.save(out)
if __name__=='__main__':
    N=names(); print(len(N)); 
    main=[n for n in N if not n.startswith('hero')]
    P=[main[a:a+27] for a in range(0,len(main),27)]
    for i,L in enumerate(P): sheet(L,f'/tmp/lu{i}.png')
    H=[n for n in N if n.startswith('hero')]; sheet(H,'/tmp/lu_h.png'); print(len(P),len(H))
