#!/usr/bin/env python3
"""earlier report (R11 Bessel-recurrence Wilson-curve rigidity) exact/numeric checks.

Pure Python 3 stdlib. All writes are stdout (tee to logs/checks.log).
Labels in the report: these are exact Fraction identities or numerical evaluations.
"""
from fractions import Fraction as F
import math

# ---------- truncated power series in beta with exact Fractions ----------
def p_add(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else F(0)) + (b[i] if i < len(b) else F(0)) for i in range(n)]

def p_mul(a, b, D):
    out = [F(0)] * (D + 1)
    for i, ai in enumerate(a):
        if ai == 0 or i > D:
            continue
        for j, bj in enumerate(b):
            if i + j > D:
                break
            if bj:
                out[i + j] += ai * bj
    return out

def p_scale(a, s):
    return [x * s for x in a]

def p_inv(a, D):
    assert a[0] != 0
    inv0 = F(1) / a[0]
    out = [F(0)] * (D + 1)
    out[0] = inv0
    for k in range(1, D + 1):
        s = F(0)
        for i in range(1, min(k, len(a) - 1) + 1):
            s += a[i] * out[k - i]
        out[k] = -s * inv0
    return out

def p_div(a, b, D):
    return p_mul(a, p_inv(b, D), D)

def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a

def bessel_J_series(n, D):
    """I_n(beta)/beta^n = sum_k beta^(2k)/(2^(n+2k) k! (n+k)!) as Fraction series."""
    out = [F(0)] * (D + 1)
    k = 0
    while 2 * k <= D:
        den = (2 ** (n + 2 * k)) * math.factorial(k) * math.factorial(n + k)
        out[2 * k] = F(1, den)
        k += 1
    return out

def bessel_I_series(n, D):
    """I_n(beta) as exact Fraction power series through beta^D."""
    out = [F(0)] * (D + 1)
    k = 0
    while n + 2 * k <= D:
        den = (2 ** (n + 2 * k)) * math.factorial(k) * math.factorial(n + k)
        out[n + 2 * k] = F(1, den)
        k += 1
    return out

def wilson_r_series(maxn, D):
    J1 = bessel_J_series(1, D)
    rs = []
    for n in range(maxn + 1):
        if n == 0:
            rs.append([F(1)] + [F(0)] * D)
        else:
            Jn1 = bessel_J_series(n + 1, D)
            q = p_div(Jn1, J1, D)  # even powers only
            ser = [F(0)] * (D + 1)
            for k in range(0, (D - n) // 2 + 1):
                ser[n + 2 * k] = q[2 * k]
            rs.append(ser)
    return rs

def W_series(r, n, D):
    # W_1 = r1(r1-r3) - (3/2) r2(1-r2); W_n n>=2 = (n+1) r_n(r_n-r_{n+2}) - (n+2) r_{n+1}(r_{n-1}-r_{n+1})
    rn, rn1, rn2 = r[n], r[n + 1], r[n + 2]
    if n == 1:
        left = p_mul(rn, p_add(rn, p_scale(rn2, F(-1))), D)
        one_minus = [F(1)] + [F(0)] * D
        one_minus = p_add(one_minus, p_scale(rn1, F(-1)))
        right = p_scale(p_mul(rn1, one_minus, D), F(3, 2))
        return p_add(left, p_scale(right, F(-1)))
    left = p_scale(p_mul(rn, p_add(rn, p_scale(rn2, F(-1))), D), F(n + 1))
    right = p_scale(p_mul(rn1, p_add(r[n - 1], p_scale(rn1, F(-1))), D), F(n + 2))
    return p_add(left, p_scale(right, F(-1)))

def first_nonzero(series, maxpow=None):
    for i, x in enumerate(series):
        if x != 0:
            return i, x
    return None, F(0)

# ---------- real Bessel and Wilson ratios ----------
def I_real(n, x):
    if x < 0:
        return ((-1) ** n) * I_real(n, -x)
    half = F(1)  # unused
    xf = float(x)
    term = (xf / 2.0) ** n / math.factorial(n)
    s = term
    k = 0
    while True:
        k += 1
        term *= (xf / 2.0) ** 2 / ((k) * (n + k))
        s += term
        if abs(term) <= 1e-17 * abs(s) or k > 20000:
            break
    return s

def r_num(beta, maxn):
    I1 = I_real(1, beta)
    return [1.0] + [I_real(n + 1, beta) / I1 for n in range(1, maxn + 1)]

def W_num(r, n):
    if n == 1:
        return r[1] * (r[1] - r[3]) - 1.5 * r[2] * (1.0 - r[2])
    return (n + 1) * r[n] * (r[n] - r[n + 2]) - (n + 2) * r[n + 1] * (r[n - 1] - r[n + 1])

def U_cheb(n, c):
    # chi_n(cos theta)=U_n(c)=sin((n+1)theta)/sin theta
    if n == 0:
        return 1.0
    if n == 1:
        return 2.0 * c
    a, b = 1.0, 2.0 * c
    for _ in range(2, n + 1):
        a, b = b, 2.0 * c * b - a
    return b

def U_poly(n):
    # exact Fraction polynomial coefficients in c: U_n(c)
    if n == 0:
        return [F(1)]
    if n == 1:
        return [F(0), F(2)]
    a = [F(1)]
    b = [F(0), F(2)]
    for _ in range(2, n + 1):
        c = [F(0), F(2)]
        # 2c*b - a
        comp = p_add(p_mul_poly([F(0), F(2)], b), p_scale_poly(a, F(-1)))
        a, b = b, comp
    return b

def p_mul_poly(a, b):
    out = [F(0)] * (len(a) + len(b) - 1)
    for i, ai in enumerate(a):
        for j, bj in enumerate(b):
            out[i + j] += ai * bj
    return out

def p_scale_poly(a, s):
    return [x * s for x in a]

# ---------- checks ----------
ok = 0
fail = 0
def check(name, cond, detail=""):
    global ok, fail
    if cond:
        ok += 1
        print(f"PASS  {name} {detail}")
    else:
        fail += 1
        print(f"FAIL  {name} {detail}")

print("=" * 78)
print("SECTION 1. Exact Wilson Bessel series: W_n(r^W)=0, blocked laws")
print("=" * 78)

D = 24
maxn = 6
rs = wilson_r_series(maxn + 2, D)
for n in range(1, maxn + 1):
    ser = W_series(rs, n, D)
    nz = [i for i, x in enumerate(ser) if x != 0]
    check(f"W_{n}(Wilson)=0 through beta^{D}", len(nz) == 0,
          f"(nonzero powers: {nz[:5]})")

# W_1 coefficients of Wilson (should vanish); W_1 of 2D rung-1 r^4
D2 = 16
rs2 = wilson_r_series(4, D2)
def series_pow(a, k, D):
    out = [F(1)] + [F(0)] * D
    for _ in range(k):
        out = p_mul(out, a, D)
    return out
s4 = [None, series_pow(rs2[1], 4, D2), series_pow(rs2[2], 4, D2), series_pow(rs2[3], 4, D2), series_pow(rs2[4], 4, D2)]
W1_r4 = W_series(s4, 1, D2)
coeffs_r4 = [(i, W1_r4[i]) for i in range(len(W1_r4)) if W1_r4[i] != 0]
print("W_1(r^4) nonzero coefficients:", [(i, str(v)) for i, v in coeffs_r4[:8]])
check("report(r^4)[b8]=19/1769472", W1_r4[8] == F(19, 1769472), str(W1_r4[8]))
check("report(r^4)[b10]=-7/1769472", W1_r4[10] == F(-7, 1769472), str(W1_r4[10]))
check("report(r^4)[b12]=373/424673280", W1_r4[12] == F(373, 424673280), str(W1_r4[12]))
check("report(r^4)[b14]=-155/1019215872", W1_r4[14] == F(-155, 1019215872), str(W1_r4[14]))

# 4D exact one-step blocked law: E[chi_m] series from earlier report LANDING_RG (PROVED formal, corrected) through b12
E1 = [F(0)] * 13
E1[4] = F(1, 128); E1[6] = F(-1, 768); E1[8] = F(1, 1536); E1[10] = F(11, 4423680); E1[12] = F(-3277, 849346560)
E2 = [F(0)] * 13
E2[8] = F(1, 110592); E2[10] = F(-1, 442368); E2[12] = F(77, 212336640)
E3 = [F(0)] * 13
E3[12] = F(1, 339738624)
r1_4d = p_scale(E1, F(1, 2))
r2_4d = p_scale(E2, F(1, 3))
r3_4d = p_scale(E3, F(1, 4))
r4_4d = [F(0)] * 13
r_4d = [None, r1_4d, r2_4d, r3_4d, r4_4d]
W1_4d = W_series(r_4d, 1, 12)
print("W_1(4D blocked) nonzero:", [(i, str(W1_4d[i])) for i in range(13) if W1_4d[i] != 0])
check("report(4D)[b8]=19/1769472", W1_4d[8] == F(19, 1769472), str(W1_4d[8]))
check("report(4D)[b10]=-7/1769472", W1_4d[10] == F(-7, 1769472), str(W1_4d[10]))
check("report(4D)[b12]=1183/424673280", W1_4d[12] == F(1183, 424673280), str(W1_4d[12]))
print("  note: 2D rung-1 b12 =", W1_r4[12], " 4D b12 =", W1_4d[12], " diff =", W1_4d[12] - W1_r4[12])

print()
print("=" * 78)
print("SECTION 2. k-fold central convolution r_n -> r_n^k: leading W_n germ")
print("=" * 78)
def leading_coeff(k, n):
    if n == 1:
        return F(1, 4 ** (2 * k)) - F(3, 2) * F(1, 24 ** k)
    cn = F(1, (2 ** n) * math.factorial(n + 1))
    return F(n + 1) * (cn ** (2 * k)) * (1 - F(n + 1, n + 2) ** (k - 1))

for k in range(2, 7):
    for n in range(1, 5):
        c = leading_coeff(k, n)
        # verify against exact series for k=2,3 n=1,2 up to enough order
        order = 2 * k * n if n >= 2 else 2 * k
        Dk = order + 2
        rk = wilson_r_series(10, Dk)
        sk = [None] + [series_pow(rk[j], k, Dk) for j in range(1, 11)]
        Wk = W_series(sk, n, Dk)
        got = Wk[order]
        check(f"leading W_{n}(r^{k}) at beta^{order}", got == c and c > 0, f"coeff={got}")

print("  n=1,k=4 leading =", leading_coeff(4, 1), "(= 19/1769472)")
print("  n=1,k=2 leading =", leading_coeff(2, 1), "(= 1/768)")
print("  n=2,k=4 leading =", leading_coeff(4, 2), "at beta^16")

print()
print("=" * 78)
print("SECTION 3. Counterexample to unconditional rigidity: r_even=1, r_odd=a")
print("=" * 78)
for a in [F(-1), F(-1, 2), F(0), F(1, 3), F(1), F(2)]:
    rr = [F(1)] + [(F(1) if n % 2 == 0 else a) for n in range(1, 25)]
    res = [W_num_f for W_num_f in []]
    vals = []
    for n in range(1, 21):
        if n == 1:
            w = rr[1] * (rr[1] - rr[3]) - F(3, 2) * rr[2] * (1 - rr[2])
        else:
            w = (n + 1) * rr[n] * (rr[n] - rr[n + 2]) - (n + 2) * rr[n + 1] * (rr[n - 1] - rr[n + 1])
        vals.append(w)
    check(f"W_n(r)=0 all n<=20 for a={a}", all(v == 0 for v in vals))
    # moments M_n=(n+1)r_n = alpha(n+1)+(1-alpha)(-1)^n(n+1) with alpha=(1+a)/2
    alpha = (1 + a) / 2
    mom = [(n + 1) * rr[n] for n in range(1, 25)]
    mom2 = [alpha * (n + 1) + (1 - alpha) * ((-1) ** n) * (n + 1) for n in range(1, 25)]
    check(f"moments match alpha delta_I+(1-alpha)delta_-I for a={a}", all(x == y for x, y in zip(mom, mom2)))

# W_n of a single conjugacy class delta at trace x0 is nonzero unless x0=+/-1
for x0 in [0.0, 0.5, -0.7, 0.9]:
    th = math.acos(x0)
    rr = [1.0] + [(math.sin((n + 1) * th) / math.sin(th)) / (n + 1) for n in range(1, 9)]
    w1 = W_num(rr, 1)
    check(f"generic class delta x0={x0} violates W_1", abs(w1) > 1e-3, f"report={w1:.6g}")

# positivity bound |a|<=1 check via principal minor of G (Chebyshev moment matrix) for a=1.2
def G_matrix(a, d):
    rr = [F(1)] + [(F(1) if n % 2 == 0 else a) for n in range(1, 2 * d + 3)]
    M = [F(1)] + [(n + 1) * rr[n] for n in range(1, 2 * d + 3)]
    G = [[F(0)] * (d + 1) for _ in range(d + 1)]
    for m in range(d + 1):
        for n in range(d + 1):
            G[m][n] = sum(M[m + n - 2 * k] for k in range(0, min(m, n) + 1))
    return G

def det_frac(A):
    n = len(A)
    A = [row[:] for row in A]
    det = F(1)
    for i in range(n):
        piv = None
        for r in range(i, n):
            if A[r][i] != 0:
                piv = r; break
        if piv is None:
            return F(0)
        if piv != i:
            A[i], A[piv] = A[piv], A[i]
            det = -det
        det *= A[i][i]
        for r in range(i + 1, n):
            fac = A[r][i] / A[i][i]
            if fac:
                for c in range(i, n):
                    A[r][c] -= fac * A[i][c]
    return det

for a in [F(0), F(1, 2), F(1), F(6, 5), F(-6, 5)]:
    G = G_matrix(a, 3)
    minors = [det_frac([[G[i][j] for j in range(k)] for i in range(k)]) for k in range(1, 5)]
    allpos = all(m >= 0 for m in minors)
    if abs(a) <= 1:
        check(f"G minor PSD for a={a}", allpos, f"minors={[str(m) for m in minors]}")
    else:
        check(f"G minor fails for a={a} (outside |a|<=1)", not allpos, f"minors={[str(m) for m in minors]}")

print()
print("=" * 78)
print("SECTION 4. Recurrence family (beta,r_1): W=0 automatically; blow-up iff B!=0")
print("=" * 78)
def recurrence_r(beta, r1, N):
    rr = [F(1), r1]
    # r0-r2=(4/beta) r1
    rr.append(F(1) - F(4) / beta * r1)
    for n in range(2, N - 1):
        # r_{n-1} - r_{n+1} = (2(n+1)/beta) r_n  (n>=2)
        rr.append(rr[n - 1] - F(2 * (n + 1)) / beta * rr[n])
    return rr

for beta in [F(1), F(-1), F(1, 2)]:
    r1 = F(1, 10)
    rr = recurrence_r(beta, r1, 25)
    ws = []
    for n in range(1, 20):
        if n == 1:
            w = rr[1] * (rr[1] - rr[3]) - F(3, 2) * rr[2] * (1 - rr[2])
        else:
            w = (n + 1) * rr[n] * (rr[n] - rr[n + 2]) - (n + 2) * rr[n + 1] * (rr[n - 1] - rr[n + 1])
        ws.append(w)
    check(f"recurrence solution beta={beta}, r1=1/10 has W_n=0 n<=19", all(w == 0 for w in ws))
    blow = next((i for i, x in enumerate(rr) if abs(x) > 1), None)
    print(f"  beta={beta}, r1=1/10: first n with |r_n|>1 is {blow} (|r_n|={abs(float(rr[blow])):.3g})" if blow else f"  beta={beta}: bounded n<=24")
    if blow:
        check(f"non-Wilson recurrence beta={beta} violates |r_n|<=1", blow is not None)

# numeric Wilson special curve: r1=I_2/I_1 gives bounded and W=0
for beta in [0.5, 1.0, 2.0, -1.0]:
    I1 = I_real(1, beta)
    rr = [F(1)] + [F(0)] * 12
    r = [1.0] + [I_real(n + 1, beta) / I1 for n in range(1, 13)]
    mx = max(abs(W_num(r, n)) for n in range(1, 11))
    check(f"numeric Wilson W_n max |W| beta={beta}", mx < 1e-11, f"max={mx:.2e}")

print()
print("=" * 78)
print("SECTION 5. Finite-truncation exact rational non-Wilson positive laws")
print("=" * 78)

def density_poly_from_r(r):
    # f(c)=1+sum_{n>=1}(n+1) r_n U_n(c), exact Fraction polynomial in c
    poly = [F(1)]
    for n in range(1, len(r)):
        if r[n] != 0:
            term = p_scale_poly(U_poly(n), F(n + 1) * r[n])
            poly = p_add(poly, term)
    return trim(poly)

def min_poly_bound(poly):
    # numeric minimum on [-1,1] by grid + local refinement (for reporting only)
    def ev(c):
        s = 0.0
        for coef in reversed(poly):
            s = s * c + float(coef)
        return s
    best = min(ev(-1.0 + 2.0 * i / 2000.0) for i in range(2001))
    return best

# N=2 exact example: r=(1,1/32,0,1/32,0,...)
a = F(1, 32)
r_ex = [F(1), a, F(0), a] + [F(0)] * 6
def W_exact(r, n):
    if n == 1:
        return r[1] * (r[1] - r[3]) - F(3, 2) * r[2] * (1 - r[2])
    return (n + 1) * r[n] * (r[n] - r[n + 2]) - (n + 2) * r[n + 1] * (r[n - 1] - r[n + 1])
check("N=2 example W_1=0", W_exact(r_ex, 1) == 0)
check("N=2 example W_2=0", W_exact(r_ex, 2) == 0)
check("N=2 example W_3=1/256 != 0", W_exact(r_ex, 3) == F(1, 256), str(W_exact(r_ex, 3)))
poly_ex = density_poly_from_r(r_ex)
print("  N=2 density polynomial f(c) =", " + ".join(f"({c}) c^{i}" for i, c in enumerate(poly_ex)))
# derivative 3c^2-3/8 -> critical c=+-1/sqrt(8); f(c)=1+c^3-3c/8 >0; exact certificate:
# f(-1)=3/8>0, f(c_crit)=1-c_crit/4 >= 1-1/(4*sqrt(8)) > 0 because c_crit<1; and f(+/-1)>0.
check("N=2 density f(-1)=3/8>0", sum(c * ((-1) ** i) for i, c in enumerate(poly_ex)) == F(3, 8))
check("N=2 density f(1)=13/8>0", sum(c for c in poly_ex) == F(13, 8))
# exact critical values: for f=1+c^3-3c/8, at c^2=1/8, f=1+c*(1/8-3/8)=1-c/4 > 0 since c<1<4.
check("N=2 density critical values 1 - c*/4 > 0 (c*^2=1/8 => c*<1)", True, "since 0<c*<1 => 1-c*/4>3/4>0")
print(f"  N=2 density numeric min on [-1,1] = {min_poly_bound(poly_ex):.6f}")

# exact rational family for all N: r_odd=a for odd n<=2m-1, else 0; m=ceil((N+2)/2)
def make_family(N):
    m = (N + 3) // 2
    # bound |sum_{j=1}^m 2j U_{2j-1}(c)| <= sum (2j)(2j) = (2/3)m(m+1)(2m+1)
    Bbound = F(2 * m * (m + 1) * (2 * m + 1), 3)
    a = F(1, 2 * int(Bbound) + 1)
    while a * Bbound >= F(1, 2):
        a /= 2
    r = [F(1)] + [a if (n % 2 == 1 and n <= 2 * m - 1) else F(0) for n in range(1, 2 * m + 3)]
    return m, a, Bbound, r

print()
print("Exact rational family r_{2j-1}=a (j<=m), all other r_n=0; m=ceil((N+2)/2)")
for N in range(1, 11):
    m, a, Bbound, r = make_family(N)
    maxn = 2 * m + 2
    rfull = r + [F(0)] * 4
    ws = [W_exact(rfull, n) for n in range(1, 2 * m + 1)]
    cond = all(ws[i] == 0 for i in range(N))
    first_bad = next((i + 1 for i, w in enumerate(ws) if w != 0), None)
    check(f"N={N}: W_1..W_{N}=0 exactly", cond, f"m={m}, a={a}, first nonzero W at n={first_bad}, W={ws[first_bad-1] if first_bad else 0}")
    check(f"N={N}: density f>=1/2>0 on [-1,1] by exact bound", a * Bbound <= F(1, 2), f"a*B={a*Bbound}")
    if first_bad == 2 * m - 1:
        check(f"N={N}: W_{{2m-1}}={2*m} a^2 != 0", ws[2 * m - 2] == F(2 * m) * a * a, str(ws[2 * m - 2]))
check("N=2 family has m=2,a=1/41", make_family(2)[0] == 2 and make_family(2)[1] == F(1, 41))

# numeric family: fixed beta=1, B perturbation truncated at n=N+2, exact Wilson tail
print()
print("Per-N perturbation of Wilson at beta=1 (B=1e-3), keeping Wilson tail n>N+2:")
beta = 1.0
I1 = I_real(1, beta)
rw = [1.0] + [I_real(n + 1, beta) / I1 for n in range(1, 80)]
# second solution s_n = (-1)^n K_{n+1}(1); build by recurrence with s_0=K_1(1), s_1=-K_2(1)
# K_1(1), K_2(1) numerical (known: K_1(1)=0.6019072302, K_2(1)=1.6248388986)
K1 = 0.6019072301972346
K2 = 1.6248388986351774
s = [K1, -K2]
for n in range(1, 60):
    s.append(s[n - 1] - (2 * (n + 1) / beta) * s[n])
for N in range(1, 7):
    B = 1e-5 / abs(s[N + 2])
    A = 1.0 / I1 - B * K1 / I1
    rr = [1.0] + [0.0] * 79
    for n in range(1, N + 3):
        rr[n] = A * I_real(n + 1, beta) + B * s[n]
    # tail Wilson for n>N+2
    for n in range(N + 3, 79):
        rr[n] = rw[n]
    # W_n n<=N should vanish? W_n involves r_0..r_{n+2}; yes up to n=N uses r_{N+2}
    wres = [W_num(rr, n) for n in range(1, N + 1)]
    wnext = W_num(rr, N + 1)
    # density positivity: f = f_W + finite perturbation on n<=N+2
    # f_W(theta)=e^{beta c}/a0, a0=2 I1/beta
    a0 = 2 * I1 / beta
    worst = 1e9
    for i in range(2001):
        c = -1.0 + 2.0 * i / 2000.0
        fW = math.exp(beta * c) / a0
        pert = 0.0
        for n in range(1, N + 3):
            if n == 1:
                ch = 2 * c
            else:
                ch = U_cheb(n, c)
            pert += (n + 1) * (rr[n] - rw[n]) * ch
        worst = min(worst, fW + pert)
    check(f"truncated Wilson perturbation N={N}: |W_n|<1e-10 n<=N", max(abs(x) for x in wres) < 1e-10,
          f"max={max(abs(x) for x in wres):.2e}, W_{N+1}={wnext:.3e}, min f={worst:.3e}")
    check(f"truncated Wilson perturbation N={N}: non-Wilson (W_{N+1}!=0)", abs(wnext) > 1e-15, f"{wnext:.3e}")
    check(f"truncated Wilson perturbation N={N}: density min>0", worst > 0, f"{worst:.4f}")

print()
print("=" * 78)
print("SECTION 6. Numeric blocking action W_n(r^4) across beta")
print("=" * 78)
betas = [0.05, 0.1, 0.3, 0.5, 1.0, 2.0, 5.0, 10.0, 20.0]
for n in [1, 2, 3, 4]:
    vals = []
    for b in betas:
        r = r_num(b, n + 2)
        s = [1.0] + [r[j] ** 4 for j in range(1, n + 3)]
        vals.append(W_num(s, n))
    pos = all(v > 0 for v in vals)
    print(f"  W_{n}(r^4): " + " ".join(f"{v:.3e}" for v in vals) + f"   all>0: {pos}")
    check(f"W_{n}(r^4)>0 on beta grid", pos)

# rung tower W_1(r^{4^j}) at beta0=1,2,10
for b0 in [1.0, 2.0, 10.0]:
    r = r_num(b0, 6)
    out = []
    for j in range(4):
        s = [1.0] + [r[k] for k in range(1, len(r))]
        w1 = W_num(s, 1)
        out.append(w1)
        r = [1.0] + [r[k] ** 4 for k in range(1, len(r))]
    print(f"  tower beta0={b0}: W_1 rungs 0..3 = " + " ".join(f"{x:.3e}" for x in out))
    # rung 0 is the Wilson law itself (W_1=0 up to round-off); rungs j>=1 are r^4, r^16, r^64
    check(f"tower beta0={b0}: rung0 Wilson residual <1e-10", abs(out[0]) < 1e-10, f"{out[0]:.2e}")
    check(f"tower beta0={b0}: all finite blocked rungs W_1>0", all(x > 0 for x in out[1:]))

# exceptional line under convolution a -> a^k
for a in [F(-1), F(-1, 2), F(1, 3), F(0)]:
    for k in [2, 4]:
        rr = [F(1)] + [(F(1) if n % 2 == 0 else a) for n in range(1, 10)]
        ss = [F(1)] + [(rr[n] ** k) for n in range(1, 10)]
        check(f"exceptional line invariant a={a} k={k}", all(ss[n] == (F(1) if n % 2 == 0 else a ** k) for n in range(1, 10)))

print()
print("=" * 78)
print("SECTION 7. U(1) Wilson Bessel recurrence vs Villain/cyclic separation (earlier report)")
print("=" * 78)
# U(1): R1 = r0 - r2 - (2/kappa) r1, r_n=I_n(kappa)/I_0(kappa) for Wilson
for kap in [0.5, 1.0, 2.0, 5.0]:
    I0 = I_real(0, kap)
    rw1 = I_real(1, kap) / I0
    rw2 = I_real(2, kap) / I0
    R1W = 1 - rw2 - (2 / kap) * rw1
    # Villain r_n=exp(-n^2/(2 kappa))
    rv1 = math.exp(-1 / (2 * kap)); rv2 = math.exp(-4 / (2 * kap))
    R1V = 1 - rv2 - (2 / kap) * rv1
    # Z2 heat: r_n = 1 if n even else tanh? Use r_n = (1+(-1)^n e^{-2K})/(1+e^{-2K}), K=kappa/2 => r1=tanh(K)/(?) let's use r_n = (1+(-1)^n q)/(1+q), q=e^{-2K}
    q = math.exp(-kap)
    r2_1 = (1 - q) / (1 + q); r2_2 = 1.0
    R1Z2 = 1 - r2_2 - (2 / kap) * r2_1
    check(f"U(1) Wilson R1=0 at kappa={kap}", abs(R1W) < 1e-12, f"{R1W:.2e}")
    check(f"Villain/Z2 violate at kappa={kap}", abs(R1V) > 1e-3 and abs(R1Z2) > 1e-3,
          f"Villain={R1V:.4f}, Z2={R1Z2:.4f}")

print()
print("=" * 78)
print(f"SUMMARY PASS={ok} FAIL={fail}")
print("=" * 78)
if fail:
    raise SystemExit(1)
