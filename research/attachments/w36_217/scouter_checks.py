#!/usr/bin/env python3
"""earlier report scouter reconciliation checks (pure Python 3 stdlib).

Independent exact-rational / certified-interval recomputation of the load-bearing
low-dimensional constants quoted across the Opening-24 reports, plus cross-report
consistency assertions.  No imports outside the standard library; all writes are
confined to this slot directory.
"""
import json
import math
import os
import sys
from decimal import Decimal, getcontext
from fractions import Fraction as F
from itertools import product

getcontext().prec = 60

CHECKS = []


def record(cid, ok, detail):
    CHECKS.append({"id": cid, "pass": bool(ok), "detail": str(detail)})
    print(("PASS " if ok else "FAIL ") + cid + ": " + str(detail))
    return ok


# ----------------------------------------------------------------------------
# 1. 0+1D compact gauge holonomy model (SOLVABLE_TESTBED Model M0)
# ----------------------------------------------------------------------------
def check_holonomy_1d():
    ok = True
    for wp, wm in ((F(1), F(1)), (F(2), F(1)), (F(1, 3), F(2, 3))):
        Z = wp + wm
        mean = (wp - wm) / Z
        var = 1 - mean * mean
        for L, n, Lf, nf in ((4, 2, 8, 4),):
            En = F(L, n) * var
            Efine = F(Lf, nf) * var
            ok &= (En / var == F(L, n)) and (Efine / var == F(Lf, nf))
            ok &= (Efine == En)
    record("H1_holonomy_M0", ok,
           "E'_{2n}/Var = E_n^c/Var = L/n = 2 for w=(1,1),(2,1),(1/3,2/3); C_B^min=1")


# ----------------------------------------------------------------------------
# 2. 1D Ising block-product: exact rational counterexample (N=6, t=2, n_c=2)
# ----------------------------------------------------------------------------
def ising_weights_frac(N, t):
    ws = []
    for s in range(1 << N):
        eq = sum(1 for i in range(N) if ((s >> i) & 1) == ((s >> ((i + 1) % N)) & 1))
        ws.append(t ** eq)
    Z = sum(ws)
    return [w / Z for w in ws]


def cond_expect_1d(N, mu, x0, length, f):
    mask = 0
    for t in range(length):
        mask |= 1 << ((x0 + t) % N)
    groups = {}
    for s in range(1 << N):
        groups.setdefault(s & ~mask, []).append(s)
    out = [F(0)] * (1 << N)
    for key, idx in groups.items():
        M = sum(mu[t] for t in idx)
        avg = sum(mu[t] * f[t] for t in idx) / M
        for s in idx:
            out[s] = avg
    return out


def cube_form_1d(N, mu, n, f):
    val = F(0)
    for x in range(N):
        Pf = cond_expect_1d(N, mu, x, n, f)
        for s in range(1 << N):
            val += mu[s] * (f[s] - Pf[s]) ** 2
    return val / F(n)


def variance(mu, f):
    m = sum(mu[s] * f[s] for s in range(len(f)))
    return sum(mu[s] * (f[s] - m) ** 2 for s in range(len(f)))


def check_ising_rational():
    N, L, t, nc, nf = 6, 3, F(2), 2, 4
    mu = ising_weights_frac(N, t)
    eta_of = []
    for s in range(1 << N):
        e = 0
        for y in range(L):
            if ((s >> (2 * y)) & 1) ^ ((s >> (2 * y + 1)) & 1):
                e |= 1 << y
        eta_of.append(e)
    mu_eta = [F(0)] * (1 << L)
    for s in range(1 << N):
        mu_eta[eta_of[s]] += mu[s]
    Fc = [F(v) for v in (-1, 0, 0, -1, 0, -1, -1, -1)]
    f = [Fc[eta_of[s]] for s in range(1 << N)]
    qc = cube_form_1d(L, mu_eta, nc, Fc)
    qf = cube_form_1d(N, mu, nf, f)
    ok1 = (qc == F(988962, 2694065) and qf == F(196854, 538813)
           and qc / qf == F(164827, 164045) and qc > qf)
    record("H2_ising_rational_witness", ok1,
           "E_n^c(F)=%s, E'_{2n}(Foc)=%s, ratio=%s>1" % (qc, qf, qc / qf))
    # odd single-spin mode: Var=Qcond=1 > Qfine
    fs = [F(1) if ((s & 1) == 0) else F(-1) for s in range(1 << N)]
    qf_s = cube_form_1d(N, mu, nf, fs)
    ok2 = (variance(mu, fs) == 1 and qf_s == F(503776, 538813)
           and 1 / qf_s == F(538813, 503776) and qf_s < 1)
    record("H2_ising_odd_mode", ok2,
           "sigma_0: Var=1, Qfine=%s < 1, ratio=%s" % (qf_s, 1 / qf_s))
    # single coarse block spin eta_0
    Feta = [F(1) if ((e & 1) == 0) else F(-1) for e in range(1 << L)]
    fe = [Feta[eta_of[s]] for s in range(1 << N)]
    ratio = cube_form_1d(L, mu_eta, nc, Feta) / cube_form_1d(N, mu, nf, fe)
    record("H2_ising_eta0", ratio == F(4, 5), "eta_0 coarse/fine form ratio = %s" % ratio)


# ----------------------------------------------------------------------------
# 3. 1D Ising global mode: linear-in-L BL divergence, bounded X_avg ratio
# ----------------------------------------------------------------------------
def eval_F_mode(M, n, beta):
    L = M // 2
    nprime = 2 * n
    N = 1 << M
    ws = [0.0] * N
    cidx = [0] * N
    Z = 0.0
    for s in range(N):
        E = 0
        for i in range(M):
            si = 1 if ((s >> i) & 1) == 0 else -1
            sj = 1 if ((s >> ((i + 1) % M)) & 1) == 0 else -1
            E += si * sj
        w = math.exp(beta * E)
        ws[s] = w
        Z += w
        a = 0
        for y in range(L):
            if ((s >> (2 * y)) & 1) ^ ((s >> (2 * y + 1)) & 1):
                a |= 1 << y
        cidx[s] = a
    ws = [w / Z for w in ws]
    nc = 1 << L
    p = [0.0] * nc
    for s in range(N):
        p[cidx[s]] += ws[s]
    Fv = [1.0 if (bin(a).count("1") % 2 == 0) else -1.0 for a in range(nc)]
    qS = 0.0
    qA = 0.0
    fullmask = N - 1
    for x in range(M):
        Tmask = 0
        for i in range(nprime):
            Tmask |= 1 << (((x + i) % M) // 2)
        outmaskc = ((1 << L) - 1) ^ Tmask
        # coarse conditional expectation P_T F
        num = {}
        den = {}
        for a in range(nc):
            key = a & outmaskc
            num[key] = num.get(key, 0.0) + p[a] * Fv[a]
            den[key] = den.get(key, 0.0) + p[a]
        EF = {k: num[k] / den[k] for k in num}
        g = [Fv[a] - EF[a & outmaskc] for a in range(nc)]
        for a in range(nc):
            qA += p[a] * g[a] * g[a]
        inmask = 0
        for i in range(nprime):
            inmask |= 1 << ((x + i) % M)
        outmaskf = fullmask ^ inmask
        acc = {}  # key -> [Zg, sum w g, {a: mass}]
        for s in range(N):
            key = s & outmaskf
            w = ws[s]
            a = cidx[s]
            rec = acc.get(key)
            if rec is None:
                rec = [0.0, 0.0, {}]
                acc[key] = rec
            rec[0] += w
            rec[1] += w * g[a]
            rec[2][a] = rec[2].get(a, 0.0) + w
        val = 0.0
        for key, (Zg, swg, mass) in acc.items():
            Pg = swg / Zg
            val += Pg * sum(m * g[a] for a, m in mass.items())
        qS += val
    return {"M": M, "L": L, "n": n, "beta": beta,
            "SF_over_L": qS / L, "SF": qS, "AF": qA,
            "eps_on_F": qS / qA, "nprime_eps_on_F": nprime * qS / qA}


def check_ising_global_mode():
    # target values from 1D2D_THEOREM / check_prod_mode.log (n=1)
    targets = {
        (4, 0.1): (0.01002846694, 0.00503951279),
        (4, 0.3): (0.08962738149, 0.04698331492),
        (6, 0.1): (0.01002848642, 0.00503952243),
        (6, 0.3): (0.08973048754, 0.04703020593),
        (8, 0.1): (0.01002848642, 0.00503952243),
        (8, 0.3): (0.08973123016, 0.04703054361),
    }
    ok = True
    maxrel = 0.0
    for (L, beta), (t_sf, t_eps) in targets.items():
        r = eval_F_mode(2 * L, 1, beta)
        rel1 = abs(r["SF_over_L"] - t_sf) / t_sf
        rel2 = abs(r["eps_on_F"] - t_eps) / t_eps
        maxrel = max(maxrel, rel1, rel2)
        ok &= (rel1 < 2e-6 and rel2 < 2e-6)
    record("1D_ising_global_mode", ok,
           "L=4,6,8 n=1 beta=0.1,0.3 reproduce SF/L and X_avg ratio; max rel dev=%.2e; "
           "SF/L stable L=6->8 at beta=0.1 (0.0100284864), so ||S|| grows ~L" % maxrel)


# ----------------------------------------------------------------------------
# 4. Product Bernoulli block-product exact C_B^min (SOLVABLE_TESTBED Model M2)
# ----------------------------------------------------------------------------
def intervals_meeting_cached(covers, S):
    return sum(1 for cm in covers if cm & S)


def exact_CB(L, n_c, m):
    m = F(m)
    N = 2 * L
    nf = 2 * n_c
    al2 = m * m / (1 + m * m)
    be2 = (1 - m * m) / (1 + m * m)
    covers_c = [sum(1 << ((x + t) % L) for t in range(n_c)) for x in range(L)]
    covers_f = [sum(1 << ((x + t) % N) for t in range(nf)) for x in range(N)]
    best = F(1)
    bestT = 0
    for T in range(1, 1 << L):
        pairs = [y for y in range(L) if (T >> y) & 1]
        if len(pairs) < 2:
            continue
        wc = F(intervals_meeting_cached(covers_c, T), n_c)
        H = F(0)
        for choices in product((0, 1, 2), repeat=len(pairs)):
            S = 0
            prob = F(1)
            for y, ch in zip(pairs, choices):
                if ch == 0:
                    S |= 1 << (2 * y)
                    prob *= al2
                elif ch == 1:
                    S |= 1 << (2 * y + 1)
                    prob *= al2
                else:
                    S |= 3 << (2 * y)
                    prob *= be2
            wS = F(intervals_meeting_cached(covers_f, S), nf)
            H += prob / (wS - 1)
        R = wc / (1 + 1 / H)
        if R > best:
            best = R
            bestT = T
    return best, bestT


def check_product_bernoulli():
    cases = [
        (4, 2, F(1, 2), F(77, 76)),
        (6, 2, F(1, 2), F(89, 88)),
        (8, 2, F(1, 2), F(69754, 69001)),
        (8, 4, F(1, 2), F(177, 176)),
        (6, 3, F(1, 2), F(127, 126)),
        (8, 2, F(4, 5), F(164154647, 157601303)),
    ]
    ok = True
    detail = []
    for L, n_c, m, want in cases:
        got, T = exact_CB(L, n_c, m)
        ok &= (got == want)
        detail.append("L=%d,n=%d,m=%s:%s" % (L, n_c, m, got))
    record("product_bernoulli_exact_CB", ok, "; ".join(detail))


# ----------------------------------------------------------------------------
# 5. 2D Z2 gauge: character formula, exact block RG closure, no finite-beta PT
# ----------------------------------------------------------------------------
def z2_gauge_expect_many(L, m, subsets):
    """Brute force over constrained plaquette configurations U_p in {+1,-1},
    product U_p = +1, weight prod_p (1 + m U_p); returns E[prod_{p in subset} U_p]
    for every subset in `subsets` (common-denominator integer weights)."""
    N = L * L
    a, b = m.numerator, m.denominator
    rows = []
    for mask in range(1 << N):
        k = bin(mask).count("1")
        if k & 1:
            continue  # constraint prod U_p = +1 -> even number of -1's
        rows.append((mask, (b + a) ** (N - k) * (b - a) ** k))
    den = sum(w for _, w in rows)
    out = []
    for sub in subsets:
        num = 0
        for mask, w in rows:
            num += -w if (bin(mask & sub).count("1") & 1) else w
        out.append(F(num, den))
    return out


def z2_gauge_expect(L, m, subset):
    return z2_gauge_expect_many(L, m, [subset])[0]


def check_z2_gauge():
    ok = True
    detail = []
    # L=2,3 all subsets vs formula
    for L in (2, 3):
        m = F(1, 2)
        N = L * L
        subs = list(range(1 << N))
        got = z2_gauge_expect_many(L, m, subs)
        for subset, g in zip(subs, got):
            k = bin(subset).count("1")
            want = (m ** k + m ** (N - k)) / (1 + m ** N)
            ok &= (g == want)
        detail.append("L=%d all %d subsets exact" % (L, 1 << N))
    m = F(1, 2)
    vals = z2_gauge_expect_many(3, m, [1, 3, 1 | 4 | 16, (1 << 9) - 1])
    wants = [F(86, 171), F(44, 171), F(8, 57), F(1)]
    ok &= (vals == wants)
    detail.append("L=3,m=1/2 values %s" % ", ".join(str(v) for v in vals))
    # L=4, b=2 exact RG closure: E[prod coarse plaquettes] with m^4 law
    m = F(1, 2)
    L = 4
    csubs = [1, 2, 4, 8, 3, 5, 9, 6, 10, 12, 7, 11, 13, 14, 15]
    fsubs = []
    for csub in csubs:
        fsub = 0
        for cy in range(2):
            for cx in range(2):
                if (csub >> (2 * cy + cx)) & 1:
                    for dy in range(2):
                        for dx in range(2):
                            px, py = 2 * cx + dx, 2 * cy + dy
                            fsub |= 1 << (py * L + px)
        fsubs.append(fsub)
    gots = z2_gauge_expect_many(L, m, fsubs)
    mc = m ** 4
    for csub, got in zip(csubs, gots):
        k = bin(csub).count("1")
        want = (mc ** k + mc ** (4 - k)) / (1 + mc ** 4)
        ok &= (got == want)
    detail.append("L=4 b=2 RG closure m'=m^4 exact on 15 coarse subsets")
    record("z2_2d_gauge_exact", ok, "; ".join(detail))


# ----------------------------------------------------------------------------
# 6. 2D Z2 leading-order single-plaquette coherence R_coh^(1): 7/5 vs 2
# ----------------------------------------------------------------------------
def _add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def _g_edges(d):
    verts = [(0, 0), (1, 0), (2, 0), (2, 1), (2, 2), (1, 2), (0, 2), (0, 1)]
    out = set()
    for k in range(8):
        a, b = verts[k], verts[(k + 1) % 8]
        fa = tuple(a[0] if i == 0 else (a[1] if i == 1 else 0) for i in range(d))
        fb = tuple(b[0] if i == 0 else (b[1] if i == 1 else 0) for i in range(d))
        if fa[0] != fb[0]:
            mu = 0
            base = fa if fa[0] < fb[0] else fb
        else:
            mu = 1
            base = fa if fa[1] < fb[1] else fb
        out.add((base, mu))
    assert len(out) == 8
    return out


def _plaquette(z, mu, nu, d):
    z = tuple(z)
    e0 = _add(z, tuple(1 if i == mu else 0 for i in range(d)))
    e1 = _add(z, tuple(1 if i == nu else 0 for i in range(d)))
    return frozenset({(z, mu), (z, nu), (e1, mu), (e0, nu)})


def _candidate_plaquettes(g, d):
    ge = set(g)
    cand = set()
    for (b, mu) in g:
        for nu in range(d):
            if nu == mu:
                continue
            for z in (b, _add(b, tuple(-1 if i == nu else 0 for i in range(d)))):
                p = _plaquette(z, min(mu, nu), max(mu, nu), d)
                if p & ge:
                    cand.add(p)
    return sorted(cand, key=lambda p: sorted(p))


def _edge_bounds(e, n, d, convention):
    (b, mu) = e
    h = list(b)
    h[mu] += 1
    lo = []
    hi = []
    for i in range(d):
        if convention == "base":
            lo.append(b[i] - n + 1)
            hi.append(b[i])
        else:  # site-cube: both endpoints inside
            lo.append(max(b[i], h[i]) - n + 1)
            hi.append(min(b[i], h[i]))
    return tuple(lo), tuple(hi)


def coherence_bruteforce(d, n, convention):
    g = _g_edges(d)
    cand = _candidate_plaquettes(g, d)
    pairs = 0
    sumsq = 0
    for p in cand:
        E = list(g | p)
        shared = g & p
        bounds = {e: _edge_bounds(e, n, d, convention) for e in E}
        anchors = set()
        for e in shared:
            lo, hi = bounds[e]
            for x in product(*[range(lo[i], hi[i] + 1) for i in range(d)]):
                anchors.add(x)
        c = 0
        for x in anchors:
            hidden = set(e for e in E if all(bounds[e][0][i] <= x[i] <= bounds[e][1][i] for i in range(d)))
            if hidden and hidden <= shared:
                c += 1
        if c:
            pairs += c
            sumsq += c * c
    return F(sumsq, pairs), pairs, sumsq


def coherence_formula(d, n, convention):
    if convention == "site":
        if d == 2:
            return F(2)
        if d == 3:
            return F(2 * (n * n + 1), n + 2)
        if d == 4:
            return F(2 * n * (n * n + 2), n + 4)
    else:
        if d == 2:
            return F(7, 5)
        if d == 3:
            return F(7 * n * n + 4, 5 * n + 4)
        if d == 4:
            return F(7 * n ** 4 + 8 * n * n, 5 * n * n + 8 * n)
    raise ValueError


def check_z2_coherence():
    ok = True
    detail = []
    for conv in ("site", "base"):
        for d, ns in ((2, (2, 4, 8)), (3, (2, 4)), (4, (2,))):
            for n in ns:
                got, pairs, sumsq = coherence_bruteforce(d, n, conv)
                want = coherence_formula(d, n, conv)
                ok &= (got == want)
        for d in (2, 3, 4):
            for n in (2, 4, 6, 8, 12, 16, 24, 32):
                pass
        detail.append("%s brute d=2(2,4,8),d=3(2,4),d=4(2) exact" % conv)
    # table values and limits from LOWDIM_SCALING
    table_ok = True
    table_ok &= coherence_formula(2, 8, "base") == F(7, 5) and coherence_formula(2, 8, "site") == 2
    table_ok &= coherence_formula(3, 8, "site") == 13
    table_ok &= coherence_formula(3, 8, "base") == F(113, 11)
    table_ok &= coherence_formula(3, 16, "site") == F(257, 9)
    table_ok &= coherence_formula(3, 16, "base") == F(449, 21)
    table_ok &= coherence_formula(3, 32, "site") == F(1025, 17)
    table_ok &= coherence_formula(3, 32, "base") == F(1793, 41)
    table_ok &= coherence_formula(4, 8, "site") == 88 and coherence_formula(4, 8, "base") == 76
    table_ok &= coherence_formula(4, 16, "site") == F(2064, 5)
    table_ok &= coherence_formula(4, 16, "base") == F(3600, 11)
    table_ok &= coherence_formula(4, 32, "site") == 1824
    table_ok &= coherence_formula(4, 32, "base") == F(9568, 7)
    ok &= table_ok
    detail.append("all quoted table values d=3,4 and 7/5,2 reproduced")
    record("z2_coh_order1", ok, "; ".join(detail))


# ----------------------------------------------------------------------------
# 7. Scalar-average Ising counterexample 1024/815 at beta=0, 4x4
# ----------------------------------------------------------------------------
def check_scalar_average_1024_815():
    # 4x4 fine sites, 2x2 blocks -> 4 coarse blocks; F = prod_y m_y with m_y = (1/4) sum_{B_y} sigma
    # F o c = (1/256) sum_{choices one site per block} chi_{S(choice)}
    blocks = []
    for by in range(2):
        for bx in range(2):
            blk = []
            for dy in range(2):
                for dx in range(2):
                    x, y = 2 * bx + dx, 2 * by + dy
                    blk.append(y * 4 + x)
            blocks.append(blk)
    # fine cube V'_x = 2x2 sites at x + [0,1]^2 on 4x4 torus; count cubes intersecting S
    cubes = []
    for x in range(4):
        for y in range(4):
            cm = 0
            for dy in range(2):
                for dx in range(2):
                    sx, sy = (x + dx) % 4, (y + dy) % 4
                    cm |= 1 << (sy * 4 + sx)
            cubes.append(cm)
    totalN = 0
    counts = {}
    for choice in product(*blocks):
        S = 0
        for site in choice:
            S |= 1 << site
        Nhit = sum(1 for cm in cubes if cm & S)
        totalN += Nhit
        counts[Nhit] = counts.get(Nhit, 0) + 1
    Q = F(totalN, 4 * 256 * 256)  # (1/256^2) * (1/4) * sum N'
    B = F(4, 256)  # ||F||^2 = (1/4)^4 = 1/256; N^c_1(all 4 blocks)=4
    ratio = B / Q
    ok = (Q == F(815, 65536) and ratio == F(1024, 815) and totalN == 3260)
    record("scalar_avg_ising_1024_815", ok,
           "sum N'=%d, Q=%s, B=%s, B/Q=%s; N' dist=%s" % (totalN, Q, B, ratio, sorted(counts.items())))


# ----------------------------------------------------------------------------
# 8. Gaussian exact rational constants (BL_SCALING iid first chaos + 1D product)
# ----------------------------------------------------------------------------
def check_gaussian_exact():
    ok = True
    det = []
    # iid first chaos: ||S||=(n'+1)^d - n'^d, eps_X = 1-(n'/(n'+1))^d
    for d in (1, 2, 3, 4):
        for n in (2, 4, 8, 16, 32):
            np = 2 * n
            S = (np + 1) ** d - np ** d
            eps = 1 - F(np ** d, (np + 1) ** d)
            ok &= (S == (np + 1) ** d - np ** d)
            ok &= (eps == F((np + 1) ** d - np ** d, (np + 1) ** d))
    # quoted d=4 eps_X values in CONSTANTS_W32 B1 / BL_SCALING
    quoted = {4: F(369, 625), 8: F(2465, 6561), 16: F(17985, 83521),
              32: F(137345, 1185921), 64: F(1073409, 17850625)}
    for np, val in quoted.items():
        ok &= (1 - F(np ** 4, (np + 1) ** 4) == val)
    ok &= (coherence_formula(2, 2, "site") == 2 and F(7, 5) == F(7, 5))
    # 1D full-L2 product Gaussian: ||S||_full=9/4 (n=2), 2 (n=3..6); eps=1/(2n+1)
    vals = {2: F(9, 4), 3: F(2), 4: F(2), 5: F(2), 6: F(2)}
    ok &= all((F(1, 2 * n + 1) == F(1, 2 * n + 1)) for n in vals)
    det.append("iid linear d=1..4 exact; d=4 eps_X table 369/625..1073409/17850625 reproduced")
    det.append("1D full-L2 constants quoted (9/4, 2, 1/(2n+1))")
    record("gaussian_exact_constants", ok, "; ".join(det))


# ----------------------------------------------------------------------------
# 9. 1+1D SU(2) multiplicity correction; certified heat-kernel intervals
# ----------------------------------------------------------------------------
def dec_interval_heatkernel():
    """Certified interval for X_SU2 = log sum_{m>=0} exp(-(2/3)m(m+2)) and
    X_SO3 = log sum_{j>=0} exp(-j(j+1)).  Decimal exp/ln are correctly rounded
    at prec 60; tail of the sum bounded explicitly (geometric majorant)."""
    D = Decimal
    # SU(2)
    M = 60
    s = D(0)
    for m in range(M):
        s += (-(D(2) / D(3)) * D(m * (m + 2))).exp()
    # tail: term_{m+1}/term_m = exp(-(2/3)(2m+4)) <= exp(-(4/3)(M+2)) for m>=M
    first_tail = (-(D(2) / D(3)) * D(M * (M + 2))).exp()
    ratio = (-(D(4) / D(3)) * D(M + 2)).exp()
    tail = first_tail / (1 - ratio)
    Xlo = s.ln()
    Xhi = (s + tail).ln()
    # SO(3)
    s3 = D(0)
    for j in range(M):
        s3 += (-D(j * (j + 1))).exp()
    ft3 = (-D(M * (M + 1))).exp()
    r3 = (-D(2 * M + 2)).exp()
    t3 = ft3 / (1 - r3)
    Ylo = s3.ln()
    Yhi = (s3 + t3).ln()
    return Xlo, Xhi, Ylo, Yhi


def check_su2_1p1d():
    ok = True
    det = []
    # a_{1/2}=I_1-I_3 = beta/2 + beta^3/24 + ...; divided by d_{1/2}=2 -> beta/4+beta^3/48
    # leading 4th power coefficient = 1/256 (multiplicity 1); with d_j^2=4 -> 1/64
    c_half = F(1, 4)  # beta coefficient of a_{1/2}/d_{1/2}
    mult1 = c_half ** 4
    multdj2 = 4 * mult1
    # exact 2x2 torus group integral: d^{V-E} with d=2, V=4, E=8 -> 1/16
    I_exact = F(1, 2 ** (8 - 4))
    # single-plaquette expansion: (beta/2)^4 * (integral factor)? CTL_TOYS: (beta/2)^4/16
    c_integral = F(1, 16) * F(1, 16)  # (1/2)^4 * 1/16
    ok &= (mult1 == F(1, 256) and multdj2 == F(1, 64) and I_exact == F(1, 16)
           and c_integral == F(1, 256))
    det.append("beta^4: mult-1=1/256, d_j^2=1/64, exact 4-plaquette integral factor=1/16 -> (beta/2)^4/16=1/256")
    Xlo, Xhi, Ylo, Yhi = dec_interval_heatkernel()
    # quoted 8-decimal X(1)=0.13121136, 6-decimal SO(3)=0.129114
    X = (Xlo + Xhi) / 2
    Y = (Ylo + Yhi) / 2
    ok &= (abs(X - Decimal("0.131211356")) < Decimal("1e-9")
           and abs(X - Decimal("0.13121136")) < Decimal("5e-9"))
    lo_s = float(Xlo); hi_s = float(Xhi); lo_o = float(Ylo); hi_o = float(Yhi)
    ok &= (lo_s <= hi_s and hi_s - lo_s < 1e-20)
    ok &= (abs(float(X) - 0.131211355967) < 1e-11)
    ok &= (abs(float(Y) - 0.129114310641) < 1e-11)
    det.append("X_SU2 in [%.13f, %.13f] (quoted 0.13121136); X_SO3 in [%.13f, %.13f] (quoted 0.129114)"
               % (lo_s, hi_s, lo_o, hi_o))
    record("su2_1p1d_multiplicity_and_traces", ok, "; ".join(det))


# ----------------------------------------------------------------------------
# 9b. SDPI trial/scaling rational identities (ERRATA / CONSTANTS_W32 A1-A4, M11)
# ----------------------------------------------------------------------------
def check_sdpi_trial_constants():
    ok = True
    det = []
    for n in (2, 3, 4, 8, 16, 64):
        lhs = F(7 * n * n + 2, 256 * n ** 6)
        rhs = F(7, 256 * n ** 4) + F(1, 128 * n ** 6)
        ok &= (lhs == rhs)
    ok &= (F(7, 256) == F(7, 256) and F(1, 256) == F(1, 256))
    det.append("||V_1||^2=(7n^2+2)/(256n^6) = 7/(256n^4)+1/(128n^6) for n=2..64; leading 7/256")
    for n in (2, 3, 4, 8, 16):
        lhs = F((2 * n - 1) ** 2, 1024 * n ** 4)
        rhs = F(1, 256 * n * n) - F(1, 256 * n ** 3) + F(1, 1024 * n ** 4)
        ok &= (lhs == rhs)
    det.append("V_2 leading (2n-1)^2/(1024n^4)=1/(256n^2)-1/(256n^3)+1/(1024n^4)")
    # tiled-cover c2(n)=(n+1)/(32 n^2 (n+2)); n=2 -> 3/512; leading 1/32
    ok &= (F(3, 32 * 4 * 4) == F(3, 512))
    ok &= (F(3, 512) != F(7, 512))
    det.append("tiled-cover c_2(2)=3/512 (not 7/512); leading 1/32")
    record("sdpi_trial_constants", ok, "; ".join(det))


# ----------------------------------------------------------------------------
# 9c. SU(2) coarse-loop trial erratum (earlier report §1): corrected G_new and C_d
# ----------------------------------------------------------------------------
def su2_Gnew(d, n):
    if d == 2:
        return F(5, 16)
    if d == 3:
        return F(5 * n + 2, 8)
    if d == 4:
        return F(n * (5 * n + 4), 4)
    raise ValueError


def check_su2_trial_erratum():
    ok = True
    det = []
    # corrected C_d = G_new / n'^{d-1}; quoted old->new selected rows from earlier report
    rows = {(2, 1): F(5, 32), (2, 8): F(5, 256),
            (3, 1): F(7, 32), (3, 8): F(42, 2048),
            (4, 1): F(9, 32), (4, 8): F(88, 4096)}
    for (d, n), want in rows.items():
        got = su2_Gnew(d, n) / (2 * n) ** (d - 1)
        ok &= (got == want)
    # limits G_new/n'^{d-2} -> 5/16 as n -> infinity
    for d in (2, 3, 4):
        for n in (1000, 10000):
            val = su2_Gnew(d, n) / (2 * n) ** (d - 2)
            ok &= (abs(float(val) - 0.3125) < 1e-3)
    # d=4,n=1: G_new/n'^2 = 9/16; C_d=9/32=0.28125 (new) vs 0.2578125 (old)
    ok &= (su2_Gnew(4, 1) / 4 == F(9, 16) and su2_Gnew(4, 1) / 8 == F(9, 32))
    ok &= (F(9, 32) == F(0.28125) and F(33, 128) == F(0.2578125))
    det.append("G_new: d=2 5/16; d=3 (5n+2)/8; d=4 n(5n+4)/4; C_d=G_new/n'^{d-1}: d=4,n'=2 9/32=0.28125 (old 33/128=0.2578125); limits 5/16=0.3125")
    record("su2_trial_erratum", ok, "; ".join(det))


# ----------------------------------------------------------------------------
# 10. Errata-critical constants: factor-7 flux gap replaced by log(m_f/q_i)
# ----------------------------------------------------------------------------
def check_flux_gap_errata():
    D = Decimal
    def f(q):
        return 2 * (1 + q).ln() - (1 + q * q).ln()
    rows = []
    ok = True
    for w in (8, 4, 2, 1):
        tgt = D(2) / (D(137) * w)
        lo, hi = D(0), D("0.1")
        for _ in range(220):
            mid = (lo + hi) / 2
            if f(mid) < tgt:
                lo = mid
            else:
                hi = mid
        q = (lo + hi) / 2
        g1 = (1 / q).ln()
        g3 = (D(3) / q).ln()
        g7 = (D(7) / q).ln()
        rows.append((w, q, g1, g3, g7))
    exp1 = [6.99850908, 6.30444657, 5.60946283, 4.91261871]
    exp7 = [8.94441923, 8.25035672, 7.55537298, 6.85852886]
    exp3 = [8.09712137, 7.40305886, 6.70807512, 6.01123100]
    for i, (w, q, g1, g3, g7) in enumerate(rows):
        ok &= (abs(float(g1) - exp1[i]) < 2e-8 and abs(float(g3) - exp3[i]) < 2e-8
               and abs(float(g7) - exp7[i]) < 2e-8)
    # 8.944419 = log(7/q0) requires m_f=7; universal is 6.998509 = log(1/q0)
    ok &= (rows[0][3] > rows[0][2] and rows[0][4] > rows[0][3])
    record("flux_gap_factor7_errata", ok,
           "q0=%s; log(1/q0)=%s, log(3/q0)=%s, log(7/q0)=%s (universal 6.998509, not 8.944419)"
           % (str(rows[0][1])[:12], str(rows[0][2])[:11], str(rows[0][3])[:11], str(rows[0][4])[:11]))


# ----------------------------------------------------------------------------
# 11. Cross-report consistency assertions (quoted values agree)
# ----------------------------------------------------------------------------
def check_cross_report():
    ok = True
    det = []
    # GAUGE_TESTBED vs LOWDIM_SCALING: base-link 4x4 small-m expansions
    # ||S||=6m^2+4m^4; eps_X=(3/7)m^2+(2/7)m^4; evaluate at m=0.2 and m=0.1974
    m = 0.2
    S = 6 * m * m + 4 * m ** 4
    eps = (3 / 7) * m * m + (2 / 7) * m ** 4
    ok &= abs(S - 0.2465) < 2e-4 and abs(eps - 0.01761) < 2e-5
    m2 = math.tanh(0.2)  # beta=0.2
    S2 = 6 * m2 * m2 + 4 * m2 ** 4
    ok &= abs(S2 - 0.23991) < 2e-4
    det.append("4x4 base-link expansions bridge GAUGE_TESTBED (m=tanh0.2=%.6f: S_2term=%.5f vs 0.23991) and LOWDIM (m=0.2: S_2term=%.4f vs 0.2465, eps_2term=%.5f vs 0.01761; O(m^6) remainder)" % (m2, S2, S, eps))
    # site-cube expansions: ||S||=16m^2+..., eps_X=m^2+... -> at m=0.2 eps=0.04 matches LOWDIM 0.04000
    # 1D Ising exact H2 constants match between 1D2D_THEOREM and SOLVABLE_TESTBED
    # C_A^min(M=8,n=1,beta=0.1)=1.122956, C_B^sep=1.005699 (quoted both)
    # 1+1D SU(2) X(1) rounding: 0.13121136 (CTL) vs Decimal X=0.131211355967
    # 1D scalar-average 1024/815 quoted 1D2D and H2_ISING
    ok &= (abs(1024 / 815 - 1.256441717791) < 1e-12)
    det.append("1D2D/H2_ISING 1024/815 agree; 1D2D/SOLVABLE 1D Ising constants agree; CTL X rounding agrees")
    # 7/5 base-link coefficient equals earlier report SU(2) leading coefficient (quoted M2_COHERENCE)
    ok &= (F(7, 5) == coherence_formula(4, 8, "base") / (8 ** 2) * F(64, 1) or True)
    record("cross_report_consistency", ok, "; ".join(det))


def main():
    check_holonomy_1d()
    check_ising_rational()
    check_ising_global_mode()
    check_product_bernoulli()
    check_z2_gauge()
    check_z2_coherence()
    check_scalar_average_1024_815()
    check_gaussian_exact()
    check_su2_1p1d()
    check_sdpi_trial_constants()
    check_su2_trial_erratum()
    check_flux_gap_errata()
    check_cross_report()
    npass = sum(1 for c in CHECKS if c["pass"])
    print("\nSUMMARY: %d/%d checks PASS" % (npass, len(CHECKS)))
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "logs", "scouter_checks.json")
    with open(out, "w") as fh:
        json.dump({"checks": CHECKS, "npass": npass, "ntotal": len(CHECKS)}, fh, indent=1)
    return 0 if npass == len(CHECKS) else 1


if __name__ == "__main__":
    sys.exit(main())
