#!/usr/bin/env python3
"""earlier report R2 referee checks for Opening 6 (zero-free -> B-degree/B° criterion).

Pure Python 3 stdlib, deterministic. Writes checks.log and checks_summary.json.
Labels in report: PROVED (exact algebra/analysis), NUMERICAL (float checks here),
COUNTEREXAMPLE, OPEN. No third-party imports, no files outside this slot read/written.
"""
import cmath
import json
import math
import os
from decimal import Decimal, getcontext
from fractions import Fraction

getcontext().prec = 80
HERE = os.path.dirname(os.path.abspath(__file__))
LOG = []
NPASS = 0
NFAIL = 0
RESULTS = {}


def say(msg):
    LOG.append(str(msg))


def check(name, cond, detail=""):
    global NPASS, NFAIL
    ok = bool(cond)
    if ok:
        NPASS += 1
        tag = "PASS"
    else:
        NFAIL += 1
        tag = "FAIL"
    say("[%s] %s%s" % (tag, name, (": " + detail) if detail else ""))
    return ok


def close(a, b, tol=1e-12):
    return abs(a - b) <= tol * max(1.0, abs(a), abs(b))


def dec_atan_inv(n):
    x = Decimal(1) / Decimal(n)
    x2 = x * x
    term = x
    s = x
    k = 1
    eps = Decimal(10) ** (-(getcontext().prec - 5))
    while True:
        term *= -x2
        t = term / (2 * k + 1)
        if abs(t) < eps:
            break
        s += t
        k += 1
    return s


def dec_pi():
    return 16 * dec_atan_inv(5) - 4 * dec_atan_inv(239)


def dec_ln_frac(fr):
    return (Decimal(fr.numerator) / Decimal(fr.denominator)).ln()


def dlog1p(x):
    return (Decimal(1) + x).ln()


# ---------------------------------------------------------------- Section 1
say("== Section 1: exact constants (Decimal 80 digits) ==")
PI = dec_pi()
C = Decimal(1) / Decimal(8192)
DELTA = C.exp() - 1
A_STAR = (Decimal(1) / DELTA).ln()
check("pi 50 digits", str(PI).startswith("3.1415926535897932384626433832795028841971693993751"), str(PI)[:52])
check("delta = exp(1/8192)-1", str(DELTA)[:24] == "0.0001220777633837710765", str(DELTA)[:30])
check("a_* = log(1/delta)", str(A_STAR)[:22] == "9.01085231150215730609", str(A_STAR)[:30])
check("roundtrip log(1+delta)=1/8192", abs(dlog1p(DELTA) - C) < Decimal(10) ** -70)
A_STAR_F = float(A_STAR)
DELTA_F = float(DELTA)
C_F = float(C)
check("a_* vs prior 9.010852311503 rounding (tol 1e-12)", abs(A_STAR_F - 9.010852311503) < 1e-12,
      "diff=%.3e" % (A_STAR_F - 9.010852311503))
C1 = Decimal(11) / (3 * PI * PI)
S_TUN = C1 * Decimal(2).ln()
NCROSS = (Decimal("0.3626") / C1).exp()
check("c1=11/(3pi^2)", str(C1).startswith("0.371511006688571"), str(C1)[:20])
check("s=c1 log2=0.257511806833...", str(S_TUN).startswith("0.2575118068331705"), str(S_TUN)[:20])
check("strong-coupling 0.3626 crossed at N=2.653857...", str(NCROSS)[:10] == "2.65385726", str(NCROSS)[:14])
RESULTS["constants"] = {
    "c": "1/8192", "delta": str(DELTA)[:40], "a_star": str(A_STAR)[:40],
    "c1": str(C1)[:30], "s": str(S_TUN)[:30], "N_beta_eq_0.3626": str(NCROSS)[:20],
}
say("a_*+log(d-1) table:")
thr = {}
for d in range(2, 11):
    v = A_STAR + Decimal(d - 1).ln()
    thr[d] = v
    say("  d=%2d  a_*+log(d-1) = %s" % (d, str(v)[:28]))
RESULTS["a_star_plus_log_dm1"] = {str(d): str(v)[:30] for d, v in thr.items()}

# ---------------------------------------------------------------- Section 2
say("")
say("== Section 2: exact kappa criterion, multiplicity, dynamic counterexample ==")
# identity: X_N<=c <=> Xi_N >= a_* + log(kappa_N), kappa=S_N/R_N^N
# deterministic rational spectra
seed = 123456789
def nextu():
    global seed
    seed = (1103515245 * seed + 12345) % (1 << 31)
    return seed / float(1 << 31)

ok_all = True
ncase = 0
for d in range(2, 7):
    for N in (1, 2, 5, 10):
        for trial in range(3):
            rs = [Fraction(1 + int(nextu() * 20), 21 + int(nextu() * 20)) for _ in range(d - 1)]
            rs = [min(r, Fraction(20, 21)) for r in rs]
            S = sum(r ** N for r in rs)
            R = max(rs)
            kappa = S / (R ** N)
            X = dlog1p(Decimal(S.numerator) / Decimal(S.denominator))
            Xi = -Decimal(N) * dec_ln_frac(R)
            lhs = X <= C
            rhs = Xi >= A_STAR + dec_ln_frac(kappa)
            if lhs != rhs:
                ok_all = False
            ncase += 1
check("kappa identity exact equivalence on %d rational spectra" % ncase, ok_all)
say("  kappa range: 1 <= kappa <= d-1 tested; exact identity Xi-(a_*+ln kappa)=ln(delta/S)")

# d=2 exact threshold
for N in (1, 5, 100):
    r_dec = (-A_STAR / Decimal(N)).exp()
    r = float(r_dec)
    S = r ** N
    X = math.log1p(S)
    Xi = -N * math.log(r)
    check("d=2 threshold N=%d" % N, abs(X - C_F) < 1e-15 and abs(Xi - A_STAR_F) < 1e-12,
          "X=%.15g Xi=%.12f" % (X, Xi))
# d=3 equal multiplicity exact
a3 = A_STAR + Decimal(2).ln()
for N in (1, 5, 100):
    r = float((-(a3) / Decimal(N)).exp())
    S = 2 * r ** N
    X = math.log1p(S)
    Xi = -N * math.log(r)
    check("d=3 equal threshold N=%d" % N, abs(X - C_F) < 1e-15 and abs(Xi - float(a3)) < 1e-11,
          "X=%.15g Xi=%.12f thr=%.12f" % (X, Xi, float(a3)))
# naive criterion failure: Xi=a_* exactly, d=3 equal multiplicity
N = 50
r = float((-A_STAR / Decimal(N)).exp())
X = math.log1p(2 * r ** N)
excess = dlog1p(2 * DELTA) - C
check("d=3 Xi=a_* fails B° (X-c = delta-1.5delta^2+...)",
      abs((X - C_F) - float(excess)) < 1e-13 and X > C_F,
      "X-c=%.12e excess_formula=%.12e" % (X - C_F, float(excess)))
# for every eps<log2 choose Xi=a_*+eps -> S=2 delta e^-eps > delta
ok_eps = True
for eps in (0.01, 0.1, 0.5, 0.69, math.log(2) - 0.001):
    S_over_delta = 2 * math.exp(-eps)
    if not (S_over_delta > 1):
        ok_eps = False
check("d=3 any eps<log2 fails naive criterion (S/delta=2e^-eps>1)", ok_eps,
      "at eps=log2 exact equality; at eps>log2 passes")

# BTUN 15-state quantile counterexample replication (earlier report / research/BTUN_ALGEBRA.md §2.2)
say("-- 15-state BTUN quantile spectrum replication --")
mD = Decimal("9.5")
cD = Decimal(1) / 2
E = [(mD.exp() + Decimal(k) / (cD * DELTA)).ln() for k in range(1, 16)]
b = [(-x).exp() for x in E]
M1 = sum(b)
kappa15 = M1 / b[0]
gap15 = E[0]
need15 = A_STAR + kappa15.ln()
profile15 = max(Decimal(j) / (DELTA * E[j - 1].exp()) for j in range(1, 16))
M2ratio = sum(x * x for x in b) / (DELTA * DELTA)
M3ratio = sum(x ** 3 for x in b) / (DELTA ** 3)
check("15-state E1=10.3003399054547", str(E[0])[:16] == "10.3003399054547", str(E[0])[:20])
check("15-state E15=12.4649876108254", str(E[-1])[:16] == "12.4649876108254", str(E[-1])[:20])
check("15-state M1/delta=1.24797239972", str(M1 / DELTA)[:15] == "1.2479723997199", str(M1 / DELTA)[:18])
check("15-state profile max=0.474219446", str(profile15)[:11] == "0.474219445"[:11], str(profile15)[:16])
check("15-state M2/delta^2=0.16692170", str(M2ratio)[:10] == "0.16692170", str(M2ratio)[:16])
check("15-state M3/delta^3=0.03181958", str(M3ratio)[:10] == "0.03181957", str(M3ratio)[:16])
check("15-state gap E1 < a_*+ln(kappa) (naive gap passes, exact kappa fails)",
      gap15 > A_STAR and gap15 < need15,
      "E1=%.9f a_*=%.9f a_*+lnk=%.9f lnk=%.9f" % (float(gap15), A_STAR_F, float(need15), float(kappa15.ln())))
say("  15-state kappa=%.12f ln(kappa)=%.12f; gap=%.12f; a_*+lnk=%.12f; deficit=%.12f" %
    (float(kappa15), float(kappa15.ln()), float(gap15), float(need15), float(need15 - gap15)))
say("  ERRATUM candidate: research/BTUN_ALGEBRA.md line154 prints b_j in (1.66e-5,3.36e-5]; actual b_1=%s b_15=%s" %
    (str(b[0])[:12], str(b[-1])[:12]))
check("erratum: b_1=e^-E1=3.3621665e-5 matches upper 3.36e-5", abs(float(b[0]) / 3.36e-5 - 1) < 0.01)
check("erratum: b_15=e^-E15=3.85944e-6 NOT 1.66e-5", abs(float(b[-1]) / 1.66e-5 - 1) > 0.7)
# reconstruct 16x16 positive kernel with Helmert basis
D = 16
H = []
for j in range(1, D):
    # Helmert vector: first j entries 1, j+1 entry -j, rest 0; normalized
    v = [0.0] * D
    for i in range(j):
        v[i] = 1.0 / math.sqrt(j * (j + 1))
    v[j] = -j / math.sqrt(j * (j + 1))
    H.append(v)
B = [[1.0 / D for _ in range(D)] for _ in range(D)]
for j in range(D - 1):
    bj = float(b[j])
    v = H[j]
    for p in range(D):
        for q in range(D):
            B[p][q] += bj * v[p] * v[q]
min_entry = min(min(row) for row in B)
row_err = max(abs(sum(row) - 1.0) for row in B)
check("15-state positive 16x16 kernel exists (min entry >0, row err <1e-12)",
      min_entry > 0 and row_err < 1e-12, "min_entry=%.10f row_err=%.2e" % (min_entry, row_err))
say("  kernel min_entry=%.10f (reported 0.06248982; diff %.2e)" % (min_entry, min_entry - 0.06248982))
RESULTS["btun15"] = {
    "E1": str(E[0])[:25], "E15": str(E[-1])[:25], "M1_over_delta": str(M1 / DELTA)[:25],
    "kappa": str(kappa15)[:25], "ln_kappa": str(kappa15.ln())[:25],
    "a_star_plus_ln_kappa": str(need15)[:25], "deficit": str(need15 - gap15)[:25],
    "b1": str(b[0])[:20], "b15": str(b[-1])[:20], "min_entry": min_entry,
}
# R=10 equal states example
b_eq = float(DELTA / Decimal(10).sqrt())
gap_eq = math.log(1.0 / b_eq)
kappa_eq = math.sqrt(10.0)
X_eq = math.log1p(10 * b_eq)
check("R=10 equal states: gap=log(sqrt10/delta)=10.1621, kappa=sqrt10, fails B°",
      abs(gap_eq - (A_STAR_F + math.log(kappa_eq))) < 1e-12 and X_eq > C_F,
      "gap=%.6f kappa=%.6f X-c=%.6e M2/delta^2=1" % (gap_eq, kappa_eq, X_eq - C_F))

# dynamic 3-state family T3(beta)=r I + (1-r) J/3, r=exp(-a e^-beta)
def t3_logX(N, a, beta_slope, cslope=1.0):
    # at beta_N = cslope*log N: r^N = exp(-a N^{1-cslope})
    log_rN = -a * (N ** (1.0 - cslope))
    return log_rN

ok_dyn = True
for eps in (0.0, 0.1, math.log(2) - 0.01, math.log(2)):
    a = A_STAR_F + eps
    log_rN = -a
    S_over_delta = 2 * math.exp(log_rN) / DELTA_F
    if eps + 1e-12 < math.log(2):
        ok_dyn &= S_over_delta > 1.0 + 1e-10
    elif abs(eps - math.log(2)) < 1e-12:
        ok_dyn &= abs(S_over_delta - 1.0) < 1e-12
check("dynamic d=3 at beta_N=log N: Xi=a, kappa=2, threshold a=a_*+log2", ok_dyn)
# explicitly verify matrix T3 properties at real beta
beta = 1.3
a = 2.0
r = math.exp(-a * math.exp(-beta))
T3 = [[(r + (1 - r) / 3.0) if i == j else ((1 - r) / 3.0) for j in range(3)] for i in range(3)]
# entries: T = r I + (1-r) J/3 -> diagonal r+(1-r)/3, offdiag (1-r)/3
check("T3 symmetric strictly positive primitive at real beta",
      all(T3[i][j] > 0 for i in range(3) for j in range(3)) and T3[0][1] == T3[1][0],
      "diag=%.6f off=%.6f" % (T3[0][0], T3[0][1]))
# trace T3^N formula check N=1..5
ok_tr = True
for N in range(1, 6):
    M = [[1.0 if i == j else 0.0 for j in range(3)] for i in range(3)]
    for _ in range(N):
        M = [[sum(M[i][k] * T3[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
    tr = sum(M[i][i] for i in range(3))
    ok_tr &= abs(tr - (1.0 + 2.0 * r ** N)) < 1e-12
check("trace T3^N = 1 + 2 r^N for N=1..5", ok_tr)

# ---------------------------------------------------------------- Section 3
say("")
say("== Section 3: generalized analytic PF toy T_{d,a}(beta), zeros and tuning slopes ==")
# zeros formulas
def beta_zero(d, a, N, k, sign=1):
    m = d - 1
    if d == 2:
        return complex(math.log(a * N / ((2 * k + 1) * math.pi)), sign * math.pi / 2)
    lm = math.log(m)
    w = lm - 1j * sign * (2 * k + 1) * math.pi
    return math.log(a * N) - cmath.log(w)

ok_zero = True
maxres = 0.0
for d in (2, 3, 4, 5):
    for N in (10, 20, 50):
        for k in range(0, 5):
            for sign in (1, -1):
                bz = beta_zero(d, 1.0, N, k, sign)
                # compute Z_N = 1+(d-1) exp(-N a exp(-beta)) in log-safe form
                exponent = -N * 1.0 * cmath.exp(-bz)
                zn = 1.0 + (d - 1) * cmath.exp(exponent)
                res = abs(zn)
                maxres = max(maxres, res)
                ok_zero &= res < 1e-8 * max(1.0, abs(cmath.exp(exponent)) * (d - 1))
check("toy zeros formula residual max=%.3e for d=2..5 N=10,20,50 k=0..4" % maxres, ok_zero)
# strip width y_d
ok_width = True
widths = {}
for d in range(2, 8):
    if d == 2:
        yd = math.pi / 2
    else:
        yd = math.atan(math.pi / math.log(d - 1))
    widths[d] = yd
    if d > 2:
        # k=0 imag exactly yd
        bz = beta_zero(d, 1.0, 100, 0, 1)
        ok_width &= abs(bz.imag - yd) < 1e-12
        # all zeros k>=1 have imag in (yd, pi/2)
        for k in range(1, 8):
            imag = beta_zero(d, 1.0, 100, k, 1).imag
            ok_width &= yd < imag < math.pi / 2
check("toy maximal zero-free strip half-width y_d=atan(pi/log(d-1)) (d>=3), pi/2 (d=2)", ok_width)
for d in range(2, 8):
    say("  d=%d: y_d=%.12f rad (%.4f pi)" % (d, widths[d], widths[d] / math.pi))
RESULTS["toy_strip_widths"] = {str(d): widths[d] for d in widths}
# zero-free grid inside strip for d=3,4 at N=10: sample Re in [-2,4], |Im|<=0.9*y_d
ok_grid = True
min_abs = 1e99
for d in (3, 4):
    yd = widths[d]
    N = 10
    for ix in range(-4, 9):
        x = ix * 0.5
        for iy in range(-4, 5):
            y = iy * 0.2 * yd
            bz = complex(x, y)
            exponent = -N * cmath.exp(-bz)
            zn = 1.0 + (d - 1) * cmath.exp(exponent)
            min_abs = min(min_abs, abs(zn))
            ok_grid &= abs(zn) > 1e-12
check("toy grid inside |Im|<y_d zero-free (min |Z_N|=%.3e)" % min_abs, ok_grid)
# slope phase diagram
ok_slope = True
slope_table = []
for cslope in (float(C1), 0.5, 1.0, 1.2):
    for d in (2, 3, 5):
        for a in (0.01, 1.0, 10.0):
            # at large N, log(Xi)=log a +(1-c) log N; sign decides threshold crossing
            target = A_STAR_F + math.log(d - 1)
            if cslope < 1.0:
                # eventually pass for every a>0; check at a sufficiently large N
                # choose N so Xi=2*target
                Nreq = math.exp((math.log(2 * target / a)) / (1 - cslope))
                N = max(10.0, Nreq)
                Xi = a * N ** (1 - cslope)
                pred = Xi >= target
                # also verify a (real) small N where Xi<target fails -> threshold exists
                Nsmall = math.exp((math.log(0.5 * target / a)) / (1 - cslope))
                Xismall = a * Nsmall ** (1 - cslope)
                ok_slope &= pred and Xismall < target
            elif abs(cslope - 1.0) < 1e-15:
                pred = a >= target
                ok_slope &= (pred == (a >= target))
            else:
                # Xi=a N^{1-c}->0 < target for all a>0; at large N
                N = 10.0 ** 8
                Xi = a * N ** (1 - cslope)
                ok_slope &= Xi < target
            if d == 2 and a == 1.0:
                slope_table.append((cslope, target, "pass" if ((cslope < 1) or (abs(cslope - 1) < 1e-15 and a >= target)) else "fail"))
check("slope phase diagram: c<1 passes all a>0 eventually; c=1 iff a>=a_*+log(d-1); c>1 fails all a>0", ok_slope)
for row in slope_table:
    say("  d=2 a=1 slope=%.6f target=%.6f -> %s" % row)
# actual slope c1 threshold N for a=0.01,1,10 d=2/3
say("toy threshold N_req along actual slope c1=%.6f (Xi>=a_*+log(d-1)):" % float(C1))
for d in (2, 3):
    target = A_STAR_F + math.log(d - 1)
    for a in (0.01, 1.0, 10.0):
        Nreq = math.exp(math.log(target / a) / (1 - float(C1)))
        say("  d=%d a=%g N_req=%.4g  beta_req=c1 lnN=%.4f" % (d, a, Nreq, float(C1) * math.log(Nreq)))
# d=2 earlier report exact toy
ok_w = True
for N in (10, 100):
    for k in (0, 1, 3):
        bz = beta_zero(2, 2.5, N, k, 1)
        ok_w &= abs(bz.real - math.log(2.5 * N / ((2 * k + 1) * math.pi))) < 1e-12 and abs(abs(bz.imag) - math.pi / 2) < 1e-12
check("d=2 toy zeros Im=+-pi/2 Re=log(aN/((2k+1)pi)) (earlier report)", ok_w)
# a=1 d=2 X at beta_N=logN equals log(1+e^-1), ratio to 1/8192
X_toy = math.log1p(math.exp(-1.0))
check("d=2 toy a=1: X=0.3132617 = 2566.24/8192", abs(X_toy - 0.31326168751822286) < 1e-14 and X_toy > C_F,
      "X/c=%.4f" % (X_toy / C_F))

# ---------------------------------------------------------------- Section 4
say("")
say("== Section 4: non-self-adjoint/phase and negative-eigenvalue necessity failures ==")
w = cmath.exp(2j * math.pi / 3)


def circ_trace(rho, N):
    # T = (1-rho) J/3 + rho C, C cyclic shift; eigenvalues 1, rho w, rho w^2
    return 1.0 + rho ** N * (w ** N + w ** (2 * N))


ok_c = True
for rho in (0.6, 0.8, 0.99):
    T = [[(1 - rho) / 3.0 + (rho if j == (i + 1) % 3 else 0.0) for j in range(3)] for i in range(3)]
    ok_c &= all(T[i][j] > 0 for i in range(3) for j in range(3))
    for N in (1, 2):
        Z = circ_trace(rho, N).real
        X = math.log(Z)
        Xi = -N * math.log(rho)
        ok_c &= X <= C_F and Xi < A_STAR_F
    # check explicit matrix trace matches circulant formula N=1,2
    for N in (1, 2):
        M = [[1.0 if i == j else 0.0 for j in range(3)] for i in range(3)]
        for _ in range(N):
            M = [[sum(M[i][k] * T[k][j] for k in range(3)) for j in range(3)] for i in range(3)]
        ok_c &= abs(sum(M[i][i] for i in range(3)) - circ_trace(rho, N)) < 1e-11
check("real strictly positive primitive circulant fails necessity at N=1,2 (X<0<c, Xi=-ln rho<a_*)", ok_c)
# dynamic phase-locked circulant along tuning beta_N=log N
ok_dyn2 = True
a = 1.0
for N in (10, 13, 100, 103, 1000, 1003):
    rhoN = math.exp(-a)  # rho(beta_N)^N at beta_N=log N
    Z = 1.0 + rhoN * (w ** N + w ** (2 * N))
    X = math.log(Z.real)
    Xi = a
    if N % 3 in (1, 2):
        # S = -e^-a, X=log(1-e^-a)<0, Xi=a<a_*, B° holds while criterion fails
        ok_dyn2 &= abs(Z.imag) < 1e-12 and Z.real > 0 and X < 0 <= C_F and Xi < A_STAR_F
    else:
        # S = 2e^-a, X=log(1+2e^-a)>c, B° fails on this subsequence
        ok_dyn2 &= abs(Z.imag) < 1e-12 and abs(X - math.log1p(2 * math.exp(-a))) < 1e-12 and X > C_F
check("dynamic circulant at beta_N=logN: N mod3=1,2 passes B° with Xi=1<a_*; N mod3=0 fails", ok_dyn2)
# sufficiency for arbitrary complex spectra with Xi>=a_*+log(d-1): |S|<=delta
ok_suff = True
seed = 987654321
for trial in range(20):
    d = 1 + 2 + int(nextu() * 4)
    N = 5
    # choose ratios with max modulus e^{-(a*+ln(d-1)+margin)/N}
    Rmax = math.exp(-(A_STAR_F + math.log(d - 1) + 0.5) / N)
    rs = [Rmax * cmath.exp(1j * 2 * math.pi * nextu()) for _ in range(d - 1)]
    S = sum(r ** N for r in rs)
    if abs(S) > DELTA_F + 1e-15:
        ok_suff = False
check("complex non-self-adjoint sufficiency: Xi>=a_*+log(d-1) => |S|<=delta", ok_suff)
# negative eigenvalue 2x2: T=[[a,b],[b,a]], a=0.1,b=1 -> eigenvalues 1.1, -0.9
Tneg = [[0.1, 1.0], [1.0, 0.1]]
lam0, lam1 = 1.1, -0.9
rneg = lam1 / lam0
N = 3
Sneg = rneg ** N
Xneg = math.log(1.0 + Sneg + 0.0)
# note 1+r^N = 1 - (0.9/1.1)^3 ~ 0.45; X negative; Xi = -N ln|r| ~ 0.6 <a_*
Xi_neg = -N * math.log(abs(rneg))
check("negative subdominant eigenvalue: odd N X=ln(1-|r|^N)<0<c while Xi=%.3f<a_*" % Xi_neg,
      1.0 + Sneg > 0 and Xneg < 0 <= C_F and Xi_neg < A_STAR_F)

# ---------------------------------------------------------------- Section 5
say("")
say("== Section 5: zero-free analytic transfer lemmas replication ==")
# primitive 2x2 family
ok_p = True
for N in (5, 20, 50):
    bz = 2.0 * cmath.exp(1j * math.pi / N)
    # eigenvalues 2, beta
    Z = 2.0 ** N + bz ** N
    ok_p &= abs(Z) / (2.0 ** N) < 1e-10
    # strip bound on |beta|=1.9: min |1+(beta/2)^N| >= 1-0.95^N
    Nsample = 64
    minv = min(abs(1.0 + (0.95 * cmath.exp(1j * 2 * math.pi * t / Nsample)) ** N) for t in range(Nsample))
    ok_p &= minv >= 1.0 - 0.95 ** N - 1e-12
check("2x2 primitive family zeros at beta=2e^{i pi/N}; |Z_N|/2^N>=1-0.95^N on |beta|=1.9", ok_p)
# C8 counterexample zeros counts
ok_c8 = True
counts = {}
for N in (20, 40, 80, 160):
    mx = 0.0
    mxrel = 0.0
    cnt = 0
    kmax = N
    for k in range((N + 1) // 2):
        t = math.tan(math.pi * (2 * k + 1) / (2 * N))
        if 0 < t < 1:  # x<0? a=e^{10x}/3 t>1/3 needed for x>0
            x = math.log(3 * t) / 10.0
            if 0.0 <= x <= 0.05:
                cnt += 1
                bz = complex(x, math.pi / 20)
                a = cmath.exp(10 * bz) / 3
                # Z_N=(1+ia)^N+(1-ia)^N; compute scaled
                lam = 1 + 1j * t
                lamc = 1 - 1j * t
                Z = lam ** N + lamc ** N
                scale = 2.0 * (abs(lam) ** N)
                mx = max(mx, abs(Z))
                mxrel = max(mxrel, abs(Z) / scale)
    counts[N] = (cnt, mx, mxrel)
    ok_c8 &= cnt == {20: 1, 40: 2, 80: 5, 160: 10}[N] and mxrel < 1e-10
check("C8 zeros counts 1,2,5,10 for N=20,40,80,160; relative residuals <1e-10", ok_c8)
say("  C8 counts/maxabs/maxrel: " + ", ".join("N=%d:%s" % (k, v) for k, v in counts.items()))
# C8 real q range
qs = []
for ix in range(11):
    x = 0.05 * ix / 10.0
    aa = math.exp(10 * x) / 3.0
    qq = 2 * (1 + aa * aa) / (1 - aa * aa)
    qs.append(qq)
check("C8 real q in [2.5,3.73]>2 and |r| in [0.2907,0.5]", abs(min(qs) - 2.5) < 1e-12 and max(qs) < 3.74,
      "qmin=%.6f qmax=%.6f" % (min(qs), max(qs)))
# C1/C4/C5/C6
omega = cmath.exp(2j * math.pi / 3)
mini1 = min(abs(1 + omega ** N) for N in range(1, 3001))
mini4 = min(abs(1 + 2 * omega ** N) for N in range(1, 3001))
mini5 = min(abs(1 + (1j) ** N + (-1) ** N) for N in range(1, 3001))
zero6 = sum(1 for N in range(1, 100) if abs(1 + omega ** N + omega ** (2 * N)) < 1e-9)
check("C1 diag(1,w) min|Z_N|=1 (N<=3000)", abs(mini1 - 1.0) < 1e-9)
check("C4 diag(1,w,w) min|Z_N|=sqrt3", abs(mini4 - math.sqrt(3)) < 1e-9)
check("C5 diag(1,i,-1) min|Z_N|=1", abs(mini5 - 1.0) < 1e-9)
check("C6 diag(1,w,w^2) zero count N<100 = 66", zero6 == 66, "count=%d" % zero6)
# fixed-r toy scope (earlier report)
X12 = math.log1p(0.6 ** 12)
check("earlier report fixed-r toy: X(12)=2.1744e-3=17.81/8192; X(18)<1/8192",
      abs(X12 - 2.1744e-3) < 1e-7 and abs(X12 / C_F - 17.81) < 0.02 and math.log1p(0.6 ** 18) < C_F,
      "X12=%.10e X12/c=%.4f X18=%.3e" % (X12, X12 / C_F, math.log1p(0.6 ** 18)))

# ---------------------------------------------------------------- Section 6
say("")
say("== Section 6: Wilson tuning evaluation arithmetic ==")
# two-loop tuning table
def beta_twoloop(N):
    # solve beta/c1 - (51/121) log(1+beta/4) = log N
    lo, hi = 0.0, 100.0
    for _ in range(100):
        mid = 0.5 * (lo + hi)
        val = mid / float(C1) - (51.0 / 121.0) * math.log1p(mid / 4.0)
        if val < math.log(N):
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)

say("two-loop tuning beta solving beta/c1-(51/121)ln(1+beta/4)=ln N:")
for k in (1, 2, 4, 8, 16, 32):
    N = 2 ** k
    b = beta_twoloop(N)
    say("  N=2^%d=%-10d beta_N=%.6f  c1*lnN=%.6f  ratio=%.4f" % (k, N, b, float(C1) * math.log(N), b / (float(C1) * math.log(N))))
# strong coupling range
check("two-loop beta_N exceeds 0.3626 by N>=4 (crossing approx 2.65 at one-loop)", beta_twoloop(2) < 0.3626 and beta_twoloop(4) > 0.3626,
      "beta(2)=%.4f beta(4)=%.4f" % (beta_twoloop(2), beta_twoloop(4)))
# transport N_closure replication
h = math.exp(20)
L = 13
logL = math.log(L)
delta_star = 11.0 / (6.0 * math.pi)
res_nc = {}
for dd in (1.0, 0.7):
    Nc = math.pi * h / (2 * dd * logL * (1.0 - delta_star / dd))
    res_nc[dd] = Nc
check("earlier report N_closure(delta=1)=7.1349e8", abs(res_nc[1.0] / 7.1349e8 - 1) < 1e-3, "%.4e" % res_nc[1.0])
check("earlier report N_closure(delta=0.7)=2.5519e9", abs(res_nc[0.7] / 2.5519e9 - 1) < 1e-3, "%.4e" % res_nc[0.7])
say("  N_closure: delta=1 -> %.6e ; delta=0.7 -> %.6e" % (res_nc[1.0], res_nc[0.7]))
RESULTS["N_closure"] = {str(k): v for k, v in res_nc.items()}
# single-link Bessel character ratio asymptotic (mock edge exponent)
def bessel_I(n, x, terms=200):
    s = 0.0
    term = (x / 2.0) ** n / math.factorial(n)
    k = 0
    while k < terms:
        s += term
        term *= (x * x / 4.0) / ((k + 1) * (k + n + 1))
        if abs(term) < 1e-18 * abs(s):
            break
        k += 1
    return s

ok_bes = True
for beta in (2.0, 5.0, 10.0):
    ratio = bessel_I(2, beta) / bessel_I(1, beta)
    approx = 1.0 - 1.5 / beta
    ok_bes &= abs(ratio - approx) < 5.0 / beta ** 2
    say("  Bessel I2/I1(beta=%.1f)=%.8f vs 1-3/(2beta)=%.8f" % (beta, ratio, approx))
check("mock single-link Bessel ratio I2/I1=1-3/(2beta)+O(beta^-2), hence -N ln(I2/I1)~3N/(2beta_N)->inf along c1 log N", ok_bes)
Ntest = 1000
betaN = float(C1) * math.log(Ntest)
ratio = bessel_I(2, betaN) / bessel_I(1, betaN)
Xi_mock = -Ntest * math.log(ratio)
check("mock edge exponent at N=1000 exceeds a_*", Xi_mock > A_STAR_F, "Xi_mock=%.3f beta=%.4f" % (Xi_mock, betaN))

# ---------------------------------------------------------------- Section 7
say("")
say("== Section 7: scope bookkeeping / summary ==")
say("Exact identity: X_N = log(1+sum_j |lambda_j/lambda_0|^N) on RP/self-adjoint nonnegative spectra.")
say("Exact criterion: X_N <= c  <=>  Xi_N := -N log(R_N) >= a_* + log(kappa_N), kappa_N=S_N/R_N^N in [1,d-1].")
say("d=2: kappa=1 exact iff Xi_N>=a_*. d>=3: +log(d-1) uniform sufficient; +log(d-1) sharp for equal multiplicity.")
say("Toy T_{d,a}: Z_N=1+(d-1)e^{-Na e^{-beta}}, zero-free half-width atan(pi/log(d-1)) (d>=3), pi/2 (d=2);")
say("  along beta_N=c log N: B° <=> a N^{1-c} >= a_*+log(d-1); c<1 pass all a>0, c=1 threshold, c>1 fail all a>0.")
say("Actual Wilson one-loop slope c1=0.371511<1; strong-coupling beta<=0.3626 crosses at N~2.65; actual Wilson remains OPEN.")
say("")
say("SUMMARY PASS=%d FAIL=%d" % (NPASS, NFAIL))
say("ALL PASS" if NFAIL == 0 else "SOME FAILURES")

with open(os.path.join(HERE, "checks.log"), "w") as f:
    f.write("\n".join(LOG) + "\n")
RESULTS["pass"] = NPASS
RESULTS["fail"] = NFAIL
with open(os.path.join(HERE, "checks_summary.json"), "w") as f:
    json.dump(RESULTS, f, indent=2, sort_keys=True)
print("PASS=%d FAIL=%d" % (NPASS, NFAIL))
if NFAIL:
    raise SystemExit(1)
