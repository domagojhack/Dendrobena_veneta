import pdfplumber, collections, csv
pdf=pdfplumber.open('/home/claude/drivepdf/Jager2006.pdf'); p=pdf.pages[3]; H=p.height
cs=[c for c in p.curves if c['top']>H*0.65 and 2.9<(c['x1']-c['x0'])<3.6]
y0=692.45; y60=552.2
rows=[]
for panel,x0,dens in (('L',128.07,5),('R',319.77,10)):
    g=collections.defaultdict(list)
    for c in cs:
        xc=(c['x0']+c['x1'])/2; yc=(c['top']+c['bottom'])/2
        if (xc<315)!=(panel=='L'): continue
        t=(xc-x0)/173.48*200; n=(y0-yc)/(y0-y60)*60
        g[round(t/5)*5].append(n)
    for t in sorted(g):
        v=sorted(g[t]); u=[]
        for a in v:
            if not u or abs(a-u[-1])>0.3: u.append(a)
        u=[max(0.0,round(a-0.1,1)) if a<0.3 else round(a,1) for a in u]  # baseline circles sit 0.01-0.15 above 0
        if dens==10 and t>=180: n25,n15=None,u[0]
        elif len(u)==1: n25=n15=u[0]
        else: n25,n15=u[-1],u[0]
        rows.append((dens,t,n25,n15))
with open('/home/claude/digitise/jager2006_fig2.csv','w') as f:
    w=csv.writer(f); w.writerow(['density_worms_per_container','t_d','N_25C','N_15C']); w.writerows(rows)
for r in rows: print(r)
