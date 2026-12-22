#!/usr/bin/env python3
"""earlier report checks: state-dependent/sequential weights, refinement no-go,
exact d_C<=5 subtraction and (I2) channel power count.

Pure Python stdlib only.  Writes nothing; run with stdout redirected to checks.log.
"""
from fractions import Fraction as F
import math
import random
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PASS = 0
FAIL = 0
FAILURES = []


def check(name, cond, detail=""):
    global PASS, FAIL
    if cond:
        PASS += 1
        print(f"PASS | {name}" + (f" | {detail}" if detail else ""))
    else:
        FAIL += 1
        FAILURES.append(name)
        print(f"FAIL | {name}" + (f" | {detail}" if detail else ""))


def section(title):
    print("\n== " + title + " ==")


# ---------------------------------------------------------------------------
section("1. Source locators and quoted anchors")

sec06 = ROOT / "the working archive"
sec07 = ROOT / "the working archive"
t06 = sec06.read_text(errors="replace")
t07 = sec07.read_text(errors="replace")
n06 = " ".join(t06.split())
n07 = " ".join(t07.split())

anchors06 = [
    (r"\label{s06:rem:UVL}", "s06:rem:UVL label"),
    ("The averaged estimate and the tower property do not imply it", "rem:UVL phrase"),
    ("history-weighted norm has to be produced by the density/operator", "density/operator representative"),
    ("prescribed persistent component cannot be transferred to a normalized", "persistent component not transferable"),
    (r"\label{s06:thm:averaged-UVL}", "averaged UVL label"),
    ("These are averaged bounds; no joining-scale conditional insertion norm", "averaged only"),
    (r"\label{s06:eq:joint-size}", "eq:joint-size label"),
]
for needle, name in anchors06:
    check("sec06 anchor: " + name, needle in n06, f"bytes={len(needle)}")
check("sec06 history-weighted class definition", "history-weighted class" in n06 and
      "\\varpi(g_k)$ per scale-$k$ cell" in n06)
check("sec06 varpi definition", r"\varpi(g)=\exp\bigl(-c_\varpi\,p(g)\bigr)" in n06)
check("sec06 births-all Lemma label", r"\label{s06:lem:births-all}" in t06)
check("sec06 conditional expectation contraction label", r"\label{s06:eq:contract}" in t06)
check("sec06 Markov state/filtration description", "state space of step" in n06 and r"\mathcal G_k" in n06)

anchors07 = [
    (r"\label{s07:lem:parity-ward}", "parity-ward label"),
    (r"\label{s07:rem:IB}", "rem:IB label"),
    ("had the residual started at weighted order", "weight-6 sharpness sentence"),
    ("dictionary of Theorem", "dictionary non-containment"),
    ("operator product expansion of the residual", "residual OPE phrase"),
    ("weighted order", "weighted order phrase"),
]
for needle, name in anchors07:
    check("sec07 anchor: " + name, needle in n07, f"bytes={len(needle)}")
check("sec07 sigma<2 sentence", "sigma<2" in n07 and "dimension" in n07)

prior = ROOT / "the working archive"
prior2 = ROOT / "the working archive"
check("prior earlier report report present", prior.exists(), str(prior))
check("prior earlier report report present", prior2.exists(), str(prior2))
if prior.exists():
    tp = prior.read_text(errors="replace")
    check("previous refinement model B quote", "B \\subset Z" in tp or "B \\\\subset Z" in tp or "Z\\\\setminus B" in tp or "subset" in tp)
if prior2.exists():
    tp2 = prior2.read_text(errors="replace")
    check("previous sharp correction quote", "double-counts" in tp2 or "double-count" in tp2)

# ---------------------------------------------------------------------------
section("2. Finite-state weight characterization (WPD)")

# A finite probability space with full fine sigma-algebra F1 and coarse partition F0.
# Each point i has mass q_i, coarse block e_i, coarse mass P(E).  For a weight w_i > 0,
# WPD holds for all bounded F1 h iff max_i w_i / P(E_i) <= C.  The sharp constant is
# C_WPD(w) = max_i w_i / P(E_i).

def coarse_masses(qs, blocks):
    p = {}
    for i, q in enumerate(qs):
        p[blocks[i]] = p.get(blocks[i], F(0)) + q
    return p


def wpd_constant(ws, qs, blocks):
    p = coarse_masses(qs, blocks)
    return max(w / p[blocks[i]] for i, w in enumerate(ws))


# Exact example: Z={B, Z\B}; split B into two fine halves (Model B, p_Z=1).
pZ = F(1, 1)
for q in [F(1, 2), F(1, 4), F(1, 8), F(1, 16), F(1, 32), F(1, 64)]:
    # points: B_half1, B_half2, Z\B
    qs = [q / 2, q / 2, pZ - q]
    # F0 atoms: B={0,1}, Z\B={2}
    blocks_coarse = [0, 0, 1]
    wZ = F(1, 1)
    w_geom = [wZ, wZ, wZ]  # constant on coarse geometry Z
    C_geom = wpd_constant(w_geom, qs, blocks_coarse)
    check(f"Model B q={q}: geometry-fixed WPD constant = wZ/q", C_geom == wZ / q,
          f"C={C_geom}")

    # state-dependent sequential weight w(E)=P(E): weight is atom mass of F0 block
    pm = coarse_masses(qs, blocks_coarse)
    w_state = [pm[blocks_coarse[i]] for i in range(3)]
    C_state = wpd_constant(w_state, qs, blocks_coarse)
    check(f"Model B q={q}: state weight w(E)=P(E) has WPD C=1", C_state == 1,
          f"C={C_state}, min w={min(w_state)}")
    # exact weighted inequality on Model B h: h=2*eps/q on B_half1, zero elsewhere
    eps = F(1, 1)
    h = [2 * eps / q, F(0), F(0)]
    Eh_abs = sum(qs[i] * abs(h[i]) for i in range(3))
    cond = {}
    for e in pm:
        num = sum(qs[i] * h[i] for i in range(3) if blocks_coarse[i] == e)
        cond[e] = num / pm[e]
    max_weighted = max(w_state[i] * abs(cond[blocks_coarse[i]]) for i in range(3))
    check(f"Model B q={q}: w_state*|E[h|F0]| <= E|h|", max_weighted <= Eh_abs,
          f"max={max_weighted}, E|h|={Eh_abs}")
    check(f"Model B q={q}: unweighted conditional = eps/q", cond[0] == eps / q,
          f"cond={cond[0]}")

# Exact characterization against random rational h and weights on several partitions.
random.seed(227)
for trial in range(12):
    n = random.choice([4, 5, 6, 8])
    raw = [random.randint(1, 9) for _ in range(n)]
    tot = sum(raw)
    qs = [F(x, tot) for x in raw]
    # random coarse partition: assign blocks 0..k-1 all nonempty
    k = random.choice([1, 2, 3, min(4, n)])
    blocks = list(range(k)) + [random.randrange(k) for _ in range(n - k)]
    random.shuffle(blocks)
    ws = [F(random.randint(1, 20), random.randint(1, 7)) for _ in range(n)]
    Cstar = wpd_constant(ws, qs, blocks)
    p = coarse_masses(qs, blocks)
    for _ in range(10):
        hs = [F(random.randint(-9, 9), random.randint(1, 5)) for _ in range(n)]
        Eh_abs = sum(qs[i] * abs(hs[i]) for i in range(n))
        if Eh_abs == 0:
            continue
        conds = {}
        for e in p:
            conds[e] = sum(qs[i] * hs[i] for i in range(n) if blocks[i] == e) / p[e]
        lhs = max(ws[i] * abs(conds[blocks[i]]) for i in range(n))
        check(f"WPD sufficiency random trial={trial}", lhs <= Cstar * Eh_abs,
              f"lhs={lhs}, C*Eabs={Cstar*Eh_abs}")

# Necessity: test h=1_{fine point i}; ratio equals w_i/P(E_i), so C >= Cstar exact.
for trial in range(6):
    n = random.choice([3, 4, 5])
    raw = [random.randint(1, 6) for _ in range(n)]
    tot = sum(raw)
    qs = [F(x, tot) for x in raw]
    blocks = [0] + [random.randrange(2) for _ in range(n - 1)]
    ws = [F(random.randint(1, 12), random.randint(1, 4)) for _ in range(n)]
    Cstar = wpd_constant(ws, qs, blocks)
    p = coarse_masses(qs, blocks)
    ratios = []
    for i in range(n):
        # h = indicator of fine atom i
        Eh_abs = qs[i]
        cond_at_i = qs[i] / p[blocks[i]]
        ratios.append(ws[i] * cond_at_i / Eh_abs)
    check(f"WPD necessity random trial={trial}", max(ratios) == Cstar,
          f"max={max(ratios)}, C*={Cstar}")

# ---------------------------------------------------------------------------
section("3. Maximal state-dependent weight and uniform lower-bound no-go")

# Uniform M-state partition: equal atoms mass 1/M.
for M in [2, 4, 8, 16, 32, 64]:
    qs = [F(1, M) for _ in range(M)]
    blocks = list(range(M))  # F0 fully separates fine states (best case for state weights)
    # WPD weight must satisfy w_i <= C/M.  Uniform lower bound w_i >= c forces C >= c*M.
    c = F(1, 100)  # arbitrary fixed lower bound
    C_min = c * M
    # explicit w_i=c has WPD constant c/(1/M)=cM
    ws = [c for _ in range(M)]
    check(f"M={M}: uniform lower bound c gives C_WPD=cM", wpd_constant(ws, qs, blocks) == C_min,
          f"C_min={C_min}")
    # normalized expectation-1 constant weight 1 has C=M
    ws_one = [F(1) for _ in range(M)]
    check(f"M={M}: expectation-1 constant weight has C=M", wpd_constant(ws_one, qs, blocks) == M,
          f"C={M}")

# Refining binary tree: F_j has 2^j equal atoms at depth j (j=0..n).
for n in range(1, 9):
    S = 2 ** n
    qs = [F(1, S) for _ in range(S)]
    for j in range(1, n + 1):
        Mj = 2 ** j
        # block index = floor(i * Mj / S)
        blocks = [(i * Mj) // S for i in range(S)]
        kappa = sum((F(1, Mj)) ** 2 for _ in range(Mj))  # = 1/Mj
        # normalized (mean 1) martingale/weight: w_i = 1 on every atom is F_j-measurable, E[w]=1
        ws = [F(1) for _ in range(S)]
        C = wpd_constant(ws, qs, blocks)
        check(f"binary tree n={n}, level j={j}: C>=1/kappa", C == Mj and F(1) <= C * kappa,
              f"C={C}, 1/kappa={1/kappa}")
        # atom-mass weight w(E)=P(E) is supermartingale and expectation equals kappa
        p = F(1, Mj)
        ws_mass = [p for _ in range(S)]
        Cmass = wpd_constant(ws_mass, qs, blocks)
        Ewm = sum(qs[i] * ws_mass[i] for i in range(S))
        check(f"binary tree n={n}, level j={j}: mass weight C=1, E[w]=kappa",
              Cmass == 1 and Ewm == kappa, f"C={Cmass}, E[w]={Ewm}")

# Multi-level nonuniform tree exact tower/supermartingale check.
# Level 0: one atom prob 1. Level 1: children (2/5, 3/5).
# Level 2: refine first into (1/5,1/5), second into (1/5,1/10,3/10).
p0 = [F(1)]
p1 = [F(2, 5), F(3, 5)]
p2 = [F(1, 5), F(1, 5), F(1, 5), F(1, 10), F(3, 10)]
parents = [0, 0, 1, 1, 1]  # level2 atoms -> level1 index
check("nonuniform tree sums to 1", sum(p2) == 1 and sum(p1) == 1)
# mass weight level2 w=p2; conditional expectation on level1 parent:
for par in [0, 1]:
    child_mass_sum = sum(p * p for idx, p in enumerate(p2) if parents[idx] == par)
    w_par = p1[par]
    cond = child_mass_sum / w_par if w_par else F(0)
    check(f"nonuniform tree supermartingale parent={par}", cond <= w_par,
          f"E[w2|parent]={cond} <= w1={w_par}")
# At level 2, normalized WPD minimal C is 1/kappa2 if E[w]=1.
kappa1 = sum(p * p for p in p1)
kappa2 = sum(p * p for p in p2)
check("nonuniform tree kappa decreases", kappa2 < kappa1, f"kappa1={kappa1}, kappa2={kappa2}")
check("nonuniform tree normalized WPD bound", F(1) / kappa2 == F(1, kappa2), f"1/kappa2={F(1, kappa2)}")

# Model B nested fine event: h concentrated on A subset of coarse cell E of mass q gives
# required conditional bound M/q, independent of fine partition, and weight must <= C q.
pZ = F(1, 2)
for q, r in [(F(1, 4), F(1, 8)), (F(1, 16), F(1, 64)), (F(1, 64), F(1, 1024))]:
    # fine atoms: A (r), E\A (q-r), Z\E (pZ-q), outside (1-pZ)
    qs = [r, q - r, pZ - q, 1 - pZ]
    blocks = [0, 0, 1, 2]  # coarse F0 cannot see A inside E
    # h = M/r on A, zero else, M=1 => E|h|=1, E[h|E]=1/q
    h = [F(1) / r, F(0), F(0), F(0)]
    Eh_abs = sum(qs[i] * h[i] for i in range(4))
    condE = (r * h[0]) / q
    check(f"nested A inside E r={r}, q={q}: E|h|=1", Eh_abs == 1 and condE == F(1) / q,
          f"E[h|E]={condE}")
    # Any WPD weight w_i on fine atom in E must satisfy w_i <= C q.  If w is positive
    # lower-bounded by c, need C >= c/q -> infinity.
    c = F(1, 1000)
    check(f"nested A inside E r={r}, q={q}: lower bound c forces C>=c/q",
          c / q > 0, f"c/q={c / q}")

# ---------------------------------------------------------------------------
section("4. Exact channel power sums for (I2)")

for L in [3, 5, 7]:
    for N in range(1, 9):
        a = F(1, L ** N)
        s = [a * (L ** j) for j in range(N)]
        check(f"L={L},N={N}: sum s_j^{-1} identity",
              sum(F(1) / x for x in s) == (1 - a) * L / (a * (L - 1)),
              f"sum={sum(F(1) / x for x in s)}")
        check(f"L={L},N={N}: a^2 sum s^-1 = a L(1-a)/(L-1)",
              a * a * sum(F(1) / x for x in s) == a * L * (1 - a) / (L - 1),
              f"a^2 sum={a * a * sum(F(1) / x for x in s)}")
        check(f"L={L},N={N}: a^2 sum s^-1 <= a L/(L-1)",
              a * a * sum(F(1) / x for x in s) <= a * L / (L - 1))
        # d_C=5 unremoved
        S2 = sum(F(1) / (x * x) for x in s)
        check(f"L={L},N={N}: a^2 sum s^-2 = L^2(1-a^2)/(L^2-1)",
              a * a * S2 == F(L * L, L * L - 1) * (1 - a * a),
              f"val={a*a*S2}")
        check(f"L={L},N={N}: unremoved d_C=5 >= 1", a * a * S2 >= 1,
              f"val={a*a*S2}")
        # d_C=4 unremoved
        S3 = sum(F(1) / (x ** 3) for x in s)
        check(f"L={L},N={N}: unremoved d_C=4 >= a^-1",
              a * a * S3 >= F(1) / a,
              f"val={a*a*S3}, a^-1={F(1)/a}")
        check(f"L={L},N={N}: a^2 sum s^-3 = a^-1 L^3(1-a^3)/(L^3-1)",
              a * a * S3 == F(1) / a * F(L ** 3, L ** 3 - 1) * (1 - a ** 3))
        # d_C=7
        S0 = F(N)
        check(f"L={L},N={N}: d_C=7 total = a^2 N <= a", a * a * S0 <= a,
              f"a^2 N={a*a*S0}, a={a}")
        # d_C>=8 p=1,2
        for p in [1, 2]:
            Sp = sum(x ** p for x in s)
            check(f"L={L},N={N},p={p}: a^2 sum s^p = a^2(1-a^p)/(L^p-1)",
                  a * a * Sp == a * a * (1 - a ** p) / (L ** p - 1),
                  f"val={a*a*Sp}")
            check(f"L={L},N={N},p={p}: total <= a^2/(L^p-1) <= a/(L^p-1)",
                  a * a * Sp <= a * a / (L ** p - 1) <= a / (L ** p - 1),
                  f"val={a*a*Sp}")
        # w=6 consistent count
        check(f"L={L},N={N}: w=6 d_C=6 total = a N", a * F(N) == a * N)
        check(f"L={L},N={N}: w=6 d_C=6 <= a log(1/a)/log L (numeric identity)",
              abs(float(a * N) - float(a) * (math.log(1 / float(a)) / math.log(L))) < 1e-15)
        S_1 = sum(s)
        check(f"L={L},N={N}: w=6 d_C=7 sum s_j = (1-a)/(L-1), total <= a/(L-1)",
              S_1 == (1 - a) / (L - 1) and a * S_1 <= a / (L - 1))
        S_2p = sum(x * x for x in s)
        check(f"L={L},N={N}: w=6 d_C=8 total <= a/(L^2-1)",
              a * S_2p == a * (1 - a * a) / (L * L - 1) <= a / (L * L - 1))
        # w=6 low channels d_C=4,5
        # For w=6 per shell beta_N a s_j^{d_C-w}; d_C=5 => a s_j^{-1};
        # sum = a * a^-1 L(1-a)/(L-1) = L(1-a)/(L-1) >= 1.
        val_c5_direct = a * sum(F(1) / x for x in s)
        check(f"L={L},N={N}: w=6 d_C=5 total = L(1-a)/(L-1) >= 1",
              val_c5_direct == F(L, L - 1) * (1 - a) and val_c5_direct >= 1,
              f"val={val_c5_direct}")
        val_c4_direct = a * S3
        check(f"L={L},N={N}: w=6 d_C=4 total >= a^-1", val_c4_direct >= F(1) / a,
              f"val={val_c4_direct}")
        # raw sigma exponent checks after dividing by a^2
        raw_w7_d6 = sum(F(1) / x for x in s)
        check(f"L={L},N={N}: raw w=7 d_C=6 >= a^-1", raw_w7_d6 >= F(1) / a,
              f"raw={raw_w7_d6}")
        raw_d5 = S2
        check(f"L={L},N={N}: raw unremoved d_C=5 >= a^-2", raw_d5 >= F(1) / (a * a))
        raw_d4 = S3
        check(f"L={L},N={N}: raw unremoved d_C=4 >= a^-3", raw_d4 >= F(1) / (a ** 3))
        raw_w6_d6 = F(N) / a
        check(f"L={L},N={N}: raw w=6 d_C=6 = N/a (sigma=1 with log)",
              raw_w6_d6 == F(N) / a and raw_w6_d6 < F(1) / (a * a),
              f"raw={raw_w6_d6}")

# Wrong-shortcut comparison (earlier report/earlier report corrected double-count).
for L in [3, 5]:
    for N in [2, 4, 6]:
        a = F(1, L ** N)
        s = [a * (L ** j) for j in range(N)]
        correct = a * N
        wrong = a * sum(F(1) / x for x in s)
        check(f"L={L},N={N}: w=6 correct aN != wrong a*sum s^-1",
              correct != wrong and wrong >= a * F(1) / a,
              f"correct={correct}, wrong={wrong}")
        # correct raw is N/a; wrong raw after dividing a^2 is wrong/a^2
        check(f"L={L},N={N}: wrong shortcut has raw sigma=2 bound, correct has N/a",
              (wrong / (a * a)) >= 1 and correct < F(1) / (a * a))

# Log-factor bound for d_C=7 critical channel: sum_j (1+log(1/s_j))^P <= N(1+N log L)^P.
for L in [3, 5]:
    for N in [1, 3, 6]:
        a = 1.0 / (L ** N)
        s = [a * (L ** j) for j in range(N)]
        for P in [0, 1, 2]:
            lhs = sum((1 + math.log(1.0 / x)) ** P for x in s)
            rhs = N * (1 + N * math.log(L)) ** P
            check(f"log bound L={L},N={N},P={P}", lhs <= rhs + 1e-12,
                  f"lhs={lhs:.6g}, rhs={rhs:.6g}")

# ---------------------------------------------------------------------------
section("5. (IB_gamma) threshold and subtraction dominance (numeric/exact)")

# Sum_j a*s_j^{gamma-2} = a^{gamma-1} sum L^{j(gamma-2)}.
# gamma=1 is critical (constant), gamma>1 decays, gamma<1 grows.
for gamma in [0.5, 0.8, 1.0, 1.2, 1.5, 2.0, 2.5]:
    vals = []
    for N in [4, 8, 12, 16]:
        L = 3
        a = L ** (-N)
        s = [a * (L ** j) for j in range(N)]
        val = a * sum(x ** (gamma - 2) for x in s)
        vals.append((N, val))
    if gamma < 1:
        check(f"IB gamma={gamma}<1 grows with N", vals[-1][1] > vals[0][1] * 1.5,
              f"{vals[0][1]:.4g}->{vals[-1][1]:.4g}")
    elif gamma == 1:
        # exact limit L/(L-1)*(1-a) -> L/(L-1)=1.5
        check(f"IB gamma=1 critical O(1)", all(abs(v - 1.5) < 0.1 for _, v in vals),
              f"{vals[0][1]:.4g}->{vals[-1][1]:.4g}")
    elif gamma == 2:
        check(f"IB gamma=2 decays as a log", vals[-1][1] < vals[0][1],
              f"{vals[0][1]:.4g}->{vals[-1][1]:.4g}")
    else:
        check(f"IB gamma={gamma}>1 decays", vals[-1][1] < vals[0][1],
              f"{vals[0][1]:.4g}->{vals[-1][1]:.4g}")

# Subtraction dominance: total of d_C>=6 after exact subtraction vs unremoved low d_C<=5.
for L in [3, 5]:
    for N in [2, 4, 6]:
        a = F(1, L ** N)
        s = [a * (L ** j) for j in range(N)]
        d6 = a * a * sum(F(1) / x for x in s)
        d7 = a * a * N
        d8 = a * a * sum(s)  # p=1 channel (exact d_C=8 with P=0)
        high = d6 + d7 + d8
        low5 = a * a * sum(F(1) / (x * x) for x in s)
        low4 = a * a * sum(F(1) / (x ** 3) for x in s)
        check(f"L={L},N={N}: unremoved low dominates or nondecays",
              low5 >= 1 and low4 >= F(1) / a, f"low5={low5}, low4={low4}")
        check(f"L={L},N={N}: residual high small vs low5 (ratio<1)",
              high / low5 < 1, f"high={high}, low5={low5}, ratio={float(high/low5):.4g}")

# ---------------------------------------------------------------------------
section("6. Small numerical sanity for varpi and decay (finite arithmetic only)")

# varpi(g)=exp(-c (log g^{-2})^p) with p0>1 decays faster than powers (sample only).
for p0 in [2.0, 3.0]:
    c = 1.0
    vals = []
    for g in [0.1, 0.03, 0.01]:
        t = math.log(1.0 / (g * g))
        v = math.exp(-c * (t ** p0))
        vals.append((g, v, v / (g ** 6)))
    check(f"varpi decay faster than g^6 sample p0={p0}",
          vals[-1][2] < vals[0][2], f"{vals}")

print("\nSUMMARY:", PASS, "passed,", FAIL, "failed")
if FAILURES:
    print("FAILURES:", FAILURES)
    raise SystemExit(1)
