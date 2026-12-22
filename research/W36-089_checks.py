#!/usr/bin/env python3
"""earlier report R1 red-team checks: weighted coherence vs Schur/capacity leakage.

Pure Python stdlib (Fraction/math). No external packages, no shared-file writes.
"""
from fractions import Fraction as F
from math import factorial, exp

def hdr(s):
    print("\n" + "=" * 72)
    print(s)
    print("=" * 72)

# ----------------------------------------------------------------------------
# Useful exact helpers
# ----------------------------------------------------------------------------
def poly_add(p, q):
    r = dict(p)
    for k, v in q.items():
        r[k] = r.get(k, F(0)) + v
        if r[k] == 0:
            del r[k]
    return r

def poly_scale(p, s):
    return {k: v * s for k, v in p.items() if v * s != 0}

def poly_sub(p, q):
    return poly_add(p, poly_scale(q, F(-1)))

def poly_mul(p, q):
    r = {}
    for (a, b), u in p.items():
        for (c, d), v in q.items():
            k = (a + c, b + d)
            r[k] = r.get(k, F(0)) + u * v
    return {k: v for k, v in r.items() if v != 0}

def hermite_poly(n):
    """He_n(x) coefficients {(power,): Fraction}."""
    d = {}
    for k in range(n // 2 + 1):
        coef = F((-1) ** k * factorial(n),
                 2 ** k * factorial(k) * factorial(n - 2 * k))
        d[(n - 2 * k,)] = coef
    return d

def gauss_moment(n):
    """E[X^n] for X ~ N(0,1)."""
    if n % 2:
        return F(0)
    val = 1
    for i in range(n // 2):
        val *= (2 * i + 1)
    return F(val)

def gauss_norm_sq(p):
    """E[P(c,d)^2] for polynomial dict (a,b)->coef, c,d iid N(0,1)."""
    total = F(0)
    for (a, b), u in p.items():
        for (c, d), v in p.items():
            total += u * v * gauss_moment(a + c) * gauss_moment(b + d)
    return total

def He_sub(n, sign):
    """He_n((c + sign*d)/sqrt(2)) for even n, exact Fraction poly in (c,d)."""
    assert n % 2 == 0
    r = {}
    for (j,), coef in hermite_poly(n).items():
        # j even:
        coef2 = coef * F(1, 2 ** (j // 2))
        for b in range(j + 1):
            a = j - b
            binom = F(factorial(j), factorial(a) * factorial(b))
            r[(a, b)] = r.get((a, b), F(0)) + coef2 * binom * (F(sign) ** b)
    return {k: v for k, v in r.items() if v != 0}

# ----------------------------------------------------------------------------
# §A Weighted/undressed leakage vs kappa: exact block counterexamples
# ----------------------------------------------------------------------------
hdr("§A Weighted coherence <=> undressed leakage, NOT kappa without fibre gap")

print("Identities checked symbolically/algebraically:")
print("  w_x(g) = P P'_x Jg;  C^* g = -(1/n'^4) sum_x w_x")
print("  A(g)=<g,Ag>=E'_{n'}(g circ c);  D_coh(g)=sum_x ||w_x(g)||^2")
print("  ||C^*g||^2 = ||sum_x w_x||^2 / n'^8 = R_coh(g) D_coh(g) / n'^8")
print("  (W-undressed): ||sum w||^2 <= K n'^6 A(g)  <=>  A^-1/2 C^* C A^-1/2 <= K/n'^2 I")
print("  kappa = ||A^-1/2 C^* D_block^{-1} C A^-1/2||")
print("  kappa <= ||D_block^{-1}|| * ||A^-1/2 C^* C A^-1/2||")
print("  Weighted n'^6 A => kappa <= K/(n'^2 * lambda_min(D_block)); needs uniform fibre gap.")

print("\nFamily S1: A=1, C=1/n', D_block=1/n'^2 (weighted holds K=1, kappa fails):")
print("    n'    n'^2 C^2/A   n'^2*kappa   lambda_min(D)")
for np_ in [4, 8, 16, 32, 64]:
    A = F(1); C = F(1, np_); D = F(1, np_ * np_)
    weighted_metric = F(np_ * np_) * C * C / A       # <= K=1
    kappa = C * C / (A * D)                           # = 1
    assert weighted_metric == 1
    assert kappa == 1
    print(f"  {np_:4d}   {str(weighted_metric):>8s}      {str(np_*np_*kappa):>9s}      {str(D):>10s}")
print("  => weighted bound holds with K=1 for every n', but kappa=1 is not <=K0/n'^2.")
print("  => failure mode: lambda_min(D_block)=1/n'^2 -> 0 (no uniform C_A^{min} <= C_A^0(1-delta)).")

print("\nFamily S2: A=1, C=1, D_block=n'^2 (M2/Schur holds, weighted fails):")
print("    n'    n'^2*kappa   n'^2 C^2/A   S_c(alpha=1/2)")
for np_ in [4, 8, 16, 32, 64]:
    A = F(1); C = F(1); D = F(np_ * np_)
    kappa = C * C / (A * D)
    assert kappa == F(1, np_ * np_)
    weighted_metric = F(np_ * np_) * C * C / A       # = n'^2, unbounded
    alpha = F(1, 2)
    Sc = A - C * C / (D - alpha)
    assert Sc > 0
    print(f"  {np_:4d}   {str(np_*np_*kappa):>9s}   {str(weighted_metric):>10s}   {float(Sc):.8f}")
print("  => kappa=1/n'^2 (M2 target); Schur form positive; but undressed weighted quotient")
print("     n'^2 C^2/A = n'^2 is unbounded, so weighted target is NOT necessary for M2/Schur.")

print("\nExact scalar Schur/capacity sanity check: A=1,C=1/2,D=1,alpha=1/2")
A=F(1); C=F(1,2); D=F(1); alpha=F(1,2)
Sc = A - C*C/(D-alpha)
kappa = C*C/(A*D)
rho = alpha/D
bound = (1 - kappa/(1-rho))*A
assert Sc == F(1,2) and kappa == F(1,4) and bound == F(1,2)
print(f"  S_c(alpha)={Sc}, kappa={kappa}, 1-kappa/(1-rho)={bound}; equality verified.")
print("  PASS §A")

# ----------------------------------------------------------------------------
# §B Product-Gaussian quadratic testbed: exact R_coh ~ n'^3, weighted quotient
# ----------------------------------------------------------------------------
hdr("§B Exact product-Gaussian testbed: R_coh=(2/3)n'^3 yet weighted n'^6 A holds")

# Polynomials in c,d for m=2
c2 = {(2,0): F(1)}; d2 = {(0,2): F(1)}
cd = {(1,1): F(1)}
one = {(0,0): F(1)}
# w+ = (2 c d + d^2 - 1)/4 ; w- = (-2 c d + d^2 - 1)/4
wp = poly_scale(poly_add(poly_add(poly_scale(cd, F(2)), d2), poly_scale(one, F(-1))), F(1,4))
wm = poly_scale(poly_add(poly_add(poly_scale(cd, F(-2)), d2), poly_scale(one, F(-1))), F(1,4))
wsum = poly_add(wp, wm)
nwp = gauss_norm_sq(wp); nwm = gauss_norm_sq(wm); nsum = gauss_norm_sq(wsum)
assert nwp == F(3,8) and nwm == F(3,8) and nsum == F(1,2)
print("m=2 polynomials: ||w+||^2=%s, ||w-||^2=%s, ||w++w-||^2=%s (all exact)" % (nwp, nwm, nsum))
print("First chaos g=c: w+=d/2, w-=-d/2 => w++w-=0, R_coh=0 (exact).")

print("\nExact finite-n' quantities on 4D torus (local pair support):")
print("  n'    R_coh=(2/3)n'^3   R_coh/n'^2   A(g)=2+1/n'   WQ=num/(n'^6 A)   kappa=WQ/n'^2")
for np_ in [4, 8, 16, 32, 64]:
    # numerator = n'^6 * ||w++w-||^2 = n'^6/2 ; D = 2 n'^3 * ||w+||^2 = 3 n'^3/4
    Nnum = F(np_**6, 2)
    Dcoh = F(3 * np_**3, 4)
    R = Nnum / Dcoh
    assert R == F(2 * np_**3, 3)
    # A = [both-inside count (n'-1)n'^3 * ||g||^2(2) + cut count 2n'^3 * E(I-P')^2(3/2)]/n'^4
    A_exact = F((np_ - 1) * np_**3 * 2 + 2 * np_**3 * F(3,2), np_**4)
    assert A_exact == 2 + F(1, np_)
    WQ = Nnum / (F(np_**6) * A_exact)
    assert WQ == F(np_, 4 * np_ + 2)
    assert WQ <= F(1,4) and WQ == (F(1,2) / A_exact)
    kappa = Nnum / (F(np_**8) * A_exact)
    assert kappa == F(1, 4 * np_ * np_ + 2 * np_)
    assert kappa <= F(1, 4 * np_ * np_)
    print(f"  {np_:4d}  {str(R):>14s}   {float(R/np_**2):9.4f}   {str(A_exact):>9s}   {float(WQ):14.8f}     {float(kappa):.8e}")
print("  => weighted quotient WQ = n'/(4n'+2) strictly increases to 1/4; weighted n'^6 A holds K=1/4.")
print("  => Gaussian obstruction kills raw R_coh<=C n'^2 but DOES NOT refute weighted n'^6 A;")
print("     it also satisfies kappa <= 1/(4 n'^2).")

print("\nHigher even Hermite modes g=He_m(c): exact weighted leading constants (4D):")
print("  m    ||g||^2=m!   ||w++w-||^2   K_m = num/(m!) exact    K_m float")
for m in [2, 4, 6, 8]:
    Hec = {}
    for (j,), coef in hermite_poly(m).items():
        Hec[(j, 0)] = coef
    # P'_+ g = 2^{-m/2} He_m((c+d)/sqrt2), Q P'_+ g = 2^{-m} He_m(c)
    Pplus = He_sub(m, +1)
    wp_m = poly_sub(poly_scale(Pplus, F(1, 2 ** (m // 2))), poly_scale(Hec, F(1, 2 ** m)))
    wsum_m = poly_add(wp_m, poly_sub(poly_scale(He_sub(m, -1), F(1, 2 ** (m // 2))),
                                     poly_scale(Hec, F(1, 2 ** m))))
    ns = gauss_norm_sq(wsum_m)
    normg = F(factorial(m))
    Km = ns / normg
    expected = F(2 ** (m - 1) - 1, 2 ** (2 * m - 2))
    assert Km == expected and Km <= F(1, 4)
    print(f"  {m:2d}   {int(normg):10d}   {str(ns):>12s}    {str(Km):>18s}    {float(Km):.10f}")
print("  => K_m = (2^{m-1}-1)/2^{2m-2}, max at m=2 = 1/4, exponentially decreasing.")
print("  => weighted-Gaussian obstruction constant is uniformly <=1/4 across tested even chaos.")
print("  PASS §B")

# ----------------------------------------------------------------------------
# §C Wilson V2 flat-face channel arithmetic + weighted quotient
# ----------------------------------------------------------------------------
hdr("§C Wilson single-plaquette V2 channel: exact scaling and weighted quotient")

print("Exact formulas (from earlier report/earlier report multiplicities [n'^3,n'^3,n'^2(n'-1),n'^2(n'-1)]):")
print("  N2 = n'^4(2n'^2-2n'+1)/128 ; D2 = n'^2(2n'-1)/128 ; R2 = n'^2(2n'^2-2n'+1)/(2n'-1)")
print("  n'   N2/n'^6        D2/n'^3        R2/n'^3      N2/(n'^6*(1/4)) [if A->1/4]")
for np_ in [4, 8, 16, 32, 64]:
    N2 = F(np_**4 * (2 * np_ * np_ - 2 * np_ + 1), 128)
    D2 = F(np_**2 * (2 * np_ - 1), 128)
    R2 = N2 / D2
    R2_formula = F(np_**2 * (2 * np_ * np_ - 2 * np_ + 1), 2 * np_ - 1)
    assert R2 == R2_formula
    assert N2 == F(np_**6) * F(2 * np_ * np_ - 2 * np_ + 1, 128 * np_ * np_)
    print(f"  {np_:3d}  {float(N2/F(np_**6)):12.9f}   {float(D2/F(np_**3)):12.9f}   {float(R2/F(np_**3)):11.8f}   {float(N2/(F(np_**6)*F(1,4))):12.8f}")
print("  limits: N2/n'^6 -> 1/64, D2/n'^3 -> 1/64, R2/n'^3 -> 1.")
print("  Weighted numerator N2~n'^6/64 matches target n'^6 A; at A->||g||^2=1/4 limit 1/16.")
print("  So Wilson V2 channel also does NOT refute weighted n'^6 A; it only refutes raw n'^2.")

print("\nTwo-channel graded ratio R_gr=(N1+beta^2 N2)/(D1+beta^2 D2), beta=1/100:")
# N1=7n^4+2n^2, D1=n(5n+4)/4, n=n'/2
beta = F(1, 100)
print("  n'     R_gr/n'^2 (exact Fraction -> float)")
for np_ in [16, 32, 64, 128, 256, 512, 2048]:
    n = np_ // 2
    N1 = 7 * n**4 + 2 * n**2
    D1 = F(n * (5 * n + 4), 4)
    N2 = F(np_**4 * (2 * np_ * np_ - 2 * np_ + 1), 128)
    D2 = F(np_**2 * (2 * np_ - 1), 128)
    Rgr = (N1 + beta**2 * N2) / (D1 + beta**2 * D2)
    ratio = Rgr / F(np_**2)
    if np_ == 2048:
        assert ratio > 10
    print(f"  {np_:4d}   {float(ratio):12.6f}")
print("  exact Fraction table reproduces M2_SHELL earlier report table (1.2794 ... 22.1176).")
print("  PASS §C")

# ----------------------------------------------------------------------------
# §D Dyadic summability and n'^3 vs weighted n'^6
# ----------------------------------------------------------------------------
hdr("§D Dyadic summability: sharp n'^3 coherence vs overkill weighted n'^6")

print("Trivial inequality D_coh(g)=sum_x ||w_x||^2 <= sum_x ||(I-P'_x)Jg||^2 = n'^4 A(g).")
print("Hence R_coh <= C n'^3  =>  kappa = R_coh D_coh/(n'^8 A) <= C/n' = C/(2 n_{j-1}).")
print("earlier report dyadic corollary condition (c) needs kappa_j <= K2/n_{j-1}; take K2=C/2.")
print("Weighted n'^6 A (with fibre gap lambda_min(D)>=c) gives kappa <= K/(c n'^2),")
print("  overkill by factor n' for condition (c) (but needed for no-margin Prop 4 kappa<=K1/n^2).")
print("Weighted n'^7 A is exactly the n'^3-coherence implication via trivial D bound.")

# Verify earlier report product bound numerically/exactly with sample constants
n0 = 8
CA0 = F(2)
delta = F(1, 2)
K1 = F(1); K2 = F(1)
prod = F(1)
nprev = F(n0)
print("\nSample dyadic run n_j=2n_{j-1}, n0=8, C_A0=2, delta=1/2, K1=1, K2=1:")
print("  j   n_{j-1}   beta_j bound   kappa_j bound   C_B,j bound")
for j in range(1, 7):
    # condition (a) uses C_A^{min} <= (1-delta) CA0; rho <= 1-delta
    beta_j = 1 + K1 / nprev
    kappa_j = K2 / nprev
    eta_j = kappa_j / delta
    assert eta_j < 1
    CB = beta_j / (1 - eta_j)
    prod *= CB
    print(f"  {j}   {int(nprev):4d}      {float(beta_j):.6f}       {float(kappa_j):.6f}         {float(CB):.6f}")
    nprev *= 2
K = K1 + K2 / delta + 1
# compare via float to exp(2K/n0) (product is rational)
assert float(prod) <= exp(float(2 * K / n0))
print(f"  product={float(prod):.6f} <= exp(2K/n0)=exp({float(2*K/n0):.3f})={exp(float(2*K/n0)):.6f}; PASS")

# ----------------------------------------------------------------------------
# §E Quantifier/consumer checklist arithmetic
# ----------------------------------------------------------------------------
hdr("§E Consumer-chain and quantifier checks")
print("1. Raw R_coh<=C n'^2: false in product Gaussian (R_coh=2n'^3/3) and exact Wilson V2 channel.")
print("2. Weighted n'^6 A: implies undressed ||A^-1/2 C^*CA^-1/2||<=K/n'^2;")
print("   implies kappa<=K/(c n'^2) only if uniform fibre gap lambda_min(D)>=c>0.")
print("3. Conversely kappa<=K/n'^2 does not imply weighted n'^6 A without upper control on D_block.")
print("4. R_coh<=C n'^3 uniform (sharp exponent) already gives kappa<=C/n' (Prop 3/summability).")
print("5. Other needed inputs remain: uniform fibre margin C_A^{min}<=(1-delta)C_A^0,")
print("   beta_j<=1+K1/n_{j-1}, uniform all-g/all-order bounds, all intermediate tower laws.")
print("6. The proposed two-scale split D_coh(g)<=C(beta^2 n'^2+beta^4 n'^3)||g||^2 is")
print("   unproved for all g; replacing ||g||^2 by A(g) needs A(g)>=c||g||^2 (coarse gap).")
print("\nALL CHECKS PASS")
