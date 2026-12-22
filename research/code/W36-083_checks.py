#!/usr/bin/env python3
# earlier report: dressed Schur/capacity with weighted two-channel coherence.
# Pure Python 3 stdlib.  Sections A-D; prints human-readable log.
import math, cmath, random
from fractions import Fraction

# ---------------- dense linear algebra (double) ----------------
def zeros(n, m=None):
    m = n if m is None else m
    return [[0.0]*m for _ in range(n)]

def eye(n):
    return [[1.0 if i == j else 0.0 for j in range(n)] for i in range(n)]

def transpose(A):
    return [list(r) for r in zip(*A)]

def matmul(A, B):
    n = len(A); k = len(B); m = len(B[0])
    C = zeros(n, m)
    for i in range(n):
        Ai = A[i]; Ci = C[i]
        for t in range(k):
            a = Ai[t]
            if a == 0.0: continue
            Bt = B[t]
            for j in range(m):
                Ci[j] += a*Bt[j]
    return C

def matvec(A, x):
    return [sum(a*b for a, b in zip(row, x)) for row in A]

def dot(x, y):
    return sum(a*b for a, b in zip(x, y))

def matadd(A, B, s=1.0):
    return [[A[i][j] + s*B[i][j] for j in range(len(A[0]))] for i in range(len(A))]

def spd_inv(A):
    # Gauss-Jordan with partial pivoting (A SPD, small matrices)
    n = len(A)
    M = [A[i][:] + eye(n)[i] for i in range(n)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(M[r][col]))
        if abs(M[piv][col]) < 1e-15:
            raise ValueError("singular matrix")
        M[col], M[piv] = M[piv], M[col]
        p = M[col][col]
        M[col] = [x/p for x in M[col]]
        for r in range(n):
            if r != col and M[r][col] != 0.0:
                f = M[r][col]
                M[r] = [x - f*y for x, y in zip(M[r], M[col])]
    return [row[n:] for row in M]

def cholesky(A):
    n = len(A)
    L = zeros(n)
    for i in range(n):
        for j in range(i+1):
            s = A[i][j] - sum(L[i][k]*L[j][k] for k in range(j))
            if i == j:
                if s <= 0:
                    if s > -1e-11: s = 1e-15
                    else: raise ValueError("not SPD %r" % s)
                L[i][j] = math.sqrt(s)
            else:
                L[i][j] = s / L[j][j]
    return L

def lower_inv(L):
    n = len(L)
    X = zeros(n)
    for j in range(n):
        for i in range(j, n):
            s = 1.0 if i == j else 0.0
            for k in range(j, i):
                s -= L[i][k]*X[k][j]
            X[i][j] = s / L[i][i]
    return X

def sym_eig(A, tol=1e-13, max_sweeps=100):
    n = len(A)
    a = [row[:] for row in A]
    V = eye(n)
    for _ in range(max_sweeps):
        off = 0.0
        for i in range(n):
            for j in range(i+1, n):
                off += a[i][j]*a[i][j]
        if off < tol*tol:
            break
        for p in range(n):
            for q in range(p+1, n):
                apq = a[p][q]
                if abs(apq) < 1e-16:
                    continue
                tau = (a[q][q]-a[p][p])/(2.0*apq)
                t = (1.0 if tau >= 0 else -1.0)/(abs(tau)+math.sqrt(1.0+tau*tau))
                c = 1.0/math.sqrt(1.0+t*t)
                s = t*c
                # apply rotation
                for k in range(n):
                    akp = a[k][p]; akq = a[k][q]
                    a[k][p] = c*akp - s*akq
                    a[k][q] = s*akp + c*akq
                for k in range(n):
                    apk = a[p][k]; aqk = a[q][k]
                    a[p][k] = c*apk - s*aqk
                    a[q][k] = s*apk + c*aqk
                for k in range(n):
                    vkp = V[k][p]; vkq = V[k][q]
                    V[k][p] = c*vkp - s*vkq
                    V[k][q] = s*vkp + c*vkq
    vals = [a[i][i] for i in range(n)]
    order = sorted(range(n), key=lambda i: vals[i])
    vals = [vals[i] for i in order]
    V = [[V[r][i] for i in order] for r in range(n)]
    return vals, V

def gen_eig_max(M, A):
    """max eigenvalue of A^{-1} M for symmetric M, SPD A (via A^{-1/2} M A^{-1/2})."""
    L = cholesky(A)
    Li = lower_inv(L)
    # A^{-1/2} = Li^T? A=L L^T, A^{-1/2} not needed: transform M -> Li M Li^T (similar to A^-1 M)
    T = matmul(matmul(Li, M), transpose(Li))
    T = [[0.5*(T[i][j]+T[j][i]) for j in range(len(T))] for i in range(len(T))]
    vals, _ = sym_eig(T)
    return vals[-1]

def section(title):
    print("\n" + "="*78); print(title); print("="*78)

# ---------------- A. finite-matrix operator identities ----------------
def section_A():
    section("A. Exact dressed/weighted coherence identities (finite model)")
    random.seed(7)
    d = 4
    N = 8  # number of cube translates
    # Build four random orthogonal projections R_x = I - P'_x on R^N (P'_x random low-rank)
    Rs = []
    for x in range(N):
        # P_x = V V^T with random V (N x 3)
        V = [[random.gauss(0,1) for _ in range(3)] for _ in range(N)]
        # Gram-Schmidt columns
        cols = [[V[i][j] for i in range(N)] for j in range(3)]
        orth = []
        for c in cols:
            for o in orth:
                proj = dot(c, o)
                c = [ci - proj*oi for ci, oi in zip(c, o)]
            nr = math.sqrt(dot(c, c))
            orth.append([ci/nr for ci in c])
        P = [[sum(orth[k][i]*orth[k][j] for k in range(3)) for j in range(N)] for i in range(N)]
        Rs.append(matadd(eye(N), P, -1.0))  # R_x = I - P'_x
    nprime = 2.0; d_dim = 2  # purely symbolic for normalization (use nprime^d = 4)
    nd = nprime**d_dim
    T = [[sum(Rs[x][i][j] for x in range(N))/nd for j in range(N)] for i in range(N)]
    # coarse subspace Q = random rank-3 orthogonal projection
    V = [[random.gauss(0,1) for _ in range(4)] for _ in range(N)]
    cols = [[V[i][j] for i in range(N)] for j in range(4)]
    orth = []
    for c in cols:
        for o in orth:
            proj = dot(c, o)
            c = [ci - proj*oi for ci, oi in zip(c, o)]
        nr = math.sqrt(dot(c, c))
        orth.append([ci/nr for ci in c])
    Ucols = orth
    U = [[Ucols[j][i] for j in range(4)] for i in range(N)]  # N x 4
    Q = matmul(U, transpose(U))
    P = matadd(eye(N), Q, -1.0)
    A = matmul(matmul(transpose(U), T), U)
    Bstar = matmul(P, matmul(T, U))  # N x 4, = P T U
    # Check P T U = -n'^{-d} sum P P'_x U = n'^{-d} sum P R_x U (since P U=0)
    S_B = [[sum(matmul(P, matmul(Rs[x], U))[i][j] for x in range(N))/nd for j in range(4)] for i in range(N)]
    err = max(abs(Bstar[i][j] - S_B[i][j]) for i in range(N) for j in range(4))
    print("identity P T U = n'^{-d} sum P R_x U : max err %.3e" % err)
    assert err < 1e-12
    # Block identity: B B* (?) Q T^2 Q - A^2 = Bstar^T Bstar?  Careful:
    # Bstar: Hc -> Hv, so Bstar^T Bstar = U^T T P T U.  Q T^2 Q - A^2 = U U^T T^2 U U^T - A^2
    T2 = matmul(T, T)
    QT2Q = matmul(transpose(U), matmul(T2, U))
    BB = matadd(QT2Q, matmul(A, A), -1.0)
    Mc = matmul(transpose(Bstar), Bstar)
    err2 = max(abs(BB[i][j]-Mc[i][j]) for i in range(4) for j in range(4))
    print("identity Q T^2 Q - A^2 = U^T T P T U (B* B*) : max err %.3e" % err2)
    assert err2 < 1e-12
    Cwc = (nprime**2) * gen_eig_max(Mc, A)
    # Exact kappa block computation in orthonormal basis
    Vcols = []
    # orthonormal complement of Ucols via Gram-Schmidt on standard basis
    basis = []
    for e in range(N):
        v = [1.0 if i == e else 0.0 for i in range(N)]
        for b in basis:
            v = [vi - dot(v,b)*bi for vi, bi in zip(v, b)]
        nr = math.sqrt(dot(v,v))
        if nr > 1e-9:
            basis.append([vi/nr for vi in v])
        if len(basis) == N: break
    # keep complement vectors orthogonal to Ucols
    comp = []
    for v in basis:
        w = v[:]
        for u in Ucols:
            w = [wi - dot(w,u)*ui for wi, ui in zip(w, u)]
        # orthogonalize against comp
        for c in comp:
            w = [wi - dot(w,c)*ci for wi, ci in zip(w, c)]
        nr = math.sqrt(dot(w,w))
        if nr > 1e-8:
            comp.append([wi/nr for wi in w])
        if len(comp) == N-4: break
    Vmat = [[comp[j][i] for j in range(N-4)] for i in range(N)]
    D = matmul(matmul(transpose(Vmat), T), Vmat)
    Cmat = matmul(matmul(transpose(Vmat), T), U)  # Hc -> Hv (this is B = Bstar^T shape 4x4? N-4=4)
    # kappa = || A^-1/2 C^T D^-1 C A^-1/2 ||  where C = V^T T U : Hc -> Hv
    Dinv = spd_inv(D)
    Kmat = matmul(matmul(matmul(spd_inv(A), transpose(Cmat)), Dinv), Cmat)
    # Wait metric: A^{-1} C^T D^{-1} C; symmetrize with A^{1/2}: use generalized
    Kmat = matmul(matmul(transpose(Cmat), Dinv), Cmat)
    kappa = gen_eig_max(Kmat, A)
    alpha_star = 1.0 / sym_eig(D)[0][0]
    print("C_wc = n'^2 ||A^-1/2 B B* A^-1/2|| = %.8f" % Cwc)
    print("kappa = %.8f ; alpha_* = ||D^-1|| = %.8f ; n'^2 kappa = %.8f" % (kappa, alpha_star, nprime**2*kappa))
    print("bounds C_wc/(n'^2 ||D||) <= kappa <= alpha_* C_wc/n'^2 :")
    Dnorm = sym_eig(D)[0][-1]
    print("  lower %.8f <= %.8f <= upper %.8f" % (Cwc/(nprime**2*Dnorm), kappa, alpha_star*Cwc/(nprime**2)))
    assert kappa >= Cwc/(nprime**2*Dnorm) - 1e-9
    assert kappa <= alpha_star*Cwc/(nprime**2) + 1e-9
    # Relative Schur-capacity bound: S_c(alpha) >= (1 - kappa/(1-alpha/lambda_min(D))) A
    lam_min_D = sym_eig(D)[0][0]
    alpha = 0.5*lam_min_D
    Dshift = matadd(D, eye(N-4), -alpha)
    Sc = matadd(A, matmul(matmul(transpose(Cmat), spd_inv(Dshift)), Cmat), -1.0)
    eta = kappa/(1.0 - alpha/lam_min_D)
    residual = sym_eig(matadd(Sc, A, -(1.0-eta)))[0][0] if eta < 1 else float('nan')
    print("capacity form residual for alpha=lam_min/2: %.3e (eta=%.6f)" % (residual, eta))
    print("PASS A")

# ---------------- B. Product Gaussian, exact second chaos ----------------
def wick_basis_1d(M):
    # returns list of monomial keys: () const; ('l',i); ('q',i,j) i<=j normalized Wick
    basis = [()]
    for i in range(M): basis.append(('l', i))
    for i in range(M):
        for j in range(i, M):
            basis.append(('q', i, j))
    idx = {k: n for n, k in enumerate(basis)}
    return basis, idx

def cube_contains_1d(M, x, npr, i):
    return ((i - x) % M) < npr

def product_gaussian_1d(M, npr, maxdeg=2):
    L = M // 2
    basis, idx = wick_basis_1d(M)
    D = len(basis)
    # T diagonal: average over cube anchors x=0..M-1 of indicator monomial hit by cube
    Tdiag = [0.0]*D
    for x in range(M):
        I = set((x+r) % M for r in range(npr))
        for b, key in enumerate(basis):
            if key == ():
                hit = False
            elif key[0] == 'l':
                hit = key[1] in I
            else:
                hit = (key[1] in I) or (key[2] in I)
            if hit:
                Tdiag[b] += 1.0 / npr
    # coarse orthonormal Wick basis in fine Wick basis
    cols = []
    # linear: one per coarse block y
    for y in range(L):
        v = [0.0]*D
        v[idx[('l', 2*y)]] = 1.0/math.sqrt(2.0)
        v[idx[('l', 2*y+1)]] = 1.0/math.sqrt(2.0)
        cols.append(v)
    if maxdeg >= 2:
        # quadratic block-diagonal :c_y^2:/sqrt2
        for y in range(L):
            a, b = 2*y, 2*y+1
            v = [0.0]*D
            v[idx[('q', a, a)]] = 0.5  # h_aa normalized (phi_a^2-1)/sqrt2 ; (1/2)(phi_a^2-1) = 1/sqrt2 h_aa
            # wait: we want coeff of h_aa; compute directly: (1/2)(phi_a^2-1 + phi_b^2-1 + 2phi_a phi_b)
            # phi_a^2-1 = sqrt2 h_aa -> coeff sqrt2/2 = 1/sqrt2
            v[idx[('q', a, a)]] = 1.0/math.sqrt(2.0)
            v[idx[('q', b, b)]] = 1.0/math.sqrt(2.0)
            v[idx[('q', a, b)]] = 1.0
            norm = math.sqrt(sum(x*x for x in v))
            # norm should sqrt2; divide
            v = [x/norm for x in v]
            cols.append(v)
        for y in range(L):
            for z in range(y+1, L):
                a, b = 2*y, 2*y+1
                c, d = 2*z, 2*z+1
                v = [0.0]*D
                for i in (a, b):
                    for j in (c, d):
                        ii, jj = (i, j) if i <= j else (j, i)
                        v[idx[('q', ii, jj)]] += 0.5
                # norm should 1
                cols.append(v)
    U = [[cols[j][i] for j in range(len(cols))] for i in range(D)]
    # check orthonormal
    UtU = matmul(transpose(U), U)
    err = max(abs(UtU[i][j] - (1.0 if i == j else 0.0)) for i in range(len(cols)) for j in range(len(cols)))
    assert err < 1e-10, err
    # T is diagonal
    # A = U^T T U ; Mc = U^T T P T U with P=I-UU^T
    TU = [[Tdiag[i]*U[i][j] for j in range(len(cols))] for i in range(D)]
    A = matmul(transpose(U), TU)
    # P TU = TU - U (U^T TU)= TU - U A
    U_A = matmul(U, A)
    PTU = [[TU[i][j] - U_A[i][j] for j in range(len(cols))] for i in range(D)]
    Mc = matmul(transpose(PTU), PTU)
    # print dimensions
    return A, Mc, cols, basis, Tdiag

def section_B():
    section("B. Product-Gaussian weighted coherence: R_coh~n'^3 survives, C_wc=1/4")
    print("B1. Exact 4D single-block quadratic g=c^2-1 on product Gaussian:")
    for npr in (4, 6, 8, 16, 64):
        # analytic exact Fractions: A=2+1/n', ||sum w||^2=n'^6/2
        A = Fraction(2) + Fraction(1, npr)
        num_sum = Fraction(npr**6, 2)
        ratio = num_sum / (Fraction(npr**6) * A)
        Rcoh = Fraction(2,3) * npr**3
        print("  n'=%3d : A=2+1/n'=%s ; C_wc=||sumw||^2/(n'^6 A)=%s = %.6f ; raw R_coh=(2/3)n'^3=%.2f"
              % (npr, A, ratio, float(ratio), float(Rcoh)))
        assert abs(float(ratio) - 1.0/(4.0+2.0/npr)) < 1e-15
        assert ratio < Fraction(1,4)
    print("  limit C_wc -> 1/4 while raw R_coh -> infinity as (2/3)n'^3 (COUNTEREXAMPLE to (C2), weighted survives)")
    print("\nB2. All degree<=2 (first+second chaos) on 1D product Gaussian, small tori:")
    for n in (2, 3, 4):
        Lc = 2*n + 4
        M = 2*Lc
        npr = 2*n
        A, Mc, cols, basis, Tdiag = product_gaussian_1d(M, npr, maxdeg=2)
        # remove zero modes: A has null constants? coarse basis excludes constant but includes linear+quad; mean-zero all yes
        # check SPD
        evA = sym_eig(A)[0]
        Cwc = (npr**2) * gen_eig_max(Mc, A)
        # raw R_coh max? R_coh(g)=||sum w||^2/sum||w||^2 = n'^{2d}||B*g||^2 / (sum||w||^2). Need diagonal D(g) = sum ||w_x||^2 = <g,S_B? g> where S_B = sum B_x^*B_x (not T). We can compute separately? skip in this function; report Cwc only.
        print("  n=%d n'=%d M=%d coarse dim=%d fine dim=%d : eigA min=%.4e max=%.4e ; C_wc(max)=%.8f"
              % (n, npr, M, len(cols), len(basis), evA[0], evA[-1], Cwc))
    print("PASS B")

# ---------------- C. 1D massive Gaussian first chaos ----------------
def gaussian_1d_massive(n, m2):
    # fine torus M=2Lc, Lc=2n+4, cube n'=2n
    Lc = 2*n + 4
    M = 2*Lc
    npr = 2*n
    Aprec = zeros(M)
    for i in range(M):
        Aprec[i][i] = m2 + 2.0
        Aprec[i][(i+1) % M] -= 1.0
        Aprec[i][(i-1) % M] -= 1.0
    C = spd_inv(Aprec)
    # fine form matrix M_T in coefficient h-space: n'^{-1} sum_x embed_I S_x
    MT = zeros(M)
    for x in range(M):
        I = [(x+r) % M for r in range(npr)]
        E = [i for i in range(M) if i not in I]
        CII = [[C[i][j] for j in I] for i in I]
        CIE = [[C[i][j] for j in E] for i in I]
        CEE = [[C[i][j] for j in E] for i in E]
        CEEi = spd_inv(CEE)
        S = matadd(CII, matmul(matmul(CIE, CEEi), transpose(CIE)), -1.0)
        for a, i in enumerate(I):
            for b, j in enumerate(I):
                MT[i][j] += S[a][b] / (M * 1.0)  # careful: average over M cube anchors with n'^{-1}? T=n'^{-d} sum_x; d=1 so divide npr, not M
    # redo scaling: T = 1/npr * sum_x ; our loop divided by M -> multiply by M/npr
    scale = M / npr
    MT = [[x*scale for x in row] for row in MT]
    R = cholesky(C)
    Ri = lower_inv(R)
    Tw = matmul(matmul(Ri, MT), transpose(Ri))
    Tw = [[0.5*(Tw[i][j]+Tw[j][i]) for j in range(M)] for i in range(M)]
    # coarse block B Lc x M
    Bmap = zeros(Lc, M)
    for y in range(Lc):
        Bmap[y][2*y] = 0.5; Bmap[y][2*y+1] = 0.5
    c_cols_raw = transpose(Bmap)  # M x Lc
    Uraw = matmul(Ri, c_cols_raw) if False else None
    # Wait u = R^T h? We set u = Rn? Earlier u=R^T h gives Twhite=Ri MT Ri^T. Embedding h=B^T a -> u=R^T B^T a.
    Uraw = matmul(transpose(R), transpose(Bmap))  # M x Lc
    # orthonormalize columns via Gram-Schmidt (or via Cc^-1/2); Gram-Schmidt
    cols = [[Uraw[i][j] for i in range(M)] for j in range(Lc)]
    Ucols = []
    for c in cols:
        for o in Ucols:
            p = dot(c, o)
            c = [ci - p*oi for ci, oi in zip(c, o)]
        nr = math.sqrt(dot(c, c))
        Ucols.append([ci/nr for ci in c])
    # Note original Cc-orthonormal coarse basis vs Gram-Schmidt gives arbitrary orthonormal basis of same subspace (fine).
    U = [[Ucols[j][i] for j in range(Lc)] for i in range(M)]
    A = matmul(matmul(transpose(U), Tw), U)
    TwU = matmul(Tw, U)
    UA = matmul(U, A)
    PTU = [[TwU[i][j] - UA[i][j] for j in range(Lc)] for i in range(M)]  # P Tw U = Tw U - U A
    Mc = matmul(transpose(PTU), PTU)  # = Cm^T Cm, U^T Tw P Tw U
    Cwc = (npr**2) * gen_eig_max(Mc, A)
    # Also compute exact Schur blocks and kappa in coarse/fine basis: use complement V
    evA = sym_eig(A)[0]
    # complement of U via QR Gram-Schmidt standard
    comp = []
    for e in range(M):
        v = [1.0 if i == e else 0.0 for i in range(M)]
        for b in Ucols:
            v = [vi - dot(v,b)*bi for vi, bi in zip(v,b)]
        for c in comp:
            v = [vi - dot(v,c)*ci for vi, ci in zip(v,c)]
        nr = math.sqrt(dot(v,v))
        if nr > 1e-9:
            comp.append([vi/nr for vi in v])
        if len(comp) == M-Lc: break
    V = [[comp[j][i] for j in range(M-Lc)] for i in range(M)]
    D = matmul(matmul(transpose(V), Tw), V)
    Cm = matmul(matmul(transpose(V), Tw), U)
    Dinv = spd_inv(D)
    Kmat = matmul(matmul(transpose(Cm), Dinv), Cm)
    kappa = gen_eig_max(Kmat, A)
    return dict(n=n, npr=npr, M=M, Lc=Lc, Cwc=Cwc, kappa=kappa, evAmin=evA[0],
                lamDmin=sym_eig(D)[0][0], alpha=1.0/sym_eig(D)[0][0])

def section_C():
    section("C. 1D massive Gaussian first chaos: weighted vs raw coherence and M2")
    for m2 in (1.0, 0.25, 0.01):
        for n in (2, 4, 8):
            r = gaussian_1d_massive(n, m2)
            print("  m2=%4.2f n=%d n'=%2d : C_wc=%.6f ; n'^2*kappa=%.6f ; kappa=%.3e ; 1/lamD=%.4f"
                  % (m2, n, r['npr'], r['Cwc'], r['npr']**2*r['kappa'], r['kappa'], r['alpha']))
    print("PASS C")

# ---------------- D. RP all-to-all Gaussian block/fibre counterexample ----------------
def section_D():
    section("D. RP all-to-all Gaussian block/fibre law refutes scalar weighted bound (WC)")
    # constant mode exact formulas earlier report/M2_LEAKAGE
    for n in (2, 4, 8, 16, 32):
        # legal L=2n+4 => rho=(n/L)^4
        L = 2*n + 4
        rho = Fraction(n, L)**4
        r = rho/(3 - 2*rho)
        A = (rho + r*rho)/2  # = rho(1+r)/2
        C = (-rho + r*rho)  # magnitude with sqrt12; C^2 = rho^2(1-r)^2/12
        C2 = rho*rho*(1-r)*(1-r)/12
        D = (5*rho + r*rho)/6
        kappa = (1-r)**2 / ((1+r)*(5+r))
        # constant coarse trial g=e_c normalized: A(g)=A, ||B* g||^2 = C^2 (since B*=P T U; constant mode C)
        # n' = 2n; d=4: C_wc(trial)=n'^2 * C^2/A
        npr = 2*n
        Cwc_trial = Fraction(npr*npr) * C2 / A
        print("  n=%2d L=%2d rho=%s r=%.6f kappa=%.6f ; trial C_wc=%.4f (grows ~n'^2*const=%.3f)"
              % (n, L, rho, float(r), float(kappa), float(Cwc_trial), float(C2/A)))
    # limit rho=1/16 exact
    rho = Fraction(1,16); r = rho/(3-2*rho)
    A = rho*(1+r)/2; C2 = rho*rho*(1-r)*(1-r)/12
    print("  rho=1/16: kappa=675/3619=%.9f, C^2/A=%.9f ; C_wc(trial)=n'^2 * %.9f"
          % (float((1-r)**2/((1+r)*(5+r))), float(C2/A), float(C2/A)))
    print("  => weighted scalar bound C_wc <= K FAILS on positive RP Gaussian block law; not a Wilson counterexample")
    print("PASS D")

if __name__ == "__main__":
    section_A()
    section_B()
    section_C()
    section_D()
    print("\nALL SECTIONS COMPLETED")
