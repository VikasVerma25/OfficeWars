# Synthesised ultimate sounds. Run from the project folder: python art_source/tools/sounds.py
import math,random,struct,wave
R=44100; random.seed(7)
def save(name,seconds,f,peak=.8):
    n=int(R*seconds); s=[f(i/R) for i in range(n)]
    m=max(map(abs,s)) or 1; fade=int(R*.01)
    s=[v/m*peak*min(1,i/fade,(n-i)/fade) for i,v in enumerate(s)]
    w=wave.open(f'assets/audio/{name}.wav','wb'); w.setnchannels(1); w.setsampwidth(2); w.setframerate(R)
    w.writeframes(b''.join(struct.pack('<h',int(v*32767)) for v in s)); w.close()
sin=lambda f,t: math.sin(2*math.pi*f*t)
square=lambda f,t: 1 if sin(f,t)>0 else -1
low=[0]
def rumble(k):
    low[0]+=(random.uniform(-1,1)-low[0])*k
    return low[0]
save('meter_full',.45,lambda t:(sin(880,t)+.6*sin(1320,t)*(t>.1)+.5*sin(1760,t)*(t>.2))*math.exp(-5*t),.45)
save('ult_start',.8,lambda t:(sin(70*t+520*t*t,1)*.6+square(110*t+260*t*t,1)*.2+rumble(.3)*t)*min(1,t*3),.75)
save('ult_beam',.35,lambda t:(square(140-120*t,t)*.35+square(211,t)*.2+rumble(.5)*1.4)*math.exp(-7*t),.7)
save('ult_stuck',.7,lambda t:square(196 if t<.3 else 147,t)*(.0 if .27<t<.32 else 1)*math.exp(-1.5*t),.3)
save('ult_end',1.6,lambda t:(sin(95*math.exp(-3*t)+32,t)*1.3+rumble(.12)*3)*math.exp(-2.6*t)+(sin(784,t)+sin(1175,t)+sin(1568,t))*.16*(t>.25)*math.exp(-3*(t-.25)),.9)
