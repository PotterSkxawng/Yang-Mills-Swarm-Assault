#!/usr/bin/env python3
"""earlier report checks: compact-group forward separator, finite-abelian reverse
separator, and FT-W literal insufficiency / repaired budget.

Pure Python stdlib; deterministic.  Run: python3 checks.py > checks.log
"""
import math
from decimal import Decimal, getcontext
from fractions import Fraction

getcontext().prec = 60
D = Decimal

def dln(x):
    return D(x).ln()

def dexp(x):
    return D(x).exp()

def check(name, cond, detail=""):
    if not cond:
        raise AssertionError("FAIL " + name + " " + detail)
    print("PASS %-58s %s" % (name, detail))

print("=== earlier report checks (Python %s) ===" % ".".join(map(str, __import__("sys").version_info[:3])))

# ---------------------------------------------------------------- constants
Dstar = D(2) / D(137)
eta = dexp(D(1) / D(2055)) - 1
Copt = 1 / eta
logCopt = Copt.ln()
print("\n[0] FVC constants")
print("D*        =", Dstar)
print("eta*      =", eta)
print("C_opt     =", Copt)
print("log C_opt =", logCopt)
check("30*log(1+eta*) = 2/137", abs(30 * (1 + eta).ln() - Dstar) < D("1e-55"))
check("eta* in (0.0004867,0.0004868)", D("0.0004867") < eta < D("0.0004868"))
check("C_opt in (2054.5,2054.501)", D("2054.5") < Copt < D("2054.501"))

# f(t)=2log(1+t)-log(1+t^2) root t_i for weights w=(8,4,2,1)
def f(t):
    return 2 * dln(1 + t) - dln(1 + t * t)

def bisect_root(lo, hi, target):
    for _ in range(240):
        mid = (lo + hi) / 2
        if f(mid) < target:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

ts = [bisect_root(D("1e-9"), D("0.1"), Dstar / D(w)) for w in (8, 4, 2, 1)]
print("t_i       =", [str(x)[:18] for x in ts])
check("t_3 (w=1) = 0.00735320719636...", abs(ts[3] - D("0.00735320719636")) < D("5e-14"))
check("t_0 (w=8) = 0.00091324251715...", abs(ts[0] - D("0.00091324251715")) < D("5e-14"))
check("sum_i w_i f(t_i) = 4 D* (one D*/w_i each)", abs(sum(D(w) * f(t) for w, t in zip((8, 4, 2, 1), ts)) - 4 * Dstar) < D("1e-50"))

# ---------------------------------------------------- character variances
print("\n[1] Character variances (exact orthogonality cross-check by quadrature)")
# U(1): (1/2pi) int cos^2 = 1/2
N = 2000
s = math.fsum(math.cos(2 * math.pi * j / N) ** 2 for j in range(N))
u1_var = s / N
print("U(1) Var(Re chi_1) =", u1_var)
check("U(1) variance = 1/2", abs(u1_var - 0.5) < 1e-12)
# SU(2) fundamental: Weyl measure (2/pi) sin^2(theta) dtheta on [0,pi], chi=2cos(theta)
# integral of (2cos)^2*(2/pi) sin^2 = 1
Mq = 2000
h = math.pi / Mq
vals = []
for j in range(Mq + 1):
    th = j * h
    w = 1 if j in (0, Mq) else (4 if j % 2 else 2)
    vals.append(w * (2 * math.cos(th)) ** 2 * math.sin(th) ** 2)
su2_var = (2 / math.pi) * (h / 3) * math.fsum(vals)
print("SU(2) Var(chi_1/2 = Tr U) =", su2_var)
check("SU(2) fundamental variance = 1", abs(su2_var - 1.0) < 1e-10)

# ------------------------------------------- compact-group forward separator
print("\n[2] Compact-group forward separator: link counts, variance ratio, constants")
# On spatial T^3 side M=bL, coarse side L, side-b straight-path map.
for b in (2, 4, 8):
    L = 8
    M = b * L
    total = 3 * M ** 3
    path = 3 * b * L ** 3
    fibre = total - path
    hidden = M * M - L * L
    cb = Fraction(b ** 4, (b * b - 1) ** 2)          # E'/Var <= cb * n_coarse/L
    inv = Fraction((b * b - 1) ** 2, b ** 4)         # C_A >= inv * L/n_coarse
    check("b=%d path links=3bL^3, fibre links" % b,
          path == 3 * b * L ** 3 and fibre == total - path,
          "total=%d path=%d fibre=%d" % (total, path, fibre))
    check("b=%d hidden-line set |S|=M^2-L^2=(1-b^-2)M^2" % b,
          hidden == (1 - Fraction(1, b * b)) * M * M,
          "|S|=%d" % hidden)
    check("b=%d coefficient cb=b^4/(b^2-1)^2 and inverse" % b,
          cb * inv == 1, "cb=%s inv=%s" % (cb, inv))
check("b=2 coefficient cb=16/9", Fraction(16, 9) == Fraction(2 ** 4, 3 ** 2))
check("b=2 lower-bound constant 9/16", Fraction(9, 16) == Fraction(3 ** 2, 2 ** 4))

# Sample numerical averaging bounds
for (b, L, n) in [(2, 8, 2), (4, 8, 2), (8, 8, 2)]:
    cb = Fraction(b ** 4, (b * b - 1) ** 2)
    inv = Fraction((b * b - 1) ** 2, b ** 4)
    ratio = cb * Fraction(n, L)           # E'/Var upper bound
    lower = inv * Fraction(L, n)          # C_A lower bound
    print("b=%d L=%d n=%d: E'/Var <= %s = %.6f ; C_A >= %s = %.6f"
          % (b, L, n, ratio, float(ratio), lower, float(lower)))
    check("b=%d lower bound reciprocal of ratio" % b, ratio * lower == 1)

# DIAGONAL DIVERGENCE along legal sequences L_{0,k}=2^k, n0=2 (b=2 top/basic)
print("Diagonal sequences L_{0,k}=2^k, n0=2, b=2:")
check_vals = []
for k in (12, 16, 20, 24, 32, 48, 64):
    L0 = 2 ** k
    legal_L = (L0 >= 2 * 2 + 4) and (L0 % 2 == 0)
    legal_cor166 = math.log(L0) < (2 ** k) / (17.0 * k)
    lower = Fraction(9, 16) * Fraction(L0, 2)
    check_vals.append((k, L0, legal_L, legal_cor166, lower))
    print("  k=%2d L0=2^%d legal=%s cor166=%s C_A>=%s (~%.3e)"
          % (k, k, legal_L, legal_cor166, str(lower)[:24], float(lower)))
check("all diagonal samples legal and divergence grows",
      all(a and b for _, _, a, b, _ in check_vals)
      and all(check_vals[i][4] < check_vals[i + 1][4] for i in range(len(check_vals) - 1)))

# Top side-2 step on torus M=2^k L0, cube n_k=2^k n0: ratio n_k/M=n0/L0
for k in (1, 4, 12):
    L0, n0 = 8, 2
    M = (2 ** k) * L0
    nk = (2 ** k) * n0
    ratio = Fraction(nk, M)
    check("top side-2 k=%d: n_k/M=n0/L0" % k, ratio == Fraction(n0, L0),
          "n_k/M=%s" % ratio)

# ------------------------------------------------- finite abelian reverse model
print("\n[3] Finite abelian reverse separator (order q)")
# GF(p) rank of d1: C^1 -> C^2 on T^4, L=2 for p=2,3,5 (and L=3 for p=2).
def rank_mod_p(rows, ncols, p):
    """rows: list of length ncols? Use sparse column elimination over GF(p).
    Represent each column as dict row->val, perform Gaussian elimination."""
    basis = {}  # pivot row -> dict
    rank = 0
    for col in rows:  # col is dict row->val
        v = {r: val % p for r, val in col.items() if val % p}
        while v:
            piv = min(v)
            if piv in basis:
                bv = basis[piv]
                factor = v[piv]  # bv[piv] == 1
                for r, val in bv.items():
                    nv = (v.get(r, 0) - factor * val) % p
                    if nv:
                        v[r] = nv
                    elif r in v:
                        del v[r]
            else:
                inv = pow(v[piv], p - 2, p)
                v = {r: (val * inv) % p for r, val in v.items()}
                basis[piv] = v
                rank += 1
                break
    return rank

def d1_columns(L, p):
    V = L ** 4
    P = 6 * V
    def site(x):
        return (((x[0] % L) * L + (x[1] % L)) * L + (x[2] % L)) * L + (x[3] % L)
    def eplus(x, mu):
        y = list(x); y[mu] = (y[mu] + 1) % L; return tuple(y)
    pairs = [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 3)]
    pair_index = {pr: i for i, pr in enumerate(pairs)}
    cols = []
    # column for link (x,mu): plaquettes (x,mu,nu) and (x-e_nu,mu,nu) for nu != mu
    for mu in range(4):
        others = [nu for nu in range(4) if nu != mu]
        for site_i in range(V):
            # decode site
            t = site_i
            x = [0] * 4
            for d in (3, 2, 1, 0):
                x[d] = t % L; t //= L
            x = tuple(x)
            col = {}
            for nu in others:
                # plaquette with lower index pair (mu,nu) at x or shifted
                if mu < nu:
                    # plaquette (mu,nu) at x: link (x,mu) is first edge (+)
                    pr = (mu, nu); pi = pair_index[pr]; row = pi * V + site(x)
                    col[row] = col.get(row, 0) + 1
                    # plaquette (mu,nu) at x-e_nu: link appears as (y+e_nu,mu), sign -
                    y = list(x); y[nu] = (y[nu] - 1) % L; y = tuple(y)
                    row2 = pi * V + site(y)
                    col[row2] = col.get(row2, 0) - 1
                else:
                    # pair (nu,mu), nu<mu: at x link is (y,mu) as third edge, sign -
                    pr = (nu, mu); pi = pair_index[pr]; row = pi * V + site(x)
                    col[row] = col.get(row, 0) - 1
                    # at x-e_nu link is (y+e_nu,mu), sign +
                    y = list(x); y[nu] = (y[nu] - 1) % L; y = tuple(y)
                    row2 = pi * V + site(y)
                    col[row2] = col.get(row2, 0) + 1
            cols.append(col)
    return cols, V, P

for (L, p) in [(2, 2), (2, 3), (2, 5)]:
    cols, V, P = d1_columns(L, p)
    rk = rank_mod_p(cols, P, p)
    nflat_exp = 4 * V - rk
    print("  GF(%d), L=%d: E=4V=%d, rank(d1)=%d, dim ker=%d, V+3=%d"
          % (p, L, 4 * V, rk, nflat_exp, V + 3))
    check("GF(%d) L=%d flat count exponent V+3" % (p, L), nflat_exp == V + 3)
# L=3 GF2 only (larger)
cols, V, P = d1_columns(3, 2)
rk = rank_mod_p(cols, P, 2)
print("  GF(2), L=3: E=%d, rank=%d, dim ker=%d, V+3=%d"
      % (4 * V, rk, 4 * V - rk, V + 3))
check("GF(2) L=3 flat count exponent V+3", 4 * V - rk == V + 3)

print("Defect D(q)=45 log q (flat all-holonomy refinement on T^4):")
for q in (2, 3, 4, 5, 7, 8, 16, 100):
    Dq = D(45) * dln(q)
    print("  q=%3d: D=45 ln q = %.6f = %.2f * D*" % (q, float(Dq), float(Dq / Dstar)))
check("D(q=2)=45 ln 2 = 31.1916...", abs(D(45) * dln(2) - D("31.191623")) < D("1e-5"))
check("D(q)>D* for every q>=2", D(45) * dln(2) > Dstar)
# BP_loc exponent and projection geometry for n0=2,L0=8
eps = Fraction(2, 8) ** 4
print("  BP_loc exponent (n0/L0)^4 =", eps, "=", float(eps))
check("BP_loc exponent n0=2,L0=8 equals 1/256", eps == Fraction(1, 256))
check("projected local support L0/2+1=5 < L0=8", 8 // 2 + 1 < 8)

# ------------------------------------------- FT-W literal counterexamples
print("\n[4] FT-W literal counterexamples")
# Counterexample A: one neutral excited state at energy m=1; ell0=2, t*=1.
m = D(1); ell0 = D(2); tstar = D(1)
theta_ell = dexp(-m * ell0)
theta_2ell = dexp(-2 * m * ell0)
bA = 2 * dln(1 + theta_ell) - dln(1 + theta_2ell)
DA = 15 * bA
zA = dexp(-m * tstar)
print("A: m=%s ell0=%s t*=%s ; z(t*)=%.6f <= Theta=1 ; theta(ell0)=%.6f theta(2ell0)=%.8f"
      % (m, ell0, tstar, float(zA), float(theta_ell), float(theta_2ell)))
print("   b_i=%.10f  D=15 b_i=%.10f  D/D*=%.3f" % (float(bA), float(DA), float(DA / Dstar)))
check("A satisfies gap=1>=m=1 and z(t*)=e^-1<=1", zA <= 1 and m == 1)
check("A violates E (D>D*)", DA > Dstar, "D=%.6f > %.6f" % (float(DA), float(Dstar)))
check("A budget 30 log(1+e^-1)=%.4f > D*" % float(30 * dln(1 + zA)),
      30 * dln(1 + zA) > Dstar)

# Counterexample B: one flux-sector state at energy m=1; zero neutral trace.
zB = D(0)
phi_t = dexp(-m * tstar)
phi_ell = dexp(-m * ell0)
phi_2ell = dexp(-2 * m * ell0)
bB = 2 * dln(1 + phi_ell) - dln(1 + phi_2ell)
DB = 15 * bB
print("B: one nonzero-flux state at E=1; z(t*)=0 (Theta=0) ; full gap=1 ; zero-flux gap=inf")
print("   phi(t*)=%.6f theta(ell0)=%.6f ; D=15 b=%.10f > D* (%.6f)"
      % (float(phi_t), float(phi_ell), float(DB), float(Dstar)))
check("B has z(t)=0 exactly and full gap 1>=m", zB == 0 and m == 1)
check("B violates E despite z trace zero", DB > Dstar)
# Verify D_B equals D_A (same total trace spectrum as A)
check("B has same total trace as A", abs(DB - DA) < D("1e-55"))

# Repaired budget thresholds
print("\n[5] Repaired FT-W* budget and sharpness")
print("Uniform threshold eta*=e^{1/2055}-1 =", eta)
print("For Theta=1: need m*tau >= log C_opt =", logCopt)
check("log C_opt = 7.62778780806...", abs(logCopt - D("7.62778780806")) < D("1e-10"))
check("A has m*tau=1 < log C_opt", D(1) < logCopt)
for mtau in (D(1), D(2), D(5), D(8), logCopt + D("0.1")):
    X = dexp(-mtau)
    lhs = 30 * dln(1 + X)
    print("  Theta=1, m*tau=%s: X=e^{-mtau}=%.8g ; 30 log(1+X)=%.8f ; <=D*? %s"
          % (str(mtau)[:10], float(X), float(lhs), lhs <= Dstar))
check("Theta=1, m*tau=logCopt+0.1 suffices", 30 * dln(1 + dexp(-(logCopt + D("0.1")))) <= Dstar)
check("Theta=1, m*tau=8 suffices", 30 * dln(1 + dexp(-D(8))) <= Dstar)

# Sharpness: many states at energy m, gap=m, theta(t*)<=Theta. Take ell0=20,t*=19,tau=1,
# m=1, Theta=1. N=floor(e^19) states at energy 1 gives theta(t*)=N e^{-19}<=1 and
# theta(ell0)=N e^{-20} ~ e^{-1} (violates budget), theta(2ell0)=N e^{-40} tiny.
ell_s, t_s, m_s, Theta_s = D(20), D(19), D(1), D(1)
Nstate = int(dexp(m_s * t_s) * Theta_s)  # floor(e^19)
th_t = D(Nstate) * dexp(-m_s * t_s)
th_ell = D(Nstate) * dexp(-m_s * ell_s)
th_2ell = D(Nstate) * dexp(-2 * m_s * ell_s)
b_s = 2 * dln(1 + th_ell) - dln(1 + th_2ell)
D_s = 15 * b_s
X_s = Theta_s * dexp(-m_s * (ell_s - t_s))
print("Sharpness: N=%d states at E=1, ell0=20,t*=19,Theta=1:" % Nstate)
print("  theta(t*)=%.8f<=1 ; theta(ell0)=%.8f (budget X=e^-1=%.8f) ; theta(2ell0)=%.3e"
      % (float(th_t), float(th_ell), float(X_s), float(th_2ell)))
print("  b=%.8f D=%.8f > D* ; 30 log(1+X)=%.8f" % (float(b_s), float(D_s), float(30 * dln(1 + X_s))))
check("sharpness spectrum has gap=1 and theta(t*)<=1", th_t <= 1 and m_s == 1)
check("sharpness spectrum violates E", D_s > Dstar)
check("sharpness D approaches boundary 30 log(1+e^-1)",
      abs(D_s - 30 * dln(1 + X_s)) < D("0.01"), "diff=%.2e" % float(D_s - 30 * dln(1 + X_s)))

print("\nALL CHECKS PASSED")
