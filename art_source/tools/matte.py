import sys,os,time
from rembg import remove,new_session
from PIL import Image
m=sys.argv[1]; s=new_session(m); os.makedirs('m_'+m,exist_ok=True); t=time.time()
for n in sys.argv[2:]:
    im=Image.open(f'cells/{n}.png'); im=im.resize((im.width*2,im.height*2),Image.LANCZOS)
    remove(im,session=s,only_mask=True).resize(Image.open(f'cells/{n}.png').size,Image.LANCZOS).save(f'm_{m}/{n}.png')
print(m,round(time.time()-t,1),'s')
