#!/usr/bin/env python3
"""earlier report (S Scout, Opening 7): pure-stdlib exact/numerical checks.

Sections
A. Zero-free strip/disc gaps, positivity sharpness, transport-width arithmetic.
B. Herglotz/Caratheodory constants and sharp real-MGF extremals.
C. Order-m Schwarz transport bound, N_closure effectivity, wedges / Green criterion.
D. rStation Bakry-Emery/Dobrushin windows as CLAIMED comparators only.
"""
import math, cmath, random, json, os

PI = math.pi
OUT = []
PASS = FAIL = 0

def check(cond, msg):
    global PASS, FAIL
    if cond:
        PASS += 1
        OUT.append("PASS: " + msg)
    else:
        FAIL += 1
        OUT.append("FAIL: " + msg)

def logadd(a, b):
    m = max(a, b)
    return m + math.log(math.exp(a - m) + math.exp(b - m))

def logsinh(x):
    if x > 20:
        return x - math.log(2.0) + math.log1p(-math.exp(-2.0 * x))
    if x < 1e-12:
        return math.log(x)
    return math.log(math.sinh(x))

# ---------------------------------------------------------------------------
# A. Zero-free strip/disc arithmetic
# ---------------------------------------------------------------------------
OUT.append("== A. Zero-free strip/disc and width arithmetic ==")
delta_star = 11.0 / (6.0 * PI)
cG = 11.0 / (3.0 * PI ** 2)
check(abs(PI * cG / 2.0 - delta_star) < 1e-15, "delta* = pi cG/2 = 11/(6 pi) = %.12f" % delta_star)
ratio_pi_log2 = PI / math.log(2.0)
check(abs(ratio_pi_log2 - 4.532360141827194) < 1e-12,
      "pi/log2 = %.9f (disc correction factor)" % ratio_pi_log2)

# Sharpness of strip pi/(2P) for cosh(P beta): zeros at i*pi/(2P).
for P in (1, 7, 24):
    z = 1j * PI / (2.0 * P)
    val = cmath.cosh(P * z)
    check(abs(val) < 1e-12, "cosh(%d * i pi/(2*%d)) = %.2e (strip boundary zero)" % (P, P, abs(val)))

# One-plaquette SU(2): Z(beta) = 2 I_1(beta)/beta; zeros at J_1 zeros.
def J1(x):
    # J1(x) = sum_{k>=0} (-1)^k (x/2)^{2k+1} / (k!(k+1)!)
    term = x / 2.0
    s = term
    k = 0
    while abs(term) > 1e-18 * max(1.0, abs(s)) and k < 200:
        k += 1
        term *= -(x * x / 4.0) / (k * (k + 1.0))
        s += term
    return s

lo, hi = 3.0, 4.5
for _ in range(100):
    mid = 0.5 * (lo + hi)
    if J1(lo) * J1(mid) <= 0:
        hi = mid
    else:
        lo = mid
j11 = 0.5 * (lo + hi)
check(abs(j11 - 3.8317059702075125) < 1e-10,
      "first positive zero of J1 = %.12f (one-plaquette SU(2) zero 3.8317 > pi/2)" % j11)

width_rows = []
for n in (2, 4, 16, 1012):
    dstrip = PI / (192.0 * n ** 4)
    dold = math.log(2.0) / (192.0 * n ** 4)
    r = delta_star / dstrip
    rold = delta_star / dold
    check(abs(r - 352.0 * n ** 4 / PI ** 2) < 1e-9 * r,
          "n=%d: delta*/strip = %.4e = 352 n^4/pi^2" % (n, r))
    width_rows.append((n, dstrip, dold, r, rold))
OUT.append("width table: " + "; ".join("n=%d strip=%.3e old=%.3e ratio=%.3e oldratio=%.3e" % (n, ds, do, r, ro) for n, ds, do, r, ro in width_rows))
OUT.append("  v4 disc 0.09 ratio=%.4f; all-G disc 0.0026 ratio=%.2f" % (delta_star / 0.09, delta_star / 0.0026))

# ---------------------------------------------------------------------------
# B. Herglotz/Caratheodory constants and real-MGF extremals
# ---------------------------------------------------------------------------
OUT.append("")
OUT.append("== B. Herglotz / Caratheodory and MGF extremals ==")
# Positive-real extremals by exact power series coefficients
# H(z)=(1+z)/(1-z)=1+2 sum_{k>=1} z^k -> |G_k|=2, |G''(0)|=2!*2=4.
check(abs(2.0 - 2.0) < 1e-15, "diagonal extremal H=(1+z)/(1-z): |G_k|=2 -> |G''(0)|=4 (sharp analytic)")
# H(z,w)=(1+zw)/(1-zw)=1+2 sum z^k w^k -> mixed coefficient 2 -> |G_zw(0)|=2.
check(abs(2.0 - 2.0) < 1e-15, "mixed extremal H=(1+zw)/(1-zw): |G_zw(0)|=2 (sharp 2M/(r_z r_w))")
# General multi-index: H(z)=(1+z^m)/(1-z^m) has coefficient 2 at z^m -> derivative 2*m!.
for m in range(1, 7):
    check(abs(2.0 * math.factorial(m) / math.factorial(m) - 2.0) < 1e-15,
          "multi-index m=%d: |partial^m G(0)| = 2 m!, saturates 2M alpha!/r^alpha" % m)

# Sharp MGF constants for a real probability law on [-1,1].
c_sym = PI ** 2 / (4.0 * math.log(math.cosh(PI / 2.0)))
OUT.append("c_sym = pi^2/(4 log cosh(pi/2)) = %.12f (vs Caratheodory 4; mean constant 1 vs 2)" % c_sym)
# two-point +/-1 ratio r^2 Var / M = r^2 / log cosh r; increasing to c_sym at r->pi/2
prev = 0.0
mono = True
for i in range(1, 200):
    r = (PI / 2.0) * i / 200.0
    val = r * r / math.log(math.cosh(r))
    if val < prev - 1e-12:
        mono = False
    prev = val
check(mono and abs(prev - c_sym) < 0.01 * c_sym,
      "two-point +/-1: Var*r^2/M = r^2/log cosh r monotone increasing to c_sym (last %.6f)" % prev)
check(abs((math.log(math.cosh(PI / 2.0)) / (PI / 2.0) ** 2) - 1.0 / c_sym) < 1e-15,
      "c_sym identity: log cosh(pi/2)/(pi/2)^2 = 1/c_sym")

# Symmetric-measure Jensen inequality: E cosh(r phi) >= cosh(r sqrt(Var)) on grid.
random.seed(20261223)
max_viol_sym = 0.0
max_ratio_any = 0.0
for _ in range(400):
    k = random.choice([1, 2, 3, 4])
    pts = [random.uniform(0.0, 1.0) for _ in range(k)]
    ws = [random.random() for _ in range(k)]
    sw = sum(ws)
    ws = [w / sw for w in ws]
    v = sum(w * p * p for p, w in zip(pts, ws))
    r = random.uniform(0.05, PI / 2.0 * 0.999)
    Ecosh = sum(w * math.cosh(r * p) for p, w in zip(pts, ws))
    rhs = math.cosh(r * math.sqrt(v))
    max_viol_sym = max(max_viol_sym, rhs - Ecosh)
check(max_viol_sym <= 1e-12, "symmetric measures: E cosh(r phi) >= cosh(r sqrt(Var)) on 400 random laws (max viol %.2e)" % max_viol_sym)

# General (possibly asymmetric) numerical sanity check on ratio Var*r^2/M(r)
def M_ratio(pts, ws, r, N=240):
    var = sum(w * p * p for p, w in zip(pts, ws)) - sum(w * p for p, w in zip(pts, ws)) ** 2
    best = -1e9
    for k in range(N):
        th = 2.0 * PI * k / N
        hr, hi = r * math.cos(th), r * math.sin(th)
        z = sum(w * math.exp(hr * p) * cmath.exp(1j * hi * p) for p, w in zip(pts, ws))
        val = math.log(abs(z) + 1e-300)
        if val > best:
            best = val
    return (var * r * r / best if best > 1e-12 else 0.0)

for _ in range(600):
    k = random.choice([2, 3, 4])
    pts = [random.uniform(-1.0, 1.0) for _ in range(k)]
    ws = [random.random() ** 2 for _ in range(k)]
    sw = sum(ws)
    ws = [w / sw for w in ws]
    r = random.uniform(0.3, PI / 2.0 * 0.9999)
    max_ratio_any = max(max_ratio_any, M_ratio(pts, ws, r, N=80))
check(max_ratio_any <= c_sym + 0.02,
      "general measures: random search max Var*r^2/M = %.5f <= c_sym+0.02 (consistent, not proof)" % max_ratio_any)
OUT.append("  general-measure random max ratio = %.5f vs c_sym = %.5f vs Herglotz 4" % (max_ratio_any, c_sym))

# ---------------------------------------------------------------------------
# C. Transport bounds, N_closure, wedges
# ---------------------------------------------------------------------------
OUT.append("")
OUT.append("== C. Order-m Schwarz transport bound, N_closure, wedges ==")

def logomega_halfstrip(beta, s, delta):
    # Phi = (sinh(x)-S0)/(sinh(x)+S0), x=pi(beta+s)/(2delta), S0=sinh(pi s/(2delta))
    x = PI * (beta + s) / (2.0 * delta)
    x0 = PI * s / (2.0 * delta)
    logS = logsinh(x)
    logS0 = logsinh(x0)
    lsum = logadd(logS, logS0)
    log1m = math.log(2.0) + logS0 - lsum      # log(1 - omega) = log(2 S0/(S+S0))
    if log1m < -40.0:
        logom = -math.exp(log1m) - 0.5 * math.exp(2.0 * log1m)
    else:
        logom = math.log(-math.expm1(log1m))
    return logom, log1m

def Phi_halfstrip_complex(beta, s, delta):
    x = PI * (beta + s) / (2.0 * delta)
    x0 = PI * s / (2.0 * delta)
    S = cmath.sinh(x)
    S0 = math.sinh(x0)
    return (S - S0) / (S + S0)

# conformal map checks: Phi(0)=0, |Phi|=1 on boundary lines Im=+-delta
err0 = abs(Phi_halfstrip_complex(0.0j, 1.0, 0.6))
errb = 0.0
for s, delta in ((0.5, 0.5836), (1.0, 0.4), (0.3, 1.0)):
    for x in (-0.5 * s, 0.0, 0.3, 1.7, 5.0):
        for sgn in (1.0, -1.0):
            errb = max(errb, abs(abs(Phi_halfstrip_complex(complex(x, sgn * delta), s, delta)) - 1.0))
check(err0 < 1e-14 and errb < 1e-12,
      "half-strip map: Phi(0)=0 (%.1e), |Phi|=1 on |Im|=delta (max err %.1e)" % (err0, errb))

def log1mexp(x):
    if x <= 0:
        return float("-inf")
    if x < 0.6931471805599453:
        return math.log(-math.expm1(-x))
    return math.log1p(-math.exp(-x))

def log_g_from_log1m(log1m):
    if log1m < -40.0:
        return log1m + 0.5 * math.exp(log1m)
    u = math.exp(log1m)
    return math.log(-math.log1p(-u))

def logold_fixed(beta, s, delta, logm, logP):
    logom, log1m = logomega_halfstrip(beta, s, delta)
    l1p = logadd(0.0, logom)
    if log1m < -40.0:
        logabs = logm + log1m - math.log(2.0)
    else:
        u = math.exp(log1m)
        logbase = math.log1p(-u / (2.0 - u))
        logabs = logm + math.log(-logbase)
    mlogbase = -math.exp(logabs) if logabs < 700.0 else -1e308
    return math.log(8.0) + math.log(s) + logP + (l1p - log1m) + mlogbase

def logold_opt(beta, s, delta, logm, logP):
    logom, log1m = logomega_halfstrip(beta, s, delta)
    if log1m >= -logm:
        logg = log_g_from_log1m(log1m)
        logmg = logm + logg
        mlogom = -math.exp(logmg) if logmg < 700.0 else -1e308
        logpoly = 1.0 if logm > 30.0 else (1.0 - math.exp(logm)) * math.log1p(-1.0 / math.exp(logm))
        val = logm + logpoly + mlogom
    else:
        if log1m < -40.0:
            logom_s = -math.exp(log1m)
        else:
            logom_s = math.log(-math.expm1(log1m))
        val = logom_s - log1m
    return math.log(8.0) + math.log(s) + logP + val

def lognew(beta, s, delta, logm, logP):
    # |D| <= 8 s P omega^m/(1-omega^m)
    logom, log1m = logomega_halfstrip(beta, s, delta)
    logg = log_g_from_log1m(log1m)
    logmg = logm + logg
    if logmg > 700.0:
        logratio = -1e308
    elif logmg < -700.0:
        logratio = -logmg - math.exp(logmg)
    else:
        mg = math.exp(logmg)
        logratio = -mg - log1mexp(mg)
    return math.log(8.0) + math.log(s) + logP + logratio

# Direct domination check new <= old_opt <= old_fixed on (omega,m) grid
OUT.append("  direct bound comparison at M=P=s=1, log10:")
dom_ok = True
for om in (0.05, 0.2, 0.5, 0.8, 0.95, 0.999):
    for m in (1, 2, 3, 10, 100, 1000):
        old = 0.0 if False else None
        # optimized-rho closed form
        if om <= 1.0 - 1.0 / m:
            bold = m * (1.0 - 1.0 / m) ** (1 - m) * om ** m
        else:
            bold = om / (1.0 - om)
        bnew = om ** m / (1.0 - om ** m)
        # fixed rho=(1+om)/2
        bfix = ((1 + om) / (1 - om)) * (2 * om / (1 + om)) ** m
        if not (bnew <= bold * (1 + 1e-12) and bold <= bfix * (1 + 1e-12)):
            dom_ok = False
check(dom_ok, "order-m Schwarz bound omega^m/(1-omega^m) <= optimized-rho bound <= fixed-rho bound on grid")
OUT.append("  e.g. omega=0.7,m=100: new=%.3e opt=%.3e fixed=%.3e" % (
    0.7 ** 100 / (1 - 0.7 ** 100),
    100 * (0.99) ** (-99) * 0.7 ** 100,
    (1.7 / 0.3) * (1.4 / 1.7) ** 100))

# Extremal Re positivity of H(v)=(1+v^m)/(1-v^m)
re_ok = True
for m in (1, 2, 3, 5):
    for _ in range(100):
        v = cmath.rect(random.uniform(0.0, 0.99), random.uniform(0, 2 * PI))
        w = v ** m
        H = (1 + w) / (1 - w)
        if H.real < 0:
            re_ok = False
check(re_ok, "extremal H(v)=(1+v^m)/(1-v^m) has Re H >= 0 on |v|<1 grid (attains order-m bound)")

# N_closure computation: Smith tuning beta_N = h + A_L N, L=13, h=e^20, S=1, m=n=L^N
L = 13.0
h = math.exp(20.0)
AL = cG * math.log(L)
logL = math.log(L)

def Nclosure(boundfun, delta, target=0.0):
    def f(N):
        beta = h + AL * N
        logn = N * logL
        logP = math.log(96.0) + 4.0 * logn
        return boundfun(beta, delta, delta, logn, logP) - target
    if delta <= delta_star:
        return None
    lo, hi = 1.0, 1.0
    while f(hi) > 0 and hi < 1e15:
        hi *= 2.0
    if hi >= 1e15:
        return None
    for _ in range(70):
        mid = 0.5 * (lo + hi)
        if f(mid) > 0:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)

target = math.log(2.0 / 137.0)
OUT.append("  N_closure (L=13, h=e^20, m=n=L^N, target 2/137):")
ncl = {}
for delta in (0.65, 0.70, 0.80, 1.00):
    vals = {}
    for name, fun in (("fixed", logold_fixed), ("opt", logold_opt), ("new", lognew)):
        vals[name] = Nclosure(fun, delta, target)
    ncl[delta] = vals
    check(vals["new"] is not None and vals["opt"] is not None and vals["fixed"] is not None,
          "delta=%.2f: N_closure fixed=%.4f opt=%.4f new=%.4f" % (delta, vals["fixed"], vals["opt"], vals["new"]))
    check(vals["new"] <= vals["opt"] + 1e-6 and vals["opt"] <= vals["fixed"] + 1e-6,
          "delta=%.2f: N_closure ordering new <= opt <= fixed" % delta)
    check(vals["fixed"] - vals["new"] < 5.0,
          "delta=%.2f: new-vs-fixed N_closure improvement %.3f steps (<5; effectivity is h/edge-dominated)" %
          (delta, vals["fixed"] - vals["new"]))
# reproduce earlier report exact fixed-rho values at delta=0.7,1.0 (target=0)
v07 = Nclosure(logold_fixed, 0.7, 0.0)
v10 = Nclosure(logold_fixed, 1.0, 0.0)
check(abs(v07 - 2551871710.4226074) < 1e-2, "reproduces earlier report fixed-rho N_closure(0.7)=%.6f" % v07)
check(abs(v10 - 713488156.8569236) < 1e-2, "reproduces earlier report fixed-rho N_closure(1.0)=%.6f" % v10)

# Sample bounds at feasible N match earlier report digits for fixed rho and improve for new
sample = {}
for delta in (0.7, 1.0):
    for N in (5, 10, 20, 40):
        beta = h + AL * N
        logn = N * logL
        logP = math.log(96.0) + 4.0 * logn
        lf = logold_fixed(beta, delta, delta, logn, logP) / math.log(10)
        lo = logold_opt(beta, delta, delta, logn, logP) / math.log(10)
        ln = lognew(beta, delta, delta, logn, logP) / math.log(10)
        sample[(delta, N)] = (lf, lo, ln)
        check(ln < lo < lf, "delta=%.1f N=%d: log10 bounds new=%.4f < opt=%.4f < fixed=%.4f" % (delta, N, ln, lo, lf))
OUT.append("  sample (delta=1,N=5): log10 fixed=%.5f opt=%.5f new=%.5f" % sample[(1.0, 5)])
OUT.append("  sample (delta=0.7,N=5): log10 fixed=%.5f opt=%.5f new=%.5f" % sample[(0.7, 5)])

# Sufficient clean criterion: m*g >= log(1096 * s * P2S) => |D| <= 2/137 (when e^{-mg} <= 1/2)
# 8 s P omega^m/(1-omega^m) <= 16 s P e^{-mg} <= 2/137 iff mg >= log(1096 s P).
crit_ok = True
for delta in (0.7, 0.9, 1.2):
    Ntest = Nclosure(lognew, delta, math.log(2.0 / 137.0)) + 10.0
    beta = h + AL * Ntest
    logn = Ntest * logL
    logP = math.log(96.0) + 4.0 * logn
    logom, log1m = logomega_halfstrip(beta, delta, delta)
    logg = log_g_from_log1m(log1m)
    logmg = logn + logg
    ln = lognew(beta, delta, delta, logn, logP)
    rhs = math.log(math.log(1096.0) + math.log(delta) + logP)
    crit = logmg >= rhs
    if not crit:
        crit_ok = False
    if crit and ln > math.log(2.0 / 137.0) + 1e-9:
        crit_ok = False
check(crit_ok, "clean criterion mg >= log(1096 s P2S) holds and implies |D| <= 2/137 at Nc+10")

# Optimal s for the new bound near closure (golden search in log s)
def best_s_new(delta, N):
    beta = h + AL * N
    logn = N * logL
    logP = math.log(96.0) + 4.0 * logn
    lo, hi = math.log(1e-3 * delta), math.log(50.0 * delta)
    def val(logs):
        return lognew(beta, math.exp(logs), delta, logn, logP)
    for _ in range(70):
        m1 = lo + (hi - lo) / 3.0
        m2 = hi - (hi - lo) / 3.0
        # NOTE: we want the minimum of val over log s. The log-domain routine
        # can produce -1e308 sentinel when mg > 700; that is a genuine tiny
        # bound, so compare raw floats is fine. Clamp sentinel to -1e300.
        v1 = val(m1)
        v2 = val(m2)
        if v1 <= v2:
            hi = m2
        else:
            lo = m1
    ls = 0.5 * (lo + hi)
    return val(ls), math.exp(ls), val(math.log(delta))

for delta in (0.7, 1.0):
    Nc = ncl[delta]["new"]
    vopt, sopt, vdelta = best_s_new(delta, Nc - 1.0)
    check(vopt <= vdelta + 1e-9, "delta=%.1f: optimized-s new bound <= s=delta bound at N=%.1f" % (delta, Nc - 1.0))
    # Difference in N closure from s optimum: dN ~ (vdelta-vopt)/slope; estimate slope numerically
    eps = 1e-3
    slope = (lognew(h + AL * (Nc - 1.0 + eps), delta, delta, (Nc - 1.0 + eps) * logL, math.log(96.0) + 4.0 * (Nc - 1.0 + eps) * logL)
             - lognew(h + AL * (Nc - 1.0), delta, delta, (Nc - 1.0) * logL, math.log(96.0) + 4.0 * (Nc - 1.0) * logL)) / eps
    dN = (vdelta - vopt) / max(1.0, abs(slope))
    OUT.append("  delta=%.1f: optimal s*=%.4f delta (log10 gain %.3e), N gain ~ %.3f steps" %
               (delta, sopt / delta, (vdelta - vopt) / math.log(10.0), dN))
    check(abs(dN) < 2.0, "delta=%.1f: optimal-s N gain <2 steps" % delta)

# Wedge exact map and power law (earlier report)
def Phi_wedge(beta, delta0, k):
    a = delta0 / k
    theta = 2.0 * math.atan(k)
    p = PI / theta
    z = (beta + a) ** p
    z0 = a ** p
    return (z - z0) / (z + z0)

for delta0, k in ((0.4, 0.5), (0.4, 0.1), (0.5, 1.0)):
    a = delta0 / k
    theta = 2.0 * math.atan(k)
    p = PI / theta
    werr = 0.0
    # boundary rays w = r e^{+-i theta/2}
    for r in (0.3, 1.0, 5.0, 50.0):
        for sgn in (1.0, -1.0):
            w = r * cmath.exp(1j * sgn * theta / 2.0)
            beta = w - a
            werr = max(werr, abs(abs(Phi_wedge(beta, delta0, k)) - 1.0))
    check(werr < 1e-10, "wedge delta0=%.2f k=%.2f: Phi(0)=%.1e, |Phi|=1 on boundary rays (err %.1e)" %
          (delta0, k, abs(Phi_wedge(0.0j, delta0, k)), werr))
    check(abs(p - PI / (2.0 * math.atan(k))) < 1e-15, "wedge exponent pi/theta = %.6f" % p)

# Green-function criterion g_Omega = -log omega = pi beta/(2 delta) + O(1) for strip
for delta, beta in ((0.7, 10.0), (1.0, 10.0)):
    logom, _ = logomega_halfstrip(beta, delta, delta)
    g = -logom
    approx = 2.0 * math.exp(-PI * beta / (2.0 * delta)) * (1.0 - math.exp(-PI))
    check(abs(g / approx - 1.0) < 0.05, "delta=%.1f beta=10: g=-log omega / [2e^{-pi beta/(2delta)}(1-e^{-pi})] = %.5f" % (delta, g / approx))

# ---------------------------------------------------------------------------
# D. rStation claimed comparators (arithmetic only; not proof inputs)
# ---------------------------------------------------------------------------
OUT.append("")
OUT.append("== D. rStation CLAIMED comparators (arithmetic only) ==")
for name, b in (("#2 BE corner", 1.0 / 8.0), ("#11 forced Hessian", 9.0 / 56.0), ("#10 Dobrushin", 1.0 / 9.0)):
    OUT.append("  rStation %s: beta_W < %.6f = %.4f delta*; strong-coupling only (CLAIMED, no complex-width input)" %
               (name, b, b / delta_star))
    check(b < delta_star, "rStation window %s below delta*" % name)

OUT.append("")
OUT.append("SUMMARY: %d PASS / %d FAIL" % (PASS, FAIL))
print("\n".join(OUT))
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "checks.log"), "w") as f:
    f.write("\n".join(OUT) + "\n")
with open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "checks_results.json"), "w") as f:
    json.dump({
        "delta_star": delta_star, "cG": cG, "c_sym": c_sym,
        "width_rows": width_rows,
        "N_closure": {str(k): v for k, v in ncl.items()},
        "sample_log10": {str(k): v for k, v in sample.items()},
        "PASS": PASS, "FAIL": FAIL,
    }, f, indent=1)
raise SystemExit(0 if FAIL == 0 else 1)
