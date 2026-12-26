from PIL import Image
from cells import f
s=Image.open(f(6)).convert('RGB')
for i in range(6): s.crop((i%4*443+0,i//4*443,i%4*443+443,i//4*443+443)).save(f'cells/face_{i}.png')
