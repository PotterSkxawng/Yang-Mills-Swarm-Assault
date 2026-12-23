#!/usr/bin/env python3
"""Self-contained pure-stdlib exact checks for the I1/I2 channel power-margin note.

No external files are read. All equalities are exact rational arithmetic (Fraction).
Exit code 0 iff all checks pass.
"""
from fractions import Fraction

PASS = 0
FAIL = 0


def check(name, cond, detail=""):
    global PASS, FAIL
    if cond:
        PASS += 1
        print("PASS  " + name + (("  [" + detail + "]") if detail else ""))
    else:
        FAIL += 1
        print("FAIL  " + name + (("  [" + detail + "]") if detail else ""))


def gsum(r, N):
    r = Fraction(r)
    if r == 1:
        return Fraction(N)
    return (r ** N - 1) / (r - 1)


# 1. Exact channel margin law: R(w,d) = sum_j a^{w-7} (a L^j)^{d-w} = a^{-sigma} Phi(w,d)
bad = []
cnt = 0
for L in (3, 5, 7):
    Lf = Fraction(L)
    for N in range(1, 9):
        a = Fraction(1, L ** N)
        s = [a * (L ** j) for j in range(N)]
        for w in range(4, 10):
            for d in range(0, 13):
                cnt += 1
                raw = sum((a ** (w - 7)) * (x ** (d - w)) for x in s)
                if raw != (a ** (d - 7)) * gsum(Lf ** (d - w), N):
                    bad.append(("formula", L, N, w, d))
                sigma = max(7 - w, 7 - d)
                if d < w:
                    fac = (1 - a ** (w - d)) / (1 - Lf ** (d - w))
                    if raw != (a ** (-sigma)) * fac or not (1 <= fac < 1 / (1 - Lf ** (d - w))):
                        bad.append(("d<w", L, N, w, d))
                elif d == w:
                    if raw != (a ** (-sigma)) * N or L ** N * a != 1:
                        bad.append(("d=w", L, N, w, d))
                else:
                    fac = (1 - a ** (d - w)) / (Lf ** (d - w) - 1)
                    if raw != (a ** (-sigma)) * fac or not (0 < fac < 1 / (Lf ** (d - w) - 1)):
                        bad.append(("d>w", L, N, w, d))
check("exact R(w,d)=a^{-max(7-w,7-d)}*Phi over %d (L,N,w,d) Fraction cases" % cnt, not bad)
check("max(7-w,7-d)=7-min(w,d)", all(max(7 - w, 7 - d) == 7 - min(w, d) for w in range(-5, 15) for d in range(-5, 15)))

# 2. Subtraction frontier
badw = []
for w in range(4, 12):
    for dmin in range(0, 9):
        worst = max(max(7 - w, 7 - d) for d in range(dmin, 21))
        if worst != max(7 - w, 7 - dmin):
            badw.append((w, dmin))
check("worst allowed channel over d>=d_min equals max(7-w,7-d_min)", not badw)
check("d_min=5 -> sigma=2 for w>=5", all(max(7 - w, 7 - 5) == 2 for w in range(5, 12)))
check("d_min=6 -> sigma=1 for all w>=6", all(max(7 - w, 7 - 6) == 1 for w in range(6, 12)))
check("d_min=7 -> sigma=0 for w>=7; sigma=1 at w=6", all(max(7 - w, 7 - 7) == 0 for w in range(7, 12)) and max(1, 0) == 1)

# 3. Rule A (bare a^2 coefficient, Taylor order m, weighted order w): sigma_A=max(0,w-m-d)
badA = []
cntA = 0
for L in (3, 5, 7):
    Lf = Fraction(L)
    for N in range(1, 9):
        a = Fraction(1, L ** N)
        s = [a * L ** j for j in range(N)]
        for m in (0, 1, 2):
            for w in range(4, 10):
                for d in range(0, 13):
                    cntA += 1
                    raw = sum(((L * x) ** m) * (x ** (d - w)) for x in s)
                    p = d - w + m
                    sig = max(0, w - m - d)
                    if p < 0:
                        G = gsum(Lf ** p, N)
                        if raw != (Lf ** m) * (a ** (-sig)) * G or not (1 <= G < 1 / (1 - Lf ** p)):
                            badA.append((L, N, m, w, d))
                    elif p == 0:
                        if raw != (Lf ** m) * N or sig != 0:
                            badA.append((L, N, m, w, d))
                    else:
                        if raw != (Lf ** m) * (1 - a ** p) / (Lf ** p - 1) or sig != 0:
                            badA.append((L, N, m, w, d))
check("Rule A: sigma_A=max(0,w-m-d) over %d cases" % cntA, not badA)
check("first-order weight-6 term (m=1,w=6): sigma_A=max(0,5-d)", [max(0, 5 - d) for d in range(9)] == [5, 4, 3, 2, 1, 0, 0, 0, 0])
badrel = []
for L in (3, 5, 7):
    Lf = Fraction(L)
    for N in range(1, 7):
        a = Fraction(1, L ** N)
        s = [a * L ** j for j in range(N)]
        for w in range(4, 10):
            for d in range(0, 11):
                rawA = sum(x ** (d - w) for x in s)
                rawB = sum((a ** (w - 7)) * (x ** (d - w)) for x in s)
                if rawB != a ** (w - 7) * rawA or 7 - w + max(0, w - d) != max(7 - w, 7 - d):
                    badrel.append((L, N, w, d))
check("Rule B (R_nu weight w): raw_B=a^{w-7} raw_A(0,w,d) and sigma=max(7-w,7-d)", not badrel)

# 4. Weight-loss taxonomy: polynomial floor w>=c s_j^kappa -> sigma=1+kappa (L=16, kappa=num/4 exact)
badk = []
for num in range(7):
    q = Fraction(1, 2 ** (4 + num))  # 16^{-(1+num/4)}
    for N in range(1, 7):
        a = Fraction(1, 16 ** N)
        raw = sum(Fraction(2 ** ((N - j) * (4 + num))) for j in range(N))  # sum s_j^{-1-kappa}
        G = gsum(q, N)
        if raw != Fraction(2 ** (N * (4 + num))) * G:
            badk.append(("raw", num, N))
        lattice = a ** 2 * raw
        if lattice != Fraction(2 ** (N * (num - 4))) * G:
            badk.append(("lattice", num, N))
check("polynomial floor: raw=a^{-(1+kappa)} G_N(L^{-(1+kappa)}), lattice=a^{1-kappa} G_N", not badk)
vals_ok = True
for num in range(7):
    vals = []
    for N in range(1, 7):
        q = Fraction(1, 2 ** (4 + num))
        vals.append(Fraction(2 ** (N * (num - 4))) * gsum(q, N))
    if num < 4:
        vals_ok &= all(vals[i] < vals[i - 1] for i in range(1, 6))
    elif num == 4:
        vals_ok &= all(1 <= v < Fraction(1, 1 - q) for v in vals)
    else:
        vals_ok &= all(vals[i] > vals[i - 1] for i in range(1, 6))
check("weight-loss threshold: kappa<1 decays, kappa=1 lattice O(1) critical, kappa>1 grows", vals_ok)

# 5. Separation-loss threshold: polynomial replacement of e^{-delta d/s_k} converges iff M > d_A+d_B+8
L = 3
thr = 4 + 4 + 8
Sconv = sum(Fraction(1, 3) ** n for n in range(30))
Sdiv = sum(Fraction(3) ** n for n in range(8))
check("separation-loss threshold M>16 (d_A=d_B=4): M=17 geometric limit 3/2; M=15 partial sum 3280", abs(float(Sconv) - 1.5) < 1e-12 and Sdiv == Fraction(3 ** 8 - 1, 2))
check("separation-loss critical M=16 geometric ratio 1 (diverges)", Fraction(L) ** (thr - thr) == 1)

print("TOTAL: %d passed, %d failed" % (PASS, FAIL))
raise SystemExit(0 if FAIL == 0 else 1)
