#!/usr/bin/env python3
"""earlier report independent pure-stdlib reanalysis of earlier report H2_EXTREMIZER raw runs.

Reads the raw Gram-output files produced by the working archive
(read-only) and recomputes the finite-basis Schur constants plus threshold-coupling
diagnostics.  No external packages.
"""
import sys, os, math, csv

# ---------- dense symmetric linear algebra (stdlib only) ----------
def sym(A):
    n=len(A)
    return [[0.5*(A[i][j]+A[j][i]) for j in range(n)] for i in range(n)]

def jacobi_eig(A, tol=1e-12, max_sweeps=40):
    n=len(A); a=[row[:] for row in A]
    v=[[1.0 if i==j else 0.0 for j in range(n)] for i in range(n)]
    scale=max(1.0, max(abs(a[i][i]) for i in range(n)))
    sweeps=0
    for sw in range(max_sweeps):
        mx=0.0
        for p in range(n):
            ap=a[p]
            for q in range(p+1,n):
                if abs(ap[q])>mx: mx=abs(ap[q])
        if mx<tol*scale: break
        sweeps=sw+1
        for p in range(n-1):
            ap=a[p]
            for q in range(p+1,n):
                apq=ap[q]
                if abs(apq)<1e-16*scale: continue
                app=ap[p]; aq=a[q]; aqq=aq[q]
                tau=(aqq-app)/(2.0*apq)
                t=(1.0 if tau>=0 else -1.0)/(abs(tau)+math.sqrt(1.0+tau*tau))
                c=1.0/math.sqrt(1.0+t*t); s=t*c
                for k in range(n):
                    if k!=p and k!=q:
                        akp=a[k][p]; akq=a[k][q]
                        a[k][p]=c*akp-s*akq; a[p][k]=a[k][p]
                        a[k][q]=s*akp+c*akq; a[q][k]=a[k][q]
                ap[p]=app-t*apq; a[q][q]=aqq+t*apq; ap[q]=0.0; a[q][p]=0.0
                for k in range(n):
                    vkp=v[k][p]; vkq=v[k][q]
                    v[k][p]=c*vkp-s*vkq; v[k][q]=s*vkp+c*vkq
    vals=[a[i][i] for i in range(n)]
    order=sorted(range(n), key=lambda i:-vals[i])
    return [vals[i] for i in order], [[v[r][i] for i in order] for r in range(n)], sweeps

def chol_jitter(A, rel=1e-10):
    n=len(A); diagmax=max(1e-30, max(abs(A[i][i]) for i in range(n)))
    for tries in range(14):
        eps=rel*diagmax*(10.0**tries if tries else 1.0)
        L=[[0.0]*n for _ in range(n)]; ok=True
        for i in range(n):
            Li=L[i]; Ai=A[i]
            for j in range(i+1):
                s=Ai[j]+(eps if i==j else 0.0)
                Lj=L[j]
                for k in range(j): s-=Li[k]*Lj[k]
                if i==j:
                    if s<=0: ok=False; break
                    Li[i]=math.sqrt(s)
                else:
                    Li[j]=s/Lj[j]
            if not ok: break
        if ok: return L
    return None

def chol_solve(L,B):
    # solve L L^T X = B ; B n x m
    n=len(L); m=len(B[0])
    Y=[[0.0]*m for _ in range(n)]
    for i in range(n):
        Li=L[i]; Yi=Y[i]
        for j in range(m):
            s=B[i][j]
            for k in range(i): s-=Li[k]*Y[k][j]
            Yi[j]=s/Li[i]
    X=[[0.0]*m for _ in range(n)]
    for i in range(n-1,-1,-1):
        Li=L[i]; Xi=X[i]
        for j in range(m):
            s=Y[i][j]
            for k in range(i+1,n): s-=L[k][i]*X[k][j]
            Xi[j]=s/Li[i]
    return X

def chol_solve_forward(L,B):
    # solve L X = B ; B n x m
    n=len(L); m=len(B[0]); Y=[[0.0]*m for _ in range(n)]
    for i in range(n):
        Li=L[i]; Yi=Y[i]
        for j in range(m):
            s=B[i][j]
            for k in range(i): s-=Li[k]*Y[k][j]
            Yi[j]=s/Li[i]
    return Y

def matmul(A,B):
    n=len(A); k=len(B); m=len(B[0])
    C=[[0.0]*m for _ in range(n)]
    for i in range(n):
        Ai=A[i]; Ci=C[i]
        for t in range(k):
            a=Ai[t]
            if a==0.0: continue
            Bt=B[t]
            for j in range(m): Ci[j]+=a*Bt[j]
    return C

def transpose(A): return [list(x) for x in zip(*A)]

def proj_matrix(G, cols, rel=1e-10):
    n=len(G)
    if not cols: return [[0.0]*n for _ in range(n)]
    sub=sym([[G[i][j] for j in cols] for i in cols])
    L=chol_jitter(sub,rel=rel)
    GCrows=[[G[c][j] for j in range(n)] for c in cols]
    if L is not None:
        invGC=chol_solve(L,GCrows)
    else:
        vals,vecs,_=jacobi_eig(sub); mx=max(1.0,max(abs(x) for x in vals)); r=len(cols)
        inv=[[0.0]*r for _ in range(r)]
        for k,lam in enumerate(vals):
            if lam>1e-8*mx:
                s=1.0/lam
                for i in range(r):
                    vi=vecs[i][k]*s
                    for j in range(r): inv[i][j]+=vi*vecs[j][k]
        invGC=[[sum(inv[a][b]*GCrows[b][j] for b in range(r)) for j in range(n)] for a in range(r)]
    P=[[0.0]*n for _ in range(n)]
    for i in range(n):
        Gi=G[i]
        for j in range(i,n):
            s=0.0
            for a,c in enumerate(cols): s+=Gi[c]*invGC[a][j]
            P[i][j]=s; P[j][i]=s
    return P

def chol_solve_upper_transpose(L, y):
    # solve L^T x = y
    n=len(L); x=[0.0]*n
    for i in range(n-1,-1,-1):
        s=y[i]
        for k in range(i+1,n): s-=L[k][i]*x[k]
        x[i]=s/L[i][i]
    return x

def whitening_eig(A,B,rel=1e-10):
    # top generalized eigenvalue/eigenvector of (A,B): A x = lam B x
    # B = L L^T; C = L^{-1} A L^{-T}; eigen y of C; x = L^{-T} y.
    n=len(A); L=chol_jitter(sym(B),rel=rel)
    if L is None: raise RuntimeError('B not PSD')
    X=chol_solve_forward(L,A)             # L^{-1} A
    C=chol_solve_forward(L,transpose(X))  # L^{-1} A L^{-T}, symmetric
    ev,vecs,sw=jacobi_eig(sym(C))
    y=[vecs[i][0] for i in range(n)]
    x=chol_solve_upper_transpose(L,y)
    return ev, x, sw

# ---------- parse earlier report output ----------
def parse(path):
    with open(path) as f: lines=[ln.strip() for ln in f if ln.strip()]
    parts=lines[0].split(); info={}
    for p in parts:
        if '=' in p:
            k,v=p.split('=',1); info[k]=v
    D=dict(Lx=int(info['Lx']), Lt=int(info['Lt']), beta=float(info['beta']),
           nmeas=int(info['nmeas']), nloops=int(info['nloops']), level=int(info['level']),
           rects=int(info['rects']), gap=int(info['gap']))
    p2=lines[1].split(); d2={}
    for p in p2:
        if '=' in p:
            k,v=p.split('=',1); d2[k]=v
    D.update(E=int(d2['E']), Ec=int(d2['Ec']), Lxc=int(d2['Lxc']), Ltc=int(d2['Ltc']))
    N=int(lines[2].lstrip('# ').split()[1]); D['N']=N
    funcs=[]; idx=3
    for i in range(N):
        s=lines[idx].split(); idx+=1
        funcs.append(dict(nl=int(s[2]),coarse=int(s[3]),fmask=int(s[4]),cmask=int(s[5]),
                          li0=int(s[6]),mode0=int(s[7]),li1=int(s[8]),mode1=int(s[9]),len0=int(s[10])))
    G=[]
    for i in range(N):
        G.append([float(x) for x in lines[idx].split()]); idx+=1
    D['funcs']=funcs; D['G']=G
    return D

def build_masks(Lx,Lt,Lxc,Ltc):
    cube=[]; ccube=[]
    for t in range(Lt):
        for x in range(Lx):
            m=0
            for dt in (0,1):
                for dx in (0,1):
                    xx=(x+dx)%Lx; tt=(t+dt)%Lt
                    m |= 1<<(xx+tt*Lx); m |= 1<<(Lx*Lt+xx+tt*Lx)
            cube.append(m)
    for ct in range(Ltc):
        for cx in range(Lxc):
            m=0; m|=1<<(cx+ct*Lxc); m|=1<<(Lxc*Ltc+cx+ct*Lxc)
            ccube.append(m)
    return cube,ccube

def analyze(path, rel=1e-9, frontier=(1.02,1.10,2.0)):
    D=parse(path); Lx,Lt,E,Ec,Lxc,Ltc,N=D['Lx'],D['Lt'],D['E'],D['Ec'],D['Lxc'],D['Ltc'],D['N']
    G=sym(D['G']); funcs=D['funcs']
    fine_cubes,coarse_cubes=build_masks(Lx,Lt,Lxc,Ltc)
    Eprime=[row[:] for row in G]
    invn=1.0/len(fine_cubes)
    for m in fine_cubes:
        cols=[i for i,f in enumerate(funcs) if (f['fmask'] & m)==0]
        P=proj_matrix(G,cols,rel=rel)
        for i in range(N):
            Ei=Eprime[i]; Pi=P[i]
            for j in range(N): Ei[j]-=Pi[j]*invn
    Ccols=[i for i,f in enumerate(funcs) if f['coarse']==1 and G[i][i]>1e-13]
    Pi_c=proj_matrix(G,Ccols,rel=rel)
    QA=[[G[i][j]-Pi_c[i][j] for j in range(N)] for i in range(N)]
    nc=len(Ccols)
    Gcc=sym([[G[i][j] for j in Ccols] for i in Ccols])
    Mc=[row[:] for row in Gcc]
    for m in coarse_cubes:
        local=[a for a,i in enumerate(Ccols) if (funcs[i]['cmask'] & m)==0]
        Pc=proj_matrix(Gcc,local,rel=rel)
        for a in range(nc):
            Ma=Mc[a]; Pa=Pc[a]
            for b in range(nc): Ma[b]-=Pa[b]/len(coarse_cubes)
    Lc=chol_jitter(Gcc,rel=rel)
    GC=[[G[Ccols[a]][j] for j in range(N)] for a in range(nc)]
    X=chol_solve(Lc,GC)       # Gcc^{-1} GC
    MX=matmul(Mc,X)
    QB=sym(matmul(transpose(X),MX))
    Eprime=sym(Eprime); QA=sym(QA)
    evA,xA,swA=whitening_eig(QA,Eprime,rel=rel)
    CAmin=evA[0]
    evB,xB,swB=whitening_eig(QB,Eprime,rel=rel)
    RB=evB[0]
    # quadratic-form diagnostics of the threshold C_A eigenvector
    def qform(M,x):
        Mx=[sum(M[i][j]*x[j] for j in range(N)) for i in range(N)]
        return sum(x[i]*Mx[i] for i in range(N))
    nE=qform(Eprime,xA); nG=qform(G,xA); nQA=qform(QA,xA); nQB=qform(QB,xA)
    # squared coarse-subspace projection norm of xA = xA^T Pi_c xA = nG - nQA
    coarse_proj_frac=(nG-nQA)/nG if nG>0 else 0.0
    # frontier values
    fr={}
    for fac in frontier:
        ca=CAmin*fac
        Bmat=sym([[Eprime[i][j]-QA[i][j]/ca for j in range(N)] for i in range(N)])
        Le=chol_jitter(Bmat,rel=1e-9)
        if Le is None:
            fr[fac]=float('inf')
        else:
            ev,_,_=whitening_eig(QB,Bmat,rel=rel)
            fr[fac]=ev[0] if ev[-1]>-1e-5 else float('inf')
    res=dict(D=D, CAmin=CAmin, RB=RB, rel=rel,
             lamA_check=nQA/nE, lamB_check=nQB/nE,
             coarse_proj_frac=coarse_proj_frac,
             qB_over_G=nQB/nG if nG>0 else 0.0,
             frontier=fr, sweeps=(swA,swB), xA=xA, xB=xB, Eprime=Eprime, QA=QA, QB=QB, G=G)
    return res

def main():
    if len(sys.argv)<3:
        print("usage: reanalyze.py OUT.csv file1.out [file2.out ...]"); sys.exit(1)
    outcsv=sys.argv[1]; files=sys.argv[2:]
    fields=['file','Lx','Lt','beta','nfuncs','level','rects','gap','nmeas','CAmin','RB',
            'CB_1p02','CB_1p10','CB_2p00','lamA_check','lamB_check','coarse_proj_frac',
            'qB_over_G','sweepsA','sweepsB']
    rows=[]
    for p in files:
        if os.path.getsize(p)==0:
            print(f"SKIP empty: {p}"); continue
        r=analyze(p)
        D=r['D']; fr=r['frontier']
        row=dict(file=os.path.basename(p),Lx=D['Lx'],Lt=D['Lt'],beta=D['beta'],nfuncs=D['N'],
                 level=D['level'],rects=D['rects'],gap=D['gap'],nmeas=D['nmeas'],
                 CAmin=r['CAmin'],RB=r['RB'],
                 CB_1p02=fr[1.02],CB_1p10=fr[1.10],CB_2p00=fr[2.0],
                 lamA_check=r['lamA_check'],lamB_check=r['lamB_check'],
                 coarse_proj_frac=r['coarse_proj_frac'],qB_over_G=r['qB_over_G'],
                 sweepsA=r['sweeps'][0],sweepsB=r['sweeps'][1])
        rows.append(row)
        print(f"{row['file']:<46s} CAmin={row['CAmin']:.8f} RB={row['RB']:.8f} "
              f"CB+2%={row['CB_1p02']:.8f} CB+10%={row['CB_1p10']:.8f} CBx2={row['CB_2p00']:.8f} "
              f"fcoarse={row['coarse_proj_frac']:.2e} qB/G={row['qB_over_G']:.2e} "
              f"chkA={row['lamA_check']:.6f} sweeps={row['sweepsA']},{row['sweepsB']}", flush=True)
    with open(outcsv,'w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for row in rows: w.writerow(row)

if __name__=='__main__':
    main()
