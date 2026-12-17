import cv2,numpy as np,sys
fn=sys.argv[1]; xs=[float(v) for v in sys.argv[2].split(',')]; y0=float(sys.argv[3]); ppu=float(sys.argv[4])
im=cv2.imread(fn,0); b=im<110
for x in xs:
    xc=int(round(x))
    col=b[300:1141, xc-3:xc+4].sum(1)>=4
    idx=np.where(col)[0]+300
    if len(idx)==0: print(x,'none'); continue
    groups=np.split(idx, np.where(np.diff(idx)>1)[0]+1)
    print(x, [(int(g[0]),int(g[-1]), round((y0-(g[0]+g[-1])/2)/ppu,1)) for g in groups])
