# Cut-out poses on one shared canvas: 230 px per metre, feet at (450, 590), facing right.
from PIL import Image,ImageFilter,ImageDraw
import numpy as np, os
OUT='C:/dev/OfficeWars/assets/characters/developer/'; os.makedirs(OUT,exist_ok=True)
LATE='C:/dev/OfficeWars/art_source/devin/cut/'; os.makedirs(LATE,exist_ok=True)
LATER={'loop','hotfix','ultimate','taunt'}  # Stage 2 moves: kept out of the download
CW,CH,AX,AY=900,640,450,590
# name: (cell, scale, flip, anchor x in cell, bottom offset px (raises airborne poses), use glow)
P={
'idle':('idle',1.0,1,190,0,0),'walk_a':('walk_a',1.0,1,190,0,0),'walk_b':('walk_b',1.0,1,150,0,0),
'crouch':('crouch',.98,1,190,0,0),'jump':('jump',1.0,1,120,25,0),'dash':('dash',1.0,1,220,20,0),
'block':('block',.98,1,190,0,0),'hurt':('hurt',1.0,1,170,0,0),
'light_hit':('light',.9,1,290,0,1),'heavy_wind':('heavy',.9,1,240,0,1),'heavy_hit':('heavy',.9,0,240,0,1),
'low_hit':('low',.9,1,390,0,1),'rising_hit':('rising',.86,1,215,12,1),'air_hit':('air',.95,1,225,40,1),
'throw_hit':('throw',.9,1,240,0,1),'special_hit':('special',.88,0,290,0,1),
'loop':('loop',.86,0,230,0,1),'hotfix':('hotfix',.88,0,290,0,1),'ultimate':('ultimate',.86,0,420,0,1),
'intro':('intro',.8,0,200,0,1),'taunt':('taunt',.8,0,215,0,1),'win':('win',.8,0,260,0,1),'down':('down',.82,1,400,0,1)}
SOLID={'win':[[(217,338),(247,245),(375,234),(347,332)],[(205,336),(350,330),(348,400),(325,440),(230,448),(212,400)],[(193,168),(207,180),(235,190),(255,170),(262,190),(285,238),(247,244),(222,308),(200,300),(215,260),(220,225),(205,190)],[(262,178),(290,196),(345,195),(350,232),(282,237)]],
'intro':[[(275,236),(300,165),(383,157),(355,237)]]}
WIPE={'heavy':[(466,170,488,465)],'low':[(0,0,60,190)],'loop':[(0,474,610,490)]}
def cut(n,glow):
    im=np.asarray(Image.open(f'cells/{n}.png').convert('RGB')).astype(float)
    a=np.asarray(Image.open(f'm_isnet-general-use/{n}.png').convert('L')).astype(float)/255
    a=np.clip((a-.2)/.7,0,1)
    if glow:
        bg=np.median(im[:12].reshape(-1,3),axis=0)
        d=(im-bg).max(axis=2); g=np.clip((d-55)/90,0,1)
        a=np.maximum(a,g)
    m=Image.fromarray((a*255).astype('uint8')); d=ImageDraw.Draw(m)
    for q in SOLID.get(n,[]): d.polygon(q,fill=255)
    for q in WIPE.get(n,[]): d.rectangle(q,fill=0)
    a=np.asarray(m)/255
    if n=='heavy': # paint out the brand mark on the laptop lid
        x0,y0,x1,y1=373,172,399,185
        for y in range(y0,y1): im[y,x0:x1]=np.linspace(im[y,x0-1],im[y,x1],x1-x0)
    return Image.fromarray(np.dstack([im,a*255]).astype('uint8'),'RGBA')
if __name__=='__main__':
    for n,(cell,s,fl,ax,up,glow) in P.items():
        c=cut(cell,glow); w=c.width
        al=np.asarray(c)[:,:,3]; rows=np.where((al>128).sum(axis=1)>8)[0]; bot=rows.max()+1
        if fl: c=c.transpose(Image.FLIP_LEFT_RIGHT); ax=w-ax
        c=c.resize((round(c.width*s),round(c.height*s)),Image.LANCZOS)
        K=Image.new('RGBA',(CW,CH)); K.paste(c,(round(AX-ax*s),round(AY-up-bot*s))); K.save((OUT if n not in LATER else LATE)+n+'.png')
    T=Image.new('RGB',(6*450,4*320),(120,90,130)); d=ImageDraw.Draw(T)
    for i,n in enumerate(P):
        k=Image.open((OUT if n not in LATER else LATE)+n+'.png').resize((450,320)); x,y=i%6*450,i//6*320
        T.paste(k,(x,y),k); d.text((x+6,y+4),n,fill='white'); d.rectangle((x+225-40,y+295-207,x+225+40,y+295),outline=(80,160,255)); d.line((x,y+295,x+449,y+295),fill=(200,200,90))
    T.save('poses.png')
    k=Image.open(OUT+'heavy_hit.png'); k.crop((580,250,760,370)).resize((900,600)).convert('RGB').save('logo.png')
    b=cut('bug',0); b=b.crop(b.getbbox()); b=b.transpose(Image.FLIP_LEFT_RIGHT); b.thumbnail((256,256),Image.LANCZOS); B=Image.new('RGBA',(256,256)); B.paste(b,((256-b.width)//2,256-b.height)); B.save(OUT+'known_issue.png')
    for i,m in enumerate(['neutral','smug','angry','hurt','shocked','triumphant']):
        c=cut('face_%d'%i,0).crop((55,10,385,340)).resize((160,160),Image.LANCZOS)
        g=Image.new('RGBA',(160,160),(34,92,104,255)); g.alpha_composite(c); g.convert('RGB').save(OUT+'face_%s.png'%m)
    M='C:/dev/OfficeWars/assets/characters/project_manager/'; os.makedirs(M,exist_ok=True)
    Image.open('C:/dev/OfficeWars/assets/art/title.jpg').crop((270,305,470,505)).resize((160,160),Image.LANCZOS).save(M+'face_neutral.png')
    F=Image.new('RGB',(160*8,160))
    for i,p in enumerate([OUT+'face_%s.png'%m for m in ['neutral','smug','angry','hurt','shocked','triumphant']]+[M+'face_neutral.png']): F.paste(Image.open(p).convert('RGB'),(160*i,0))
    b=Image.open(OUT+'known_issue.png').resize((160,160)); F.paste(b,(1120,0),b); F.save('faces.png')
