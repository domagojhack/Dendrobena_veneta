import cv2,numpy as np,sys
fn=sys.argv[1]; y0=float(sys.argv[2]); ppu=float(sys.argv[3])
im=cv2.imread(fn,0); b=im<110
def runs(x,lo,hi):
    col=b[lo:hi, x]
    idx=np.where(col)[0]+lo
    if len(idx)==0: return []
    g=np.split(idx, np.where(np.diff(idx)>1)[0]+1)
    return [ (gg[0]+gg[-1])/2 for gg in g]
for spec in sys.argv[4:]:
    xt,side,lo,hi=spec.split(':'); xt=float(xt); lo=int(lo); hi=int(hi)
    s=-1 if side=='L' else 1
    xa=int(xt+s*35); xb=int(xt+s*20)
    ra=runs(xa,lo,hi); rb=runs(xb,lo,hi)
    print(xt, side, 'at',xa,[round((y0-r)/ppu,1) for r in ra],'at',xb,[round((y0-r)/ppu,1) for r in rb])
    if len(ra)==len(rb):
        ext=[ (r2 + (r2-r1)*(abs(xt-xb))/abs(xb-xa)) for r1,r2 in zip(ra,rb)]
        print('   extrapolated', [round((y0-e)/ppu,1) for e in ext])
