import cv2, numpy as np, csv
im=cv2.imread('/home/claude/digitise/monroy2007_fig1.png',0)
b=(im<120)
xt=[149.5,213,277,340,405.5,468.5,532,595,658,721.5,785.5,849.5,914,977.5,1041.5,1105,1168.5]
y0=605.5; dy=64.0
days=list(range(0,226,15))
out=[]
for i,d in enumerate(days):
    xc=int(round((xt[i]+xt[i+1])/2))
    col=b[:603, xc-2:xc+3].sum(1)>=3
    idx=np.where(col)[0]
    # group contiguous
    groups=np.split(idx, np.where(np.diff(idx)>1)[0]+1) if len(idx) else []
    groups=[g for g in groups if len(g)>=3]
    print(d,xc,[(g[0],g[-1]) for g in groups])
    out.append((d,xc,groups))
