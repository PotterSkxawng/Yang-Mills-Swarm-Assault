#!/usr/bin/env python3
"""Pure-stdlib checks for earlier report (core-Lean flux-split / pinned-box)."""
import re
import sys
from fractions import Fraction
from decimal import Decimal, getcontext
from math import exp

getcontext().prec = 50

ROOT = __file__.rsplit("/", 1)[0] if "/" in __file__ else "."
FLUX = ROOT + "/FluxSplit.lean"
PINNED = ROOT + "/PinnedCore.lean"
AUDIT = ROOT + "/AxiomAudit.lean"

failures = []
def check(name, cond, detail=""):
    status = "PASS" if cond else "FAIL"
    print(f"[{status}] {name}" + (f" :: {detail}" if detail else ""))
    if not cond:
        failures.append(name)

def strip_comments_strings(src):
    # remove nested block comments /- ... -/ (Lean block comments nest), line comments, string literals
    out = []
    i, n, depth = 0, len(src), 0
    while i < n:
        if src.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth > 0:
            if src.startswith("-/", i):
                depth -= 1; i += 2
            else:
                i += 1
            continue
        if src.startswith("--", i):
            j = src.find("\n", i)
            if j < 0: break
            i = j + 1; continue
        if src[i] == '"':
            i += 1
            while i < n and src[i] != '"':
                if src[i] == '\\': i += 1
                i += 1
            i += 1; continue
        out.append(src[i]); i += 1
    return "".join(out)

forbidden = [r"\bsorry\b", r"\badmit\b", r"\baxiom\b", r"\bnative_decide\b",
             r"\bimplemented_by\b", r"\bextern\b", r"\bunsafe\b"]

print("== 1. Static hygiene of new core-Lean modules ==")
for path in (FLUX, PINNED):
    src = open(path).read()
    code = strip_comments_strings(src)
    for pat in forbidden:
        hits = re.findall(pat, code)
        check(f"no {pat} in code of {path.split('/')[-1]}", len(hits) == 0, f"hits={len(hits)}")
    # no Mathlib import
    check(f"imports only Init: {path.split('/')[-1]}",
          "import Init" in src and "import Mathlib" not in src)

required_flux = [
    "sum_moments", "twist_zero", "sum_twists", "avg_twist_eq_neutral_prob",
    "flux_split_total", "flux_split_defect", "box_le_iff_defect",
    "qratio_eq_eight_div_sum_twists", "total_eq_eight_neutral_div_sum_twists",
    "box_of_q_budget", "all_seven_twist_budget", "axial_deficit",
    "three_axial_twist_budget", "one_sub_twist_le_two_flux_div",
    "flux_div_total_le", "necessary_single_twist_bound",
    "necessary_single_twist_bound_delta", "two_twists_fail",
]
required_pinned = [
    "u_pow_eight_div_lt", "le_sideIndex", "sideIndex_lt_add_one",
    "exists_nat_mul_gt", "pinnedBound_of_bTun", "bPrimeAlong_of_pinned",
    "bTun_iff_pinned", "pinnedB_smithDefect", "bTun_smithDefect",
]
fsrc, psrc = open(FLUX).read(), open(PINNED).read()
for name in required_flux:
    check(f"declaration present: {name}", re.search(rf"\b(theorem|def)\s+{name}\b", fsrc) is not None)
for name in required_pinned:
    check(f"declaration present: {name}", re.search(rf"\b(theorem|def)\s+{name}\b", psrc) is not None)

print("\n== 2. Exact rational constants ==")
u = Fraction(32, 63)
margin = u**8 / 64
check("u^8/64 < 1/8192 (exact)", margin < Fraction(1, 8192),
      f"u^8/64 = {margin} = {float(margin):.10e} < 1/8192 = {float(Fraction(1,8192)):.10e}")
check("margin numerator/denominator match Lean-evaluated rational",
      margin == Fraction(17179869184, 248155780267521))
check("u^3/64 < 0.002712 (ratio-6 strict margin below x_crit* bound)",
      u**3 / 64 < Fraction(2712, 1000000),
      f"u^3/64 = {float(u**3/64):.10e}")

print("\n== 3. Character table and algebraic identities (exact Fraction) ==")
# chi(e,k)=(-1)^popcount(e&k), e,k in 0..7
bits = lambda n: bin(n).count("1")
chi = [[1 if bits(e & k) % 2 == 0 else -1 for k in range(8)] for e in range(8)]
orth = all(sum(chi[e][k] * chi[e2][k] for k in range(8)) == (8 if e == e2 else 0)
           for e in range(8) for e2 in range(8))
check("8x8 Walsh-Hadamard orthogonality H H^T = 8 I", orth)
check("chi(e,0)=1 and chi(0,k)=1 for all e,k",
      all(chi[e][0] == 1 and chi[0][k] == 1 for e in range(8) for k in range(8)))

# sample rational sector tuple
Z = [Fraction(101, 100), Fraction(1, 1000), Fraction(3, 2000), Fraction(1, 5000),
     Fraction(2, 1000), Fraction(1, 10000), Fraction(1, 20000), Fraction(3, 10000)]
T = sum(Z)
Z0 = Z[0]
flux = T - Z0
q = flux / Z0
mom = [sum(Fraction(chi[e][k]) * Z[e] for e in range(8)) for k in range(8)]
tw = [mom[k] / T for k in range(8)]
check("sum_twists: sum_k r_k = 8 Z0 / T",
      sum(tw) == 8 * Z0 / T)
check("twist_zero: r_0 = 1", tw[0] == 1)
check("avg_twist: (1/8) sum r = Z0/T", Fraction(1, 8) * sum(tw) == Z0 / T)
check("q = 8 / (sum r) - 1", q == 8 / sum(tw) - 1)
check("flux split: T = (1+z)(1+q)", T == (1 + (Z0 - 1)) * (1 + q))
check("defect split: T = 1 + z + q + z q", T == 1 + (Z0 - 1) + q + (Z0 - 1) * q)
check("axial deficit identity",
      (1 - tw[1]) + (1 - tw[2]) + (1 - tw[4]) ==
      2 * (Z[1] + Z[2] + 2 * Z[3] + Z[4] + 2 * Z[5] + 2 * Z[6] + 3 * Z[7]) / T)

print("\n== 4. Theorem 2.1 thresholds (high-precision Decimal) ==")
delta = Decimal(exp(1 / 8192)) - 1
def r7_dec(A, d):
    return (Decimal(7) + 8 * A - d) / (Decimal(7) * (1 + d))
def r3_dec(A, d):
    return (Decimal(3) + d + 2 * A) / (Decimal(3) * (1 + d))
print(f"delta = exp(1/8192)-1 = {delta}")
for frac, label in [(Decimal(0), "0"), (Decimal(1)/4, "delta/4"), (Decimal(1)/2, "delta/2"),
                    (Decimal(3)/4, "3delta/4"), (Decimal(1), "delta")]:
    A = frac * delta
    r7v, r3v = r7_dec(A, delta), r3_dec(A, delta)
    qa = (delta - A) / (1 + A)
    print(f"  A={label:8s} q_allow={qa:.10e} r7={r7v:.10f} r3={r3v:.10f}")
check("delta = 1.220777633836878e-4 (10 digits match PRINCIPAL_FLUX)",
      abs(delta - Decimal("1.220777633836878e-4")) < Decimal("1e-18"))
check("r7(0) = 0.9998604996 and r3(0)=0.9999186248",
      abs(r7_dec(0, delta) - Decimal("0.9998604996")) < Decimal("1e-10") and
      abs(r3_dec(0, delta) - Decimal("0.9999186248")) < Decimal("1e-10"))
# exact rational identity at rational sample A, delta
for A, d in [(Fraction(0), Fraction(1, 10000)), (Fraction(1, 50000), Fraction(3, 10000)),
             (Fraction(7, 100000), Fraction(1, 1000))]:
    r7 = (7 + 8 * A - d) / (7 * (1 + d))
    r3 = (3 + d + 2 * A) / (3 * (1 + d))
    check(f"identity (1+7 r7)(1+d)=8(1+A) at A={A},d={d}",
          (1 + 7 * r7) * (1 + d) == 8 * (1 + A))
    check(f"identity (3 r3 -1)(1+d)=2(1+A) at A={A},d={d}",
          (3 * r3 - 1) * (1 + d) == 2 * (1 + A))

# all-seven boundary: equal flux weights on 7 sectors, z=A at threshold
for A, d in [(Fraction(0), Fraction(1, 10000)), (Fraction(3, 100000), Fraction(1, 25000))]:
    r7 = (7 + 8 * A - d) / (7 * (1 + d))
    # solve q_allow=(d-A)/(1+A); p0=1/(1+qallow), pe=(1-p0)/7
    p0 = 1 / (1 + (d - A) / (1 + A))
    pe = (1 - p0) / 7
    Zs = [1 + A] + [pe * (1 + A) / p0 * 1 for _ in range(7)]
    # normalize total = 1: scale all by 1/(1+A); wait Z0=1+A, flux=phi; total=1+d
    Zs = [Fraction(1 + A) / (1 + d)] + [(1 + A) * (1 - p0) / (1 + d) * pe / pe if pe else 0 for _ in range(7)]
    # simpler: p0 = Z0/T, T=1+d -> Z0=(1+A), flux = d-A, equal split
    Zs = [1 + A] + [(d - A) / 7 for _ in range(7)]
    Ts = sum(Zs)
    tws = [sum(Fraction(chi[e][k]) * Zs[e] for e in range(8)) / Ts for k in range(8)]
    check(f"sharp all-seven equality at A={A},d={d}: all r_k(k!=0)=r7",
          all(abs(tws[k] - r7) < Fraction(1, 10**15) for k in range(1, 8)))

# axial boundary: flux on k1,k2,k4 equal
for A, d in [(Fraction(0), Fraction(1, 10000)), (Fraction(3, 100000), Fraction(1, 25000))]:
    r3 = (3 + d + 2 * A) / (3 * (1 + d))
    Zs = [1 + A, (d - A) / 3, (d - A) / 3, 0, (d - A) / 3, 0, 0, 0]
    Ts = sum(Zs)
    tws = [sum(Fraction(chi[e][k]) * Zs[e] for e in range(8)) / Ts for k in range(8)]
    check(f"sharp axial equality at A={A},d={d}: r_k1=r_k2=r_k4=r3",
          all(abs(tws[k] - r3) < Fraction(1, 10**15) for k in (1, 2, 4)))

print("\n== 5. Two-twist obstruction family ==")
d = Fraction(1, 10)
Zc = [Fraction(1), 0, 0, 0, 2 * d, 0, 0, 0]
Tc = sum(Zc)
twc = [sum(Fraction(chi[e][k]) * Zc[e] for e in range(8)) / Tc for k in range(8)]
check("counterexample: Z0=1, r_k1=r_k2=1", twc[0] == 1 and twc[1] == 1 and twc[2] == 1)
check("counterexample: total=1+2d > 1+d", Tc == 1 + 2 * d and Tc > 1 + d)

print("\n== 6. Static audit of report Mathlib modules (cache unavailable) ==")
for name in ("report/FiniteSpectrum.lean", "report/PinnedBox.lean", "report/PrincipalLimit.lean"):
    path = "the working archive" + name
    try:
        src = open(path).read()
    except FileNotFoundError:
        check(f"report file exists: {name}", False)
        continue
    code = strip_comments_strings(src)
    bad = {p: len(re.findall(p, code)) for p in forbidden if re.findall(p, code)}
    check(f"report {name.split('/')[-1]} no forbidden code tokens", len(bad) == 0, str(bad))
    print(f"    declarations: {len(re.findall(r'^(theorem|lemma|def|structure) ', src, re.M))}")

print("\n== 7. Axiom audit file coverage ==")
audit_src = open(AUDIT).read()
for name in ("all_seven_twist_budget", "three_axial_twist_budget", "two_twists_fail",
             "bTun_iff_pinned", "pinnedB_smithDefect", "bTun_smithDefect", "u_pow_eight_div_lt"):
    check(f"axiom audit covers {name}", f"#print axioms YM.report.{name}" in audit_src)

print("\n== Summary ==")
if failures:
    print(f"FAILED {len(failures)} checks: {failures}")
    sys.exit(1)
print("ALL CHECKS PASSED")
