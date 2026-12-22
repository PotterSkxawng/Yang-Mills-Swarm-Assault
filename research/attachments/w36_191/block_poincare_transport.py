#!/usr/bin/env python3
"""earlier report B1 Breach-Direct: block Poincare / spectral-gap factorization
after LSI fails, and transport obstructions.

Pure Python 3 stdlib; deterministic; no file reads outside this script.

Sections
  A. Exact two-block maximal-correlation theorem and checks
     (correlated two-bit pair; correlated scalar Gaussian).
  B. Cube-form spectral dictionary:
     E'_{n'} = N * <f,(I-K_f)f>, N = |X'|/n'^4,
     C_P(E'_{n'}) = 1 / (N * (1 - lambda_max(K_f|_{L^2_0}))).
     Checks: product-Haar exact Fraction eigenvector (1D L=4, n'=2);
     exact Ising ring cube-Poincare table (L=6, n'=2).
  C. Transport obstructions on the two-bit correlated pair:
     T1 bounded (Pinsker upper + simplex-grid lower),
     T2 = +infinity (exact lower bound report^2 >= TV and entropy expansion),
     report kernel contraction / Dobrushin coefficient = rho = maximal correlation.
  D. vMF local-spectral-gap obstructions:
     conditional resampling kernel is rank one (C_P=1);
     vMF convolution multiplier gap 1-I2(B)/I1(B) ~ 1/(4 beta);
     tensorized inverse-gap loss n'^4/gap ~ 4 beta n'^4 along tuning;
     exact S^3 cap probabilities and heat-bath LSI divergence quotient;
     exact high-Casimir ratio D_W(chi_j)/E'_{n'} = 8j(j+1)/(1+2/n').
"""
import itertools
import math
from fractions import Fraction


def header(title):
    print("\n" + "=" * 78)
    print(title)
    print("=" * 78)


# ---------------------------------------------------------------------------
# A. Exact two-block theorem checks
# ---------------------------------------------------------------------------
def two_bit_pair(eps):
    """States (++ , +- , -+ , --) with P(equal)=1-eps, symmetric marginals."""
    return [(1 - eps) / 2, eps / 2, eps / 2, (1 - eps) / 2]


def two_bit_checks():
    header("A1. Two-bit correlated pair: max correlation, Poincare constants")
    # State index bits: bit 0 = X, bit 1 = Y, value +1/-1.
    # Use exact algebra: rho = P(equal)-P(diff) = 1-2*eps.
    print("eps        rho=1-2eps   C_P(E_X+E_Y)=1/(2eps)   C_P(RS)=1/eps   "
          "sum-check residual")
    for eps in [0.5, 0.2, 0.1, 0.01, 1e-3]:
        rho = 1.0 - 2.0 * eps
        cp_sum = 1.0 / (1.0 - rho)
        cp_rs = 2.0 / (1.0 - rho)
        # Direct quadratic-form check on f = x1 + x2: Var(f)/E_sum(f).
        # Var(x1+x2) = 2 + 2 rho = 4(1-eps).
        # E_X(f)=E Var(f|X) = E Var(x1+x2|X)=1-rho^2; same E_Y.
        var_f = 2.0 + 2.0 * rho
        e_one = 1.0 - rho * rho
        ratio = var_f / (2.0 * e_one)
        resid = abs(ratio - cp_sum)
        print(f"{eps:<10g} {rho:<12.6g} {cp_sum:<28.8g} {cp_rs:<15.8g} {resid:.2e}")
        assert resid < 1e-12

    print("\nExact Fraction check at eps=1/10 on the 4-state space")
    eps = Fraction(1, 10)
    mu = [Fraction(1 - eps, 2), eps / 2, eps / 2, Fraction(1 - eps, 2)]
    # Conditional mean E[x1 | x2]: +rho*x2, with rho=4/5.
    rho = 1 - 2 * eps
    # Verify E[x1 | x2=+1] = (mu(++) - mu(-+)) / (mu(++)+mu(-+)).
    num = mu[0] - mu[2]
    den = mu[0] + mu[2]
    assert num / den == rho
    print(f"  P(equal)=9/10, rho=4/5; E[x1|x2=+1]={num/den}; "
          f"1/(1-rho)=5=1/(2eps) exactly.")
    assert 1 / (1 - rho) == Fraction(5)
    # For f=x1+x2: Var=4(1-eps)=18/5, E_sum=2(1-rho^2)=18/25, ratio=5.
    var_f = 2 + 2 * rho
    e_sum = 2 * (1 - rho * rho)
    assert var_f / e_sum == Fraction(5)
    print("  f=x1+x2: Var(f)/E_sum(f) = 5 = 1/(2eps).")


def gaussian_checks():
    header("A2. Correlated scalar Gaussian: linear-chaos saturation of thm")
    print("rho      Var(x+y)/E_sum(x+y)   predicted 1/(1-rho)   residual")
    for rho in [0.0, 0.5, 0.9, 0.99]:
        # x,y standard normal corr rho.
        # f=x+y: Var=2+2rho; E[Var(f|x)] = E[(y-rho x)^2]=1-rho^2;
        # E[Var(f|y)] same; E_sum = 2(1-rho^2).
        ratio = (2 + 2 * rho) / (2 * (1 - rho * rho))
        pred = 1 / (1 - rho)
        assert abs(ratio - pred) < 1e-12
        print(f"{rho:<8.2f} {ratio:<23.10f} {pred:<20.10f} {abs(ratio-pred):.1e}")


# ---------------------------------------------------------------------------
# B. Cube form spectral dictionary + Ising ring
# ---------------------------------------------------------------------------
def product_haar_exact_check():
    header("B1. Product Haar cube form: exact eigenvector and C_P=1 check")
    # 1D cycle L=4 of iid uniform +-1 variables, cube length n'=2.
    # K_f = (1/4) sum_x P_x, P_x = conditional expectation on outside of cube x.
    # For single-site f(s)=s_0, P_x f = f for cubes not containing 0
    # (2 of 4 cubes) and 0 for cubes containing 0 (2 of 4 cubes).
    # Hence K_f f = (1/2) f exactly.  N = |X'|/n'^d = 4/2 = 2.
    # E'_2(f) = N * <f,(I-K_f)f> = 2 * (1 - 1/2) * E[f^2] = E[f^2].
    # Var(f)=E[f^2], so Var/E'=1.
    L, n = 4, 2
    states = list(itertools.product([1, -1], repeat=L))
    f = {s: Fraction(s[0]) for s in states}
    # Compute E'_2(f) directly as (1/n) sum_x E Var(f | exterior cube x).
    total = Fraction(0)
    for x in range(L):
        cube = [(x + t) % L for t in range(n)]
        outside = [i for i in range(L) if i not in cube]
        # group states by exterior assignment
        groups = {}
        for s in states:
            key = tuple(s[i] for i in outside)
            groups.setdefault(key, []).append(s)
        for inds in groups.values():
            mean = sum(f[s] for s in inds) / len(inds)
            var_cond = sum((f[s] - mean) ** 2 for s in inds) / len(inds)
            total += var_cond / len(groups)
    Eprime = total / n  # average factor 1/n' (d=1)
    Var = Fraction(1)
    assert Eprime == Var
    print(f"  L=4,d=1,n'=2 product bits: exact E'_2(s_0)={Eprime}, Var={Var}, "
          f"ratio=1.")
    print("  K_f(s_0)=1/2*s_0, lambda_max(K_f|_0)=1/2, N=2, "
          "C_P=1/[2*(1-1/2)]=1.")
    # General product-Haar eigenstructure: single-site ANOVA mode has
    # K_f eigenvalue 1 - n'^d/|X'| = 1 - 1/N, giving C_P = 1.
    print("  General product-Haar: single-site ANOVA mode has "
          "1-lambda_max = n'^d/|X'| = 1/N, hence C_P(E'_{n'})=1.")


def ising_ring_cube_cp(L, K, n=2, itmax=400, tol=1e-9):
    """Exact cube-form Poincare constant on the periodic 1D Ising ring.

    E'_{n'}(f) = (1/n) sum_x E Var(f | sites outside cube x), d=1.
    K_f = (1/L) sum_x P_x; E' = (L/n) <f,(I-K_f)f>.
    C_P = 1 / ((L/n)(1-lambda_max(K_f|L^2_0))).
    """
    S = list(itertools.product([1, -1], repeat=L))
    N = len(S)
    lw = [K * sum(s[i] * s[(i + 1) % L] for i in range(L)) for s in S]
    m = max(lw)
    w = [math.exp(x - m) for x in lw]
    Z = sum(w)
    mu = [x / Z for x in w]

    # Precompute conditional-expectation groups for every cube translate.
    wg = []
    for start in range(L):
        ext = [(start + n + t) % L for t in range(L - n)]
        groups = {}
        for i, s in enumerate(S):
            groups.setdefault(tuple(s[j] for j in ext), []).append(i)
        wg.append([(inds, sum(mu[i] for i in inds))
                   for inds in groups.values()])

    def Kf(f):
        out = [0.0] * N
        for gx in wg:
            for inds, den in gx:
                num = 0.0
                for i in inds:
                    num += mu[i] * f[i]
                val = num / den
                for i in inds:
                    out[i] += val
        inv = 1.0 / L
        gm = sum(mu[i] * out[i] for i in range(N)) * inv
        for i in range(N):
            out[i] = out[i] * inv - gm
        return out

    f = [math.sin(0.7 * (i + 1)) + 0.3 * math.cos(1.3 * i) for i in range(N)]
    mean = sum(mu[i] * f[i] for i in range(N))
    f = [x - mean for x in f]
    lam = 0.0
    it_used = itmax
    for it in range(itmax):
        g = Kf(f)
        nrm = math.sqrt(sum(mu[i] * g[i] * g[i] for i in range(N)))
        f = [x / nrm for x in g]
        Kg = Kf(f)
        new = sum(mu[i] * f[i] * Kg[i] for i in range(N))
        if abs(new - lam) < tol:
            lam = new
            it_used = it + 1
            break
        lam = new
    resid = math.sqrt(sum(mu[i] * (Kg[i] - lam * f[i]) ** 2 for i in range(N)))
    Nc = L / n
    cp = 1.0 / (Nc * (1.0 - lam))
    return lam, cp, it_used, resid


def ising_checks():
    header("B2. Ising ring L=6, n'=2: cube-layer Poincare constant vs K")
    print("K       lambda_max(K_f)   C_P(E'_2)     iters  eig-residual")
    for K in [0.0, 0.2, 0.5, 1.0]:
        lam, cp, it, resid = ising_ring_cube_cp(6, K, 2)
        print(f"{K:<8.3f} {lam:<17.10f} {cp:<14.8f} {it:<6d} {resid:.2e}")
        if K == 0.0:
            assert abs(cp - 1.0) < 1e-7
    print("  All single-site conditional laws on the ring are Bernoulli point")
    print("  conditions/spin-flip kernels with trivial local C_P=1; the global")
    print("  cube-layer C_P grows already at strong coupling K=1 (toy, not Wilson).")


# ---------------------------------------------------------------------------
# C. Transport obstructions on the correlated two-bit pair
# ---------------------------------------------------------------------------
def t1_grid_lower(eps, step=16):
    mu = two_bit_pair(eps)
    best = 0.0
    best_nu = None
    for a in range(step + 1):
        for b in range(step + 1 - a):
            for c in range(step + 1 - a - b):
                d = step - a - b - c
                nu = [a / step, b / step, c / step, d / step]
                tv = 0.5 * sum(abs(x - y) for x, y in zip(nu, mu))
                ent = sum(x * math.log(x / y)
                          for x, y in zip(nu, mu) if x > 0)
                if ent > 1e-15:
                    r = tv * tv / ent
                    if r > best:
                        best = r
                        best_nu = nu
    return best, best_nu


def ent_perturbed(mu, j, delta):
    """Exact Ent(nu|mu) for nu=(1-delta)mu+delta*e_j."""
    ent = 0.0
    for i, m in enumerate(mu):
        nu = (1 - delta) * m + (delta if i == j else 0.0)
        if nu > 0:
            ent += nu * math.log(nu / m)
    return ent


def transport_checks():
    header("C1. T1 constant on two-bit pair stays bounded (<=1/2 Pinsker)")
    print("eps      T1 grid lower   T1 upper (Pinsker)   C_P(E_sum)=1/(2eps)")
    for eps in [0.5, 0.2, 0.1, 0.01]:
        low, _ = t1_grid_lower(eps, 16)
        print(f"{eps:<8g} {low:<16.8f} 0.5                  {1/(2*eps):.6g}")
        assert low <= 0.5 + 1e-9 and low > 0.4
    print("  report=TV on the 0/1 Hamming metric; Pinsker TV^2 <= Ent/2 gives")
    print("  T1<=1/2 uniformly, while C_P(E_X+E_Y)=1/(2eps) -> infinity.")

    header("C2. T2 is infinite on the atomic pair: report^2 >= TV, Ent ~ delta^2")
    print("eps      delta        TV             Ent(nu|mu)      TV/Ent  "
          "(<= report^2/Ent)")
    for eps in [0.2, 0.1, 0.01]:
        mu = two_bit_pair(eps)
        x = mu[1]
        for fac in [1e-2, 1e-3]:
            delta = x * fac
            tv = delta * (1 - x)
            ent = ent_perturbed(mu, 1, delta)
            ratio = tv / ent
            print(f"{eps:<8g} {delta:<12.3e} {tv:<14.3e} {ent:<15.3e} "
                  f"{ratio:.6g}")
            assert ratio > 100.0 * (1 if fac == 1e-2 else 10)

    header("C3. Cross-exterior report/TV defect of block conditional laws")
    print("  (TV between the laws of X given Y=+1 and Y=-1; on this")
    print("   finite space report=TV.  Not the full-space Dobrushin coeff=1.)")
    print("eps      TV(cross-exterior)=rho   1-1/C_P(E_sum)")
    for eps in [0.5, 0.2, 0.1, 0.01]:
        mu = two_bit_pair(eps)
        # Conditional laws of X given Y=+1 and given Y=-1:
        p_plus = [mu[0] / (mu[0] + mu[1]), mu[1] / (mu[0] + mu[1])]  # X=+,- given Y=+
        p_minus = [mu[2] / (mu[2] + mu[3]), mu[3] / (mu[2] + mu[3])]
        tv = 0.5 * sum(abs(a - b) for a, b in zip(p_plus, p_minus))
        rho = 1 - 2 * eps
        assert abs(tv - rho) < 1e-15
        cp = 1.0 / (1.0 - rho)
        print(f"{eps:<8g} {tv:<24.8f} {1 - 1.0 / cp:.8f}")


# ---------------------------------------------------------------------------
# D. vMF and heat-bath obstructions
# ---------------------------------------------------------------------------
def bessel_I(n, x):
    """Modified Bessel I_n(x) by Taylor series (float, stable for x<=160)."""
    if x == 0.0:
        return 1.0 if n == 0 else 0.0
    term = (x / 2.0) ** n / math.factorial(n)
    s = term
    k = 0
    while True:
        k += 1
        term *= (x / 2.0) ** 2 / (k * (k + n))
        s += term
        if term <= 1e-17 * s:
            break
    return s


def vmf_checks():
    header("D1. vMF convolution-multiplier gap and tensorized loss")
    print("beta    B=6beta   gap=1-I2(B)/I1(B)   4*beta*gap   "
          "n'^4/gap at n'=2^k (k=0,4,8)")
    for beta in [0.5, 1.0, 2.0, 5.0, 10.0, 20.0]:
        B = 6.0 * beta
        gap = 1.0 - bessel_I(2, B) / bessel_I(1, B)
        vals = [1.0 / gap, 256.0 / gap, 65536.0 / gap]
        print(f"{beta:<7.1f} {B:<9.1f} {gap:<21.10f} {4*beta*gap:<12.6f} "
              f"{vals[0]:.3e}, {vals[1]:.3e}, {vals[2]:.3e}")
        assert abs(4 * beta * gap - 1.0) < 0.16

    # Along tuning beta_k=k+2, n'_k=2^k n_0 (n_0=1) -> n'^4/gap ~ 4 beta n'^4.
    print("\nTuning table beta_k=k+2, n'_k=2^k:")
    print("k     beta_k   n'_k       n'^4/gap")
    for k in [4, 8, 12, 16]:
        beta = k + 2.0
        np_ = 2 ** k
        B = 6 * beta
        gap = 1.0 - bessel_I(2, B) / bessel_I(1, B)
        print(f"{k:<5d} {beta:<8.1f} {np_:<10d} {np_**4/gap:.4e}")

    header("D2. S^3 cap probabilities: C_P(hb)=1 but C_LSI(hb)=+infinity")
    print("r       p=sigma(A_r)     log(1/p)/(1-p)")
    for r in [1.0, 0.2, 0.1, 0.01]:
        p = (r - math.sin(r) * math.cos(r)) / math.pi
        q = math.log(1.0 / p) / (1.0 - p)
        print(f"{r:<7.2f} {p:<17.6e} {q:.6f}")

    header("D3. High-Casimir obstruction D_W(chi_j)/E'_{n'} at product Haar")
    # Brute force count of cube base points in Z^4 meeting at least one of the
    # three plaquette base points (0,0,0,0),(1,0,0,0),(0,1,0,0).
    def count_cubes(n):
        B = [(0, 0, 0, 0), (1, 0, 0, 0), (0, 1, 0, 0)]
        cnt = 0
        ranges = [range(-n + 1, 2) for _ in range(4)]
        for y in itertools.product(*ranges):
            for b in B:
                if all(y[i] <= b[i] <= y[i] + n - 1 for i in range(4)):
                    cnt += 1
                    break
        return cnt

    for n in [2, 3, 4]:
        cnt = count_cubes(n)
        formula = n ** 4 + 2 * n ** 3
        assert cnt == formula, (n, cnt, formula)
        print(f"  n'={n}: brute cube-overlap count={cnt} = n'^4+2n'^3; "
              f"E'={Fraction(cnt, n**4)}")
    print("\nn'=2 high-Casimir ratios 8j(j+1)/(1+2/n'):")
    Eprime = Fraction(2, 1)  # 1+2/2=2
    for j in [Fraction(1, 2), Fraction(1), Fraction(3, 2), Fraction(2),
              Fraction(5), Fraction(10)]:
        ratio = 8 * j * (j + 1) / Eprime
        print(f"  j={str(j):<5} D_W={str(8*j*(j+1)):<8} ratio={ratio} "
              f"({float(ratio):.4f})")


def main():
    two_bit_checks()
    gaussian_checks()
    product_haar_exact_check()
    ising_checks()
    transport_checks()
    vmf_checks()
    print("\nAll checks completed.")


if __name__ == "__main__":
    main()
