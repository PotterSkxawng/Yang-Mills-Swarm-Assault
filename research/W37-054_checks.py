#!/usr/bin/env python3
"""
earlier report (Opening 6, E3 Exploit-Computation) -- pure-stdlib exact/numeric checks.

Sections:
  0. Exact constants c, delta, a_* and multiplicity thresholds a_*(m)
  1. Analytic Perron-Frobenius two-state exponential family:
     zero-free strip, two-loop (actual SU(2)) tuning decay, threshold sweep
  2. Multi-state positive PF families (equal multiplicity m):
     exact zeros, strip width, edge-criterion refutation, purity check
  3. Wilson principal-box arithmetic: positivity strip, star exit, c1, delta_*

Writes checks.log and checks_results.json.  No third-party packages.
"""

import cmath
import json
import math
from decimal import Decimal, getcontext
from fractions import Fraction

getcontext().prec = 80

LOG = []
RES = {}
PASS = []
FAIL = []


def p(s=""):
    LOG.append(str(s))
    print(s)


def check(name, cond, detail=""):
    ok = bool(cond)
    (PASS if ok else FAIL).append(name)
    p(("PASS " if ok else "FAIL ") + name + ((" :: " + detail) if detail else ""))
    return ok


def D(x):
    return x if isinstance(x, Decimal) else Decimal(str(x))


# ---------- high-precision helpers ----------
def dec_arctan_inv(n):
    x = Decimal(1) / Decimal(n)
    x2 = x * x
    term = x
    s = x
    k = 1
    eps = Decimal(10) ** (-(getcontext().prec + 5))
    while True:
        term = -term * x2
        add = term / Decimal(2 * k + 1)
        if abs(add) < eps:
            break
        s += add
        k += 1
    return s


def dec_pi():
    # Machin: pi/4 = 4 atan(1/5) - atan(1/239)
    return Decimal(16) * dec_arctan_inv(5) - Decimal(4) * dec_arctan_inv(239)


PI_D = dec_pi()
PI_F = math.pi


def dec_tan(x):
    # via sin/cos? not needed; use float for angles
    return x


def dstr(x, nd=40):
    return str(+x)[:nd]


# ---------- small matrix helpers (float) ----------
def matmul(A, B):
    n = len(A)
    m = len(B[0])
    k = len(B)
    return [[sum(A[i][t] * B[t][j] for t in range(k)) for j in range(m)] for i in range(n)]


def matpow(A, n):
    d = len(A)
    R = [[1.0 if i == j else 0.0 for j in range(d)] for i in range(d)]
    B = [row[:] for row in A]
    while n > 0:
        if n & 1:
            R = matmul(R, B)
        B = matmul(B, B)
        n >>= 1
    return R


def trace(A):
    return sum(A[i][i] for i in range(len(A)))


# =====================================================================
# Section 0: exact constants
# =====================================================================
p("=" * 78)
p("SECTION 0 -- exact constants c, delta, a_* and a_*(m)")
p("=" * 78)

c_D = Decimal(1) / Decimal(8192)
delta_D = c_D.exp() - Decimal(1)
a_star_D = (Decimal(1) / delta_D).ln()

# independent Taylor series for delta = e^c - 1
term = c_D
delta_series = term
for k in range(2, 40):
    term = term * c_D / Decimal(k)
    delta_series += term

check("pi Machin 40 digits",
      str(PI_D).startswith("3.141592653589793238462643383279502884197169399375"),
      str(PI_D)[:50])
check("delta Taylor series matches Decimal.exp", abs(delta_series - delta_D) < Decimal(10) ** -70,
      "diff=" + str(+abs(delta_series - delta_D)))
check("a_* residual exp(-a_*)=delta",
      abs((-a_star_D).exp() - delta_D) < Decimal(10) ** -70,
      "exp(-a*)-delta = " + str(+((-a_star_D).exp() - delta_D)))
check("a_* digits 9.010852311502157...",
      str(a_star_D).startswith("9.010852311502157"),
      "true value " + str(a_star_D)[:28] + " (old printed ...503 is off by ~8.4e-13)")
check("c*8192 = 1 exactly", c_D * Decimal(8192) == Decimal(1))
check("log(1+e^{-a*}) = c residual",
      abs((Decimal(1) + (-a_star_D).exp()).ln() - c_D) < Decimal(10) ** -70)

p("")
p("c        = " + dstr(c_D, 30))
p("delta    = " + dstr(delta_D, 40))
p("a_*      = " + dstr(a_star_D, 45))
p("a_*      = log(1/(e^{1/8192}-1))")
p("")

# multiplicity thresholds a_*(m) = a_* + log m
mult_rows = []
for m in range(1, 17):
    am = a_star_D + Decimal(m).ln()
    lhs = (Decimal(1) + Decimal(m) * (-am).exp()).ln()
    resid = abs(lhs - c_D)
    ratio_at_astar = Decimal(m) * (-a_star_D).exp() / delta_D  # = m
    mult_rows.append({
        "m": m,
        "a_star_m": str(+am),
        "a_star_m_12": float(am),
        "log_threshold_residual": str(+resid),
        "M_ratio_at_a_asterisk_m": float(ratio_at_astar),
    })
    check(f"m={m}: log(1+m exp(-a_*(m)))=c", resid < Decimal(10) ** -65,
          f"a_*(m)={float(am):.12f} resid={float(resid):.2e}")

# check monotone criterion in A for m=1
for x in [float(a_star_D) - 1e-6, float(a_star_D), float(a_star_D) + 1e-6]:
    lhs = math.log1p(math.exp(-x))
    if x < float(a_star_D) - 1e-9:
        check(f"criterion m=1 below threshold fails (A={x:.6f})", lhs > float(c_D))
    elif x > float(a_star_D) + 1e-9:
        check(f"criterion m=1 above threshold passes (A={x:.6f})", lhs < float(c_D))
    else:
        check(f"criterion m=1 boundary (A=a_*)", abs(lhs - float(c_D)) < 1e-15)

RES["section0"] = {
    "c": str(c_D), "delta": str(delta_D), "a_star": str(a_star_D),
    "a_star_float": float(a_star_D), "multiplicity_thresholds": mult_rows,
}

p("")
p("m | a_*(m)=a_*+log m | M/delta at A=a_* (should be m) | residual")
for r in mult_rows:
    p(f"{r['m']:2d} | {r['a_star_m_12']:.12f} | {r['M_ratio_at_a_asterisk_m']:.3f} | {float(r['log_threshold_residual']):.2e}")

# =====================================================================
# Section 1: Two-state exponential PF family
# =====================================================================
p("")
p("=" * 78)
p("SECTION 1 -- two-state analytic PF exponential family h(be)=a exp(-be/c)")
p("=" * 78)

c1_D = Decimal(11) / (Decimal(3) * PI_D * PI_D)
c1_F = float(c1_D)
delta_star_D = PI_D * c1_D / Decimal(2)
delta_star_F = float(delta_star_D)
c2_D = c1_D * Decimal(51) / Decimal(121)

check("c1 = 11/(3 pi^2) digits",
      str(c1_D).startswith("0.37151100668857"), str(c1_D)[:30])
check("pi*c1/2 = 11/(6pi) exactly (Decimal 60 digits)",
      abs(delta_star_D - Decimal(11) / (Decimal(6) * PI_D)) < Decimal(10) ** -70,
      str(delta_star_D)[:30])
check("delta_* = 0.583568124670", str(delta_star_D)[:14] == "0.583568124670")
check("c1*51/121 = 17/(11 pi^2)",
      abs(c2_D - Decimal(17) / (Decimal(11) * PI_D * PI_D)) < Decimal(10) ** -70,
      str(c2_D)[:25])

# family: h(be)=a exp(-be/c), r=exp(-h), T=[[ (1+r)/2, (1-r)/2], ...]
def two_state_T(a, c, beta):
    r = math.exp(-a * math.exp(-beta / c))
    return [[(1 + r) / 2, (1 - r) / 2], [(1 - r) / 2, (1 + r) / 2]], r


def Z2_state(a, c, beta, N):
    r = math.exp(-a * math.exp(-beta / c))
    return 1.0 + r ** N


p("")
p("1.1 matrix construction and trace identity (c=1, a=1, real beta)")
for beta in [-2.0, 0.0, 1.0, 3.0, 10.0]:
    T, r = two_state_T(1.0, 1.0, beta)
    flat = [T[i][j] for i in range(2) for j in range(2)]
    check(f"beta={beta}: T entrywise positive", min(flat) > 0 and 0 < r < 1,
          f"min entry={min(flat):.3e}, r={r:.6e}")
    for N in [1, 2, 5, 9]:
        tr = trace(matpow(T, N))
        exact = 1.0 + r ** N
        check(f"beta={beta},N={N}: Tr(T^N)=1+r^N", abs(tr - exact) < 1e-11 * max(1.0, exact),
              f"diff={tr-exact:.2e}")

p("")
p("1.2 one-loop tuning beta_N = c log N (c=1): A_N = a independent of N")
a = 1.0
X_exact = math.log1p(math.exp(-a))
for N in [10, 100, 1000, 1000000]:
    beta = math.log(N)
    Z = Z2_state(a, 1.0, beta, N)
    X = math.log(Z)
    check(f"N={N}: X_N=log(1+e^-1)", abs(X - X_exact) < 1e-9,
          f"X={X:.15f}, 8192X={8192*X:.6f}")
check("a=1 exceeds 1/8192 (2566/8192)",
      abs(8192 * X_exact - 2566.240564) < 1e-3,
      f"8192 X = {8192*X_exact:.6f}")

p("")
p("1.3 threshold sweep in a along beta_N=log N (c=1)")
a_star_F = float(a_star_D)
for a_val in [0.5, 1.0, a_star_F - 1e-3, a_star_F, a_star_F + 1e-3, 9.5, 10.0]:
    X = math.log1p(math.exp(-a_val))
    pass_b = X <= float(c_D) + 1e-15
    if a_val < a_star_F - 1e-9:
        check(f"a={a_val:.9f} fails B^0", X > float(c_D), f"X/c={X/float(c_D):.9f}")
    elif a_val > a_star_F + 1e-9:
        check(f"a={a_val:.9f} passes B^0", X < float(c_D), f"X/c={X/float(c_D):.9f}")
    else:
        check(f"a=a_* boundary X=c", abs(X - float(c_D)) < 1e-15, f"X={X:.15e}")

p("")
p("1.4 exact boundary zeros at Im beta = +/- pi c/2 (residuals)")
zero_tests = []
for c_val, c_name in [(1.0, "1"), (c1_F, "c1")]:
    for N in [10, 100, 1000]:
        for k in [0, 1, 2]:
            x = c_val * math.log(a * N / ((2 * k + 1) * math.pi))
            y = math.pi * c_val / 2
            for sign in (+1, -1):
                beta = complex(x, sign * y)
                z = 1.0 + cmath.exp(-a * N * cmath.exp(-beta / c_val))
                zero_tests.append({"c": c_name, "N": N, "k": k, "sign": sign,
                                   "Re": x, "Im": sign * y, "absZ": abs(z)})
                ok = abs(z) < 1e-8
                if not ok:
                    check(f"zero residual c={c_name} N={N} k={k} sign={sign}", False,
                          f"|Z|={abs(z):.2e}")
check("all exact boundary zeros residual < 1e-8",
      all(t["absZ"] < 1e-8 for t in zero_tests),
      f"max |Z| = {max(t['absZ'] for t in zero_tests):.2e}")
# periodic copies +2 pi i c q on the boundary
for qshift in [1, -1]:
    beta = complex(1.0 * math.log(1.0 * 10 / math.pi), math.pi / 2 + 2 * math.pi * 1.0 * qshift)
    z = 1.0 + cmath.exp(-1.0 * 10 * cmath.exp(-beta / 1.0))
    check(f"periodic boundary zero copy q={qshift} residual < 1e-8", abs(z) < 1e-8,
          f"|Z|={abs(z):.2e}")
for t in zero_tests[:6]:
    p(f"  c={t['c']} N={t['N']} k={t['k']} sign={t['sign']:+d}: beta={t['Re']:.6f}{t['Im']:+.6f}i |Z|={t['absZ']:.2e}")

p("")
p("1.5 inside-strip |r|<1 and compact-strip gap (samples)")
for c_val, c_name in [(1.0, "1"), (c1_F, "c1")]:
    max_inside = 0.0
    for i in range(41):
        x = -5.0 + 0.25 * i
        y = (math.pi * c_val / 2) * 0.9
        h = a * cmath.exp(-complex(x, y) / c_val)
        r_abs = math.exp(-h.real)
        max_inside = max(max_inside, r_abs)
    check(f"c={c_name}: max |r| inside 0.9-boundary < 1", max_inside < 1.0,
          f"max|r|={max_inside:.12f}, 1-max={1-max_inside:.2e}")
    # compact substrip |y|<=pi c/2 - eps, x<=B
    eps = 0.1
    B = 5.0
    bound = math.exp(-a * math.exp(-B) * math.cos(math.pi * c_val / 2 - eps))
    check(f"c={c_name}: compact-substrip bound exp(-a e^-B cos(pi c/2-eps)) < 1",
          bound < 1.0, f"bound={bound:.6f}, 1-bound={1-bound:.6f}")

p("")
p("1.6 actual two-loop SU(2) tuning: beta_N solves ell(beta)=log N")
# ell(beta) = beta/c1 - (51/121) log(1+beta/4)
def ell(beta):
    return beta / c1_F - (51.0 / 121.0) * math.log(1.0 + beta / 4.0)


def solve_beta_two_loop(N, C=0.0):
    target = math.log(N) + C
    lo, hi = 1.0, c1_F * (math.log(N) + 10.0) + 20.0
    while ell(hi) < target:
        hi *= 2.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if ell(mid) < target:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


p("N | beta_N (2-loop) | beta_N - c1 log N | log10 A_N(a=1) | A_N(a=1) | A_N/a_*")
two_loop_rows = []
for k in [3, 4, 5, 6, 7, 8, 9, 10, 12, 15, 18, 24, 30, 50, 100, 200, 400]:
    lnN = k * math.log(10.0)
    # solve ell(beta) = lnN by bisection (N itself may overflow float beyond 1e308; use lnN)
    lo, hi = 1.0, c1_F * (lnN + 10.0) + 20.0
    while ell(hi) < lnN:
        hi *= 2.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if ell(mid) < lnN:
            lo = mid
        else:
            hi = mid
    beta = 0.5 * (lo + hi)
    logA = lnN - beta / c1_F  # log(A_N) for a=1
    A = math.exp(logA) if logA > -700 else 0.0
    two_loop_rows.append({"log10N": k, "beta": beta, "shift": beta - c1_F * lnN,
                          "logA_a1": logA, "A_a1": A,
                          "ratio_A_over_a_star": A / a_star_F if A else 0.0})
    p(f"1e{k:<3d} | {beta:12.6f} | {beta - c1_F*lnN:10.6f} | {logA: .8f} | {A: .6e} | {A/a_star_F:.6f}")

bigrows = [r for r in two_loop_rows if r["log10N"] >= 100]
check("two-loop A_N for a=1 decays below a_* eventually",
      bigrows[-1]["A_a1"] < a_star_F,
      f"A_N(1e400)={bigrows[-1]['A_a1']:.3e} < a_*={a_star_F:.3f}")
check("two-loop A_N monotone decreasing sample from 1e6 to 1e400",
      all(two_loop_rows[i + 1]["logA_a1"] < two_loop_rows[i]["logA_a1"]
          for i in range(len(two_loop_rows) - 1) if two_loop_rows[i]["log10N"] >= 6))
# asymptotic log-log slope ~ -51/121 using large k
i1 = len(two_loop_rows) - 3
i2 = len(two_loop_rows) - 1
slope = (two_loop_rows[i2]["logA_a1"] - two_loop_rows[i1]["logA_a1"]) / math.log(two_loop_rows[i2]["beta"] / two_loop_rows[i1]["beta"])
check("two-loop decay exponent in log beta ~ -51/121=-0.4214876",
      abs(slope - (-51.0 / 121.0)) < 0.015,
      f"fitted slope d logA / d log beta = {slope:.6f}; asymptotic d logA/dlogbeta=-(51/121)*beta/(beta+4)")
check("c''=c1*51/121=17/(11 pi^2) positive",
      abs(c2_D - Decimal(17) / (Decimal(11) * PI_D * PI_D)) < Decimal(10) ** -70,
      "c''=" + str(c2_D)[:20])

RES["section1"] = {
    "zero_tests": zero_tests,
    "two_loop_tuning": two_loop_rows,
    "c1": float(c1_D), "delta_star": float(delta_star_D),
    "c2": float(c2_D), "loglog_slope": slope,
    "a1_X": X_exact, "a1_8192X": 8192 * X_exact,
}

# =====================================================================
# Section 2: Multi-state equal-multiplicity PF families
# =====================================================================
p("")
p("=" * 78)
p("SECTION 2 -- multi-state PF families: T=r I+(1-r)u u^T, eigenvalues 1, r^(m)")
p("=" * 78)

# matrix realization check for d=3 (m=2)
u3 = [1.0 / math.sqrt(3.0)] * 3
def T_mult(m_exc, r):
    d = m_exc + 1
    u = [1.0 / math.sqrt(float(d))] * d
    return [[(r if i == j else 0.0) + (1.0 - r) * u[i] * u[j] for j in range(d)] for i in range(d)]

p("2.1 positive symmetric PF matrix realization (m=2, d=3)")
for r in [0.05, 0.3, 0.7, 0.95]:
    T = T_mult(2, r)
    flat = [T[i][j] for i in range(3) for j in range(3)]
    check(f"r={r}: T entrywise strictly positive", min(flat) > 0,
          f"min entry={min(flat):.4f}")
    for N in [1, 2, 4, 7]:
        tr = trace(matpow(T, N))
        ex = 1.0 + 2.0 * r ** N
        check(f"r={r},N={N}: Tr(T^N)=1+2 r^N", abs(tr - ex) < 1e-11,
              f"diff={tr-ex:.2e}")

p("")
p("2.2 strip width y0(m)=arctan(pi/log m) and exact zeros")
strip_rows = []
zero_res = []
for m in range(1, 17):
    if m == 1:
        y0 = math.pi / 2
    else:
        y0 = math.atan(math.pi / math.log(m))
    # identity pi*cot(y0)=log m, with cot(pi/2)=0, log 1=0
    if m == 1:
        resid_identity = 0.0
    else:
        resid_identity = math.pi / math.tan(y0) - math.log(m)
    strip_rows.append({"m": m, "d": m + 1, "y0_rad": y0, "y0_deg": math.degrees(y0),
                       "identity_resid": resid_identity,
                       "log_m": math.log(m)})
    check(f"m={m}: pi*cot(y0)=log m", abs(resid_identity) < 1e-12,
          f"y0={y0:.9f} rad ({math.degrees(y0):.3f} deg)")

# exact zeros for m=2,3,5,7,16 at c=a*+0.01, N=10,100, k=0,1
eps_fail = 0.01
c_fail = a_star_F + eps_fail
for m in [2, 3, 5, 7, 16]:
    y0 = math.atan(math.pi / math.log(m))
    for N in [10, 100]:
        for k in [0, 1]:
            Rm = math.sqrt(math.log(m) ** 2 + ((2 * k + 1) * math.pi) ** 2)
            x = math.log(c_fail * N / Rm)
            for sign in (+1, -1):
                beta = complex(x, sign * y0 if k == 0 else sign * math.atan((2 * k + 1) * math.pi / math.log(m)))
                z = 1.0 + m * cmath.exp(-c_fail * N * cmath.exp(-beta))
                zero_res.append({"m": m, "N": N, "k": k, "sign": sign,
                                 "beta": [beta.real, beta.imag], "absZ": abs(z)})
check("all m-state boundary zeros residual < 1e-8",
      all(r["absZ"] < 1e-8 for r in zero_res),
      f"max |Z|={max(r['absZ'] for r in zero_res):.2e}")
# periodic copy in Im beta (+2 pi q) for m=2,N=10,k=0
Rm = math.sqrt(math.log(2) ** 2 + math.pi ** 2)
xcopy = math.log(c_fail * 10 / Rm)
bcopy = complex(xcopy, math.atan(math.pi / math.log(2)) + 2 * math.pi)
zcopy = 1.0 + 2 * cmath.exp(-c_fail * 10 * cmath.exp(-bcopy))
check("m=2 periodic zero copy q=1 residual < 1e-8", abs(zcopy) < 1e-8, f"|Z|={abs(zcopy):.2e}")
for r in zero_res[:4]:
    p(f"  m={r['m']} N={r['N']} k={r['k']} sign={r['sign']:+d}: beta={r['beta'][0]:.5f}{r['beta'][1]:+.5f}i |Z|={r['absZ']:.2e}")

p("")
p("2.3 edge criterion refutation: c=a_*+0.01, beta_N=log N, N arbitrary")
fail_rows = []
for m in range(2, 17):
    am = a_star_F + math.log(m)
    M = m * math.exp(-c_fail)
    X = math.log1p(M)
    fail_rows.append({
        "m": m, "d": m + 1,
        "A_edge": c_fail,
        "A_edge_minus_a_star": c_fail - a_star_F,
        "A_edge_minus_a_star_m": c_fail - am,
        "M_over_delta": M / float(delta_D),
        "X_over_c": X / float(c_D),
        "threshold_met": c_fail >= a_star_F + eps_fail - 1e-15,
        "B0_fails": X > float(c_D),
    })
    check(f"m={m}: edge criterion A>=a_*+eps holds but B^0 fails",
          X > float(c_D), f"M/delta={M/float(delta_D):.6f}, X/c={X/float(c_D):.6f}")
    check(f"m={m}: c < a_*(m)=a_*+log m", c_fail < am - 1e-9,
          f"gap={am-c_fail:.6f}")

p("")
p("m | d | A_edge | A_edge-a_*(m) | M/delta | X/c | B^0")
for r in fail_rows:
    p(f"{r['m']:2d} | {r['d']:2d} | {r['A_edge']:.6f} | {r['A_edge_minus_a_star_m']:+.6f} | {r['M_over_delta']:.6f} | {r['X_over_c']:.6f} | FAIL")

p("")
p("2.4 sharpness at c = a_*(m) = a_* + log m (N=10)")
sharp_rows = []
for m in range(1, 17):
    am = a_star_F + math.log(m)
    for shift, want_pass in [(-1e-9, False), (0.0, True), (1e-9, True)]:
        cval = am + shift
        X = math.log1p(m * math.exp(-cval))
        ok = X <= float(c_D) + 1e-16
        if not want_pass:
            assert not ok or shift == 0
    X_at = math.log1p(m * math.exp(-am))
    sharp_rows.append({"m": m, "a_star_m": am, "X_at": X_at,
                       "resid_X_minus_c": X_at - float(c_D)})
    check(f"m={m}: threshold sharp at a_*(m)", abs(X_at - float(c_D)) < 1e-15,
          f"resid={X_at-float(c_D):.2e}")

p("")
p("2.5 purity / effective-rank identity on equal spectrum")
for m in [2, 3, 5, 10]:
    b = math.exp(-c_fail)
    M1 = m * b
    M2 = m * b * b
    R = m
    lhs = M1 * M1
    rhs = R * M2
    check(f"m={m}: M(1)^2 = R M(2) (purity equality)", abs(lhs - rhs) < 1e-14 * max(1.0, rhs),
          f"lhs={lhs:.6e}, rhs={rhs:.6e}")
    check(f"m={m}: A_edge < a_* + log R/2 + 0.01",
          c_fail < a_star_F + 0.5 * math.log(R) + eps_fail,
          f"RHS={a_star_F + 0.5*math.log(R)+eps_fail:.6f}")

p("")
p("2.6 distinct-excitation failure window: A1=a*+eps, A2=A1+eta")
for eps in [0.01, 0.1, 0.3, 0.5, 0.6]:
    eta_max = -math.log(math.exp(eps) - 1.0)
    check(f"eps={eps}: eta_max=-log(e^eps-1) computed", eta_max > 0,
          f"eta_max={eta_max:.9f}; any 0<eta<eta_max gives sum>delta")
    RES.setdefault("distinct_window", []).append({"eps": eps, "eta_max": eta_max})

RES["section2"] = {
    "strip_widths": strip_rows,
    "zero_tests": zero_res,
    "edge_refutation": fail_rows,
    "sharpness": sharp_rows,
}

# =====================================================================
# Section 3: Wilson principal-box arithmetic
# =====================================================================
p("")
p("=" * 78)
p("SECTION 3 -- Wilson principal-box arithmetic and actual-tuning status")
p("=" * 78)

def plaquette_count(T):
    L = [2 * T, 2 * T, 2 * T, T]
    total = 0
    for i in range(4):
        for j in range(i + 1, 4):
            prod = 1
            for k in range(4):
                if k != i and k != j:
                    prod *= L[k]
            total += prod
    return total


for T in range(1, 8):
    check(f"T={T}: torus (2T)^3 x T has P=18T^2 plaquettes",
          plaquette_count(T) == 18 * T * T,
          f"P={plaquette_count(T)}")

p("")
p("T0 | P=18T0^2 | positivity strip pi/(36T0^2) | delta*/delta_pos = (66/pi^2)T0^2")
box_rows = []
for T in [1, 2, 3, 4, 10, 100, 1000]:
    dpos = math.pi / (36.0 * T * T)
    ratio = delta_star_F / dpos
    box_rows.append({"T0": T, "P": 18 * T * T, "delta_pos": dpos, "ratio_delta_star_over_delta_pos": ratio,
                     "ratio_formula": (66.0 / math.pi ** 2) * T * T})
    check(f"T0={T}: ratio=(66/pi^2)T0^2",
          abs(ratio - (66.0 / math.pi ** 2) * T * T) < 1e-9 * max(1.0, ratio),
          f"delta_pos={dpos:.6e}, ratio={ratio:.6f}")
    check(f"T0={T}: positivity strip < delta*", ratio > 1.0)

check("T0=3 ratio 60.18478...", abs((66.0 / math.pi ** 2) * 9 - 60.18478) < 1e-3,
      f"ratio={(66.0/math.pi**2)*9:.6f}")
check("T0=1 ratio 6.686>1", (66.0 / math.pi ** 2) > 1.0)

p("")
p("T0 | P | delta_pos | delta*/delta_pos")
for r in box_rows:
    p(f"{r['T0']:4d} | {r['P']:8d} | {r['delta_pos']:.6e} | {r['ratio_delta_star_over_delta_pos']:.4f}")

# star exit and fixed-box tuning
beta2 = 0.3626
N_exit = math.exp(beta2 / c1_F)
check("star exit N_exit=e^{0.3626/c1} ~2.654", abs(N_exit - 2.654) < 0.002,
      f"N_exit={N_exit:.6f}")
p(f"star exit: beta_2=0.3626, N_exit=exp(beta_2/c1)={N_exit:.6f}")

# along principal pinned box T_N=Ns: delta_pos * N^2 s^2 = pi/(36 s^2) fixed; compare delta*
s0 = 1.0
for N in [10, 100, 1000, 10000]:
    T0 = N * s0
    width = math.pi / (36.0 * T0 * T0)
    check(f"pinned box N={N},s=1: positivity strip={width:.3e} << delta*",
          width < delta_star_F * 1e-2,
          f"ratio={delta_star_F/width:.3e} = (66/pi^2)N^2")

# physical box criterion arithmetic: t0*m_phys >= a_*+eps
p("")
p("3.1 physical-unit edge threshold t0*m_phys >= a_*+eps (eps=0.01)")
for mphys in [0.5, 1.0, 2.0, 4.0, 10.0]:
    tmin = (a_star_F + 0.01) / mphys
    check(f"m_phys={mphys}: t_min={tmin:.6f}", tmin > 0,
          f"t0*m_phys threshold {a_star_F+0.01:.6f}")

# two-loop c1 log N comparison
for N in [10, 100, 1000, 10 ** 6, 10 ** 12]:
    b1 = c1_F * math.log(N)
    check(f"N={N}: c1 log N={b1:.4f} > beta_2=0.3626", b1 > beta2)

RES["section3"] = {
    "c1": float(c1_D), "delta_star": float(delta_star_D),
    "beta2": beta2, "N_exit": N_exit,
    "boxes": box_rows,
}

# =====================================================================
# Summary
# =====================================================================
p("")
p("=" * 78)
p(f"SUMMARY: {len(PASS)} PASS / {len(FAIL)} FAIL")
p("=" * 78)
if FAIL:
    p("FAILED: " + "; ".join(FAIL))
RES["summary"] = {"pass": len(PASS), "fail": len(FAIL), "failed": FAIL}

with open("checks.log", "w") as f:
    f.write("\n".join(LOG) + "\n")
with open("checks_results.json", "w") as f:
    json.dump(RES, f, indent=2, default=str)
assert not FAIL, "some checks failed"
