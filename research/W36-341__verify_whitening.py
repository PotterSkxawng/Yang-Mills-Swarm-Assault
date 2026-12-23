#!/usr/bin/env python3
"""earlier report audit: earlier report's Cholesky 'whitening_eig' uses the wrong congruence.

For B = L L^T, generalized eigenvalues of (A,B) are those of
    C_true = L^{-1} A L^{-T}
whereas analyze_mc.whitening_eig computes
    C_bug  = L^{-T} A L^{-1},
which is a different generalized problem and depends on basis ordering.
This script records analytic, residual, permutation and jitter checks.
"""
import sys, os, math, random
HERE=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import reanalyze as R
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)),'agents','earlier report'))
import analyze_mc as src

def qf(M,x):
    n=len(x)
    return sum(x[i]*sum(M[i][j]*x[j] for j in range(n)) for i in range(n))

def buggy_top_vec(A,B,rel=1e-9):
    n=len(A); L=R.chol_jitter(R.sym(B),rel)
    W=[[0.0]*n for _ in range(n)]
    for j in range(n):
        ej=[[1.0 if i==j else 0.0] for i in range(n)]
        col=R.chol_solve_forward(L,ej)
        for i in range(n): W[i][j]=col[i][0]
    C=R.sym(R.matmul(R.transpose(W),R.matmul(A,W)))
    ev,vecs,_=R.jacobi_eig(C)
    v=[vecs[i][0] for i in range(n)]
    x=[sum(W[i][j]*v[j] for j in range(n)) for i in range(n)]
    return ev[0],x

print("== 1. Analytic 2x2 counterexample ==")
A=[[2.0,0.0],[0.0,1.0]]; B=[[4.0,1.0],[1.0,2.0]]
true_ev=sorted([(4.0-math.sqrt(2.0))/7.0,(4.0+math.sqrt(2.0))/7.0],reverse=True)
_,bug_ev=src.whitening_eig(A,B,rel=1e-12)
cor_ev,x,sw=R.whitening_eig(A,B,rel=1e-12)
print(f"true generalized eigs        : {true_ev[0]:.10f} {true_ev[1]:.10f}")
print(f"earlier report whitening_eig (bug)   : {bug_ev[0]:.10f} {bug_ev[1]:.10f}")
print(f"corrected whitening_eig      : {cor_ev[0]:.10f} {cor_ev[1]:.10f}")
print(f"corrected top-vector residual: {abs(qf(A,x)/qf(B,x)-cor_ev[0]):.2e}")

SRC=os.path.join(os.path.dirname(os.path.dirname(HERE)),'agents','earlier report')
fn=os.path.join(SRC,'run_4x4_b0.5_L2_M300k_T.out')
res=R.analyze(fn)
QA=R.sym(res['QA']); Ep=R.sym(res['Eprime']); QB=R.sym(res['QB']); N=len(QA)
print("\n== 2. Actual file run_4x4_b0.5_L2_M300k_T.out ==")
_,bug_lam_list=src.whitening_eig(QA,Ep,rel=1e-9); bug_lam=bug_lam_list[0]
bl,bx=buggy_top_vec(QA,Ep,rel=1e-9)
print(f"earlier report reported CAmin, RB   : {src.whitening_eig(QA,Ep,rel=1e-9)[0]:.8f}, {src.whitening_eig(QB,Ep,rel=1e-9)[0]:.8f}")
print(f"corrected CAmin, RB         : {res['CAmin']:.8f}, {res['RB']:.8f}")
print(f"buggy top-vector Rayleigh   : {qf(QA,bx)/qf(Ep,bx):.8f}  (reported eigs {bl:.8f})")
xA=res['xA']
resid_corr=max(abs(sum(QA[i][j]*xA[j] for j in range(N))-res['CAmin']*sum(Ep[i][j]*xA[j] for j in range(N))) for i in range(N))
resid_bug=max(abs(sum(QA[i][j]*bx[j] for j in range(N))-bl*sum(Ep[i][j]*bx[j] for j in range(N))) for i in range(N))
print(f"max residual ||A x - lam B x||_inf: corrected={resid_corr:.3e}  buggy={resid_bug:.3e}")

print("\n== 3. Basis-permutation invariance ==")
random.seed(7)
for t in range(5):
    perm=list(range(N)); random.shuffle(perm)
    def permM(M): return [[M[perm[i]][perm[j]] for j in range(N)] for i in range(N)]
    Ap=permM(QA); Ep_=permM(Ep); Bp=permM(QB)
    evc,xc,_=R.whitening_eig(Ap,Ep_)
    _,evb=src.whitening_eig(Ap,Ep_,rel=1e-9)
    _,evbB=src.whitening_eig(Bp,Ep_,rel=1e-9)
    print(f"perm {t}: corrected CAmin={evc[0]:.8f}  buggy CAmin={evb[0]:.8f}  corrected RB={R.whitening_eig(Bp,Ep_)[0][0]:.8f}  buggy RB={evbB[0]:.8f}")

print("\n== 4. Jitter sensitivity (corrected) ==")
for rel in (1e-8,1e-9,1e-10,1e-11):
    r=R.analyze(fn,rel=rel,frontier=())
    print(f"rel={rel:g}: CAmin={r['CAmin']:.10f} RB={r['RB']:.10f}")

print("\n== 5. Near-threshold fibre spectrum cluster ==")
L=R.chol_jitter(Ep,1e-9)
X=R.chol_solve_forward(L,QA); C=R.chol_solve_forward(L,R.transpose(X)); ev,_,_=R.jacobi_eig(R.sym(C))
print("top 8 generalized eigenvalues of (Q_A, Q_f):", " ".join(f"{v:.8f}" for v in ev[:8]))
print(f"cluster spread lambda_1-lambda_8 = {ev[0]-ev[7]:.3e}")
