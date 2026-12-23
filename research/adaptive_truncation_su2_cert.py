#!/usr/bin/env python3
"""earlier report pure-stdlib core: high-precision SU(2) character truncation,
asymptotic constants, rational interval / Bernstein certificates, and tail majorants.

No third-party imports; no external file reads.
"""
from decimal import Decimal, getcontext
from fractions import Fraction as F
import math


# ---------------------------------------------------------------------------
# A. High-precision Decimal utilities
# ---------------------------------------------------------------------------
def pi_machin(prec):
    old = getcontext().prec
    getcontext().prec = prec + 12

    def atan_inv(n):
        inv = Decimal(1) / Decimal(n)
        inv2 = inv * inv
        term = inv
        s = term
        k = 1
        eps = Decimal(10) ** (-prec - 6)
        while True:
            term = -term * inv2
            add = term / Decimal(2 * k + 1)
            s += add
            if abs(add) < eps:
                break
            k += 1
        return s

    val = Decimal(16) * atan_inv(5) - Decimal(4) * atan_inv(239)
    getcontext().prec = old
    return +val


def dec_asinh(x):
    return (x + (x * x + 1).sqrt()).ln()


def dec_cos(x, PI):
    two = Decimal(2) * PI
    x = x % two
    if x > PI:
        x -= two
    term = Decimal(1)
    s = Decimal(1)
    k = 0
    eps = Decimal(10) ** (-getcontext().prec + 8)
    while True:
        k += 1
        term *= -x * x / (Decimal(2 * k - 1) * Decimal(2 * k))
        s += term
        if abs(term) < eps:
            break
    return s


def ratios_rec(beta, N, tail=250):
    """r_n = I_{n+1}(beta)/I_1(beta), n=0..N, via exact backward continued fraction."""
    beta = Decimal(beta) if not isinstance(beta, Decimal) else beta
    M = N + tail
    tnext = Decimal(0)
    ts = [Decimal(0)] * (N + 1)
    for k in range(M, 0, -1):
        tk = Decimal(1) / (Decimal(2 * (k + 1)) / beta + tnext)
        tnext = tk
        if k <= N:
            ts[k] = tk
    r = [Decimal(1)] * (N + 1)
    for n in range(1, N + 1):
        r[n] = r[n - 1] * ts[n]
    return r


def qN_theta(r, N, theta, PI):
    """q_N(theta) = sum_{n=0}^N (n+1) r_n U_n(cos theta), Clenshaw."""
    x = dec_cos(theta, PI)
    b1 = Decimal(0)
    b2 = Decimal(0)
    for n in range(N, -1, -1):
        a = Decimal(n + 1) * r[n]
        b0 = a + 2 * x * b1 - b2
        b2 = b1
        b1 = b0
    return b1


def min_theta_scan(r, N, PI, near_pi=True, pts=200, umax=Decimal(3)):
    """Scan and golden-refine min of q_N; near_pi on [pi-umax,pi], else [0,pi]."""
    if near_pi:
        lo = max(Decimal(0), PI - umax)
        hi = PI
    else:
        lo = Decimal(0)
        hi = PI
    best = None
    bth = lo
    for j in range(pts + 1):
        th = lo + (hi - lo) * Decimal(j) / Decimal(pts)
        if th == 0 or th == PI:
            # evaluate limit via tiny offset (q_N continuous)
            th2 = th + Decimal(10) ** (-getcontext().prec + 20) if th == 0 else th - Decimal(10) ** (-getcontext().prec + 20)
            v = qN_theta(r, N, th2, PI)
        else:
            v = qN_theta(r, N, th, PI)
        if best is None or v < best:
            best = v
            bth = th
    step = (hi - lo) / Decimal(pts)
    a = max(lo, bth - step)
    b = min(hi, bth + step)
    gr = (Decimal(5).sqrt() - 1) / 2
    for _ in range(60):
        c = b - gr * (b - a)
        d = a + gr * (b - a)
        if qN_theta(r, N, c, PI) < qN_theta(r, N, d, PI):
            b = d
        else:
            a = c
    th = (a + b) / 2
    return qN_theta(r, N, th, PI), th


def constants(prec=100):
    """alpha_*, c, C_* to prec digits (Decimal)."""
    getcontext().prec = prec
    lo, hi = Decimal('2.0'), Decimal('2.5')
    for _ in range(3 * prec + 20):
        mid = (lo + hi) / 2
        g = (1 + mid * mid).sqrt() - mid * dec_asinh(mid)
        if g > -1:
            lo = mid
        else:
            hi = mid
    alpha = (lo + hi) / 2
    PI = pi_machin(prec)
    asinh = dec_asinh(alpha)
    rho = (1 + alpha * alpha).sqrt() - alpha
    K = Decimal(2) / (Decimal(3) * PI) * (1 - rho)
    C0 = (K * alpha / (Decimal(2) * PI).sqrt()).ln() - Decimal(1) / 4 * (1 + alpha * alpha).ln()
    c = Decimal(1) / (2 * asinh)
    Cstar = C0 / asinh - 1
    return {'alpha': alpha, 'c': c, 'Cstar': Cstar, 'asinh': asinh,
            'rho': rho, 'K': K, 'C0': C0}


# ---------------------------------------------------------------------------
# B. Rigorous rational intervals (outward rounding to 2^-bits)
# ---------------------------------------------------------------------------
class Interval:
    __slots__ = ('lo', 'hi')

    def __init__(self, lo, hi=None):
        if hi is None:
            hi = lo
        if lo <= hi:
            self.lo, self.hi = lo, hi
        else:
            self.lo, self.hi = hi, lo


class Prec:
    """Outward rounding to multiples of 2^-bits, exact Fraction arithmetic."""

    def __init__(self, bits=160):
        self.S = 1 << bits

    def fl(self, x):
        return F((x.numerator * self.S) // x.denominator, self.S)

    def ce(self, x):
        return F(-((-x.numerator * self.S) // x.denominator), self.S)

    def rnd(self, lo, hi=None):
        if hi is None:
            hi = lo
        return Interval(self.fl(lo), self.ce(hi))

    def const(self, x):
        return self.rnd(F(x))

    def add(self, a, b):
        return self.rnd(a.lo + b.lo, a.hi + b.hi)

    def sub(self, a, b):
        return self.rnd(a.lo - b.hi, a.hi - b.lo)

    def mul(self, a, b):
        ps = (a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi)
        return self.rnd(min(ps), max(ps))

    def div_pos(self, a, b):
        if b.lo <= 0:
            raise ZeroDivisionError('interval denominator not positive')
        return self.mul(a, self.rnd(F(1) / b.hi, F(1) / b.lo))


def frac_t_interval(n, beta, depth=40):
    """Rigorous rational interval for t_n = I_{n+1}(beta)/I_n(beta), n>=1,
    beta rational >0, from bracketing convergents of the positive CF
    t_n = [0; 2(n+1)/beta, 2(n+2)/beta, ...]."""
    beta = F(beta)

    def conv(K):
        a = [F(2 * (n + j), 1) / beta for j in range(1, K + 1)]
        Fv = a[-1]
        for j in range(len(a) - 2, -1, -1):
            Fv = a[j] + F(1, 1) / Fv
        return F(1, 1) / Fv

    c1 = conv(depth)
    c2 = conv(depth + 1)
    return (c1, c2) if c1 <= c2 else (c2, c1)


def frac_r_intervals(beta, N, depth=40):
    """Rigorous rational intervals for r_k = I_{k+1}/I_1, k=0..N."""
    out = [Interval(F(1), F(1))]
    lo = F(1)
    hi = F(1)
    for k in range(1, N + 1):
        a, b = frac_t_interval(k, beta, depth)
        # all positive; product interval
        nlo = min(lo * a, lo * b, hi * a, hi * b)
        nhi = max(lo * a, lo * b, hi * a, hi * b)
        lo, hi = nlo, nhi
        out.append(Interval(lo, hi))
    return out


def cheb_U_coeffs(N):
    """Exact integer coefficients of U_0..U_N in power basis x."""
    Us = [[1]]
    if N >= 1:
        Us.append([0, 2])
    for k in range(2, N + 1):
        prev, prev2 = Us[k - 1], Us[k - 2]
        cur = [0] * (len(prev) + 1)
        for i, c in enumerate(prev):
            cur[i + 1] += 2 * c
        for i, c in enumerate(prev2):
            cur[i] -= c
        Us.append(cur)
    return Us


def density_poly_intervals(prec, beta, N, r_ints=None, depth=40):
    """Interval power-basis coefficients of P_N(x)=sum_{k<=N}(k+1)r_k U_k(x)."""
    if r_ints is None:
        r_ints = [prec.rnd(x.lo, x.hi) for x in frac_r_intervals(beta, N, depth)]
    Us = cheb_U_coeffs(N)
    acc = []
    for k in range(N + 1):
        scale = prec.mul(prec.const(F(k + 1)), r_ints[k])
        for i, c in enumerate(Us[k]):
            if i >= len(acc):
                acc.append(prec.const(F(0)))
            acc[i] = prec.add(acc[i], prec.mul(scale, prec.const(F(c))))
    return acc


def eval_poly_interval(prec, coeffs, x):
    xi = prec.const(F(x))
    res = prec.const(F(0))
    for c in reversed(coeffs):
        res = prec.add(prec.mul(res, xi), c)
    return res


def power_to_bernstein(prec, p):
    """Bernstein coefficient intervals on t in [0,1] for P(x=2t-1)."""
    n = len(p) - 1
    a = [prec.const(F(0)) for _ in range(n + 1)]
    for j, pj in enumerate(p):
        for l in range(j + 1):
            c = F(math.comb(j, l) * (2 ** l) * (-1 if ((j - l) & 1) else 1))
            a[l] = prec.add(a[l], prec.mul(pj, prec.const(c)))
    b = []
    for k in range(n + 1):
        acc = prec.const(F(0))
        for j in range(k + 1):
            c = F(math.comb(k, j), math.comb(n, j))
            acc = prec.add(acc, prec.mul(a[j], prec.const(c)))
        b.append(acc)
    return b


def bernstein_split(prec, b):
    n = len(b) - 1
    tri = [list(b)]
    cur = list(b)
    for _ in range(n):
        nxt = []
        for i in range(len(cur) - 1):
            avg = prec.mul(prec.const(F(1, 2)), prec.add(cur[i], cur[i + 1]))
            nxt.append(avg)
        tri.append(nxt)
        cur = nxt
    left = [tri[k][0] for k in range(n + 1)]
    right = [tri[n - k][k] for k in range(n + 1)]
    return left, right


def certify_positive_bernstein(prec, p, max_nodes=50000, max_depth=40):
    b0 = power_to_bernstein(prec, p)
    stack = [(b0, 0)]
    nodes = 0
    while stack:
        b, depth = stack.pop()
        nodes += 1
        if nodes > max_nodes:
            return False, nodes
        if all(c.lo >= 0 for c in b):
            continue
        if depth >= max_depth:
            return False, nodes
        left, right = bernstein_split(prec, b)
        stack.append((left, depth + 1))
        stack.append((right, depth + 1))
    return True, nodes


def certify_negative_witness(prec, beta, N, x, depth=40):
    """Certify P_N(x)<0 at rational x via stable Clenshaw interval evaluation."""
    r_ints = [prec.rnd(v.lo, v.hi) for v in frac_r_intervals(beta, N, depth)]
    xi = prec.const(F(x))
    twox = prec.mul(prec.const(F(2)), xi)
    b1 = prec.const(F(0))
    b2 = prec.const(F(0))
    for n in range(N, -1, -1):
        a = prec.mul(prec.const(F(n + 1)), r_ints[n])
        b0 = prec.sub(prec.add(a, prec.mul(twox, b1)), b2)
        b2 = b1
        b1 = b0
    return (b1.hi < 0), b1
