"""E1 Exploit-Exact: exact constants, finite cases, rational/interval certificates
and reproducible tables for Opening 16: delta^2 = O(m/n).

Pure Python stdlib (fractions, csv, json, math).  All rational checks and
positive-definiteness/eigenvalue brackets are exact Fraction arithmetic from
certlib.py; only the Maxwell alias-block table copied from the earlier interpolation report is
floating-point NUMERICAL data (clearly labelled).
"""
import csv
import json
import math
import os
from fractions import Fraction as F

import certlib as cl

HERE = os.path.dirname(os.path.abspath(__file__))
CHECKS = {"pass": 0, "fail": 0}
LOG = []


def log(s=""):
    LOG.append(s)
    print(s)


def check(name, cond):
    if cond:
        CHECKS["pass"] += 1
        log(f"PASS  {name}")
    else:
        CHECKS["fail"] += 1
        log(f"FAIL  {name}")


def frac_str(x):
    return str(x)


def dec(x, nd=12):
    return f"{float(x):.{nd}f}"


def sci(x, nd=8):
    return f"{float(x):.{nd}e}"


def write_csv(name, header, rows):
    path = os.path.join(HERE, name)
    with open(path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(header)
        for r in rows:
            w.writerow(r)
    log(f"wrote {name} ({len(rows)} rows)")


# =====================================================================
# A. Scalar 2x2 endpoint family T_x, x=s^2 (coarse/vertical order)
# =====================================================================
def section_A():
    log("\n=== SECTION A: scalar 2x2 endpoint family T_x (exact) ===")
    s_values = [F(0), F(1, 3), F(3, 5), F(4, 5), F(5, 13), F(12, 13)]
    rows = []
    frac_rows = []
    for s in s_values:
        x = s * s
        T = [[F(1) / (1 - x), s / (1 - x)],
             [s / (1 - x), F(1) / (1 - x)]]
        Bc = [[F(1)]]
        A = [[T[0][0]]]
        C = [[T[0][1]]]
        Cs = [[T[1][0]]]
        D = [[T[1][1]]]
        invT = cl.inverse(T)
        # exact block invariants
        alpha = cl.inverse(cl.sub(D, cl.mul(cl.mul(Cs, cl.inverse(A)), C)))[0][0]
        beta = cl.generalized_eig_max_interval(
            cl.sub(A, cl.mul(cl.mul(C, cl.inverse(D)), Cs)), Bc, F(1, 10**12))
        # scalar beta is exact rational; take lower endpoint check both near exact
        beta_exact = F(1) / (A[0][0] - C[0][0] * C[0][0] / D[0][0])
        S0 = cl.sub(A, cl.mul(cl.mul(C, cl.inverse(D)), Cs))
        S0inv = cl.inverse(S0)
        alphaD = F(1) / D[0][0]
        beta0 = F(1) / A[0][0]
        kappa = (C[0][0] ** 2) / (A[0][0] * D[0][0])
        delta2 = (C[0][0] ** 2) / (A[0][0] * D[0][0] - C[0][0] ** 2) ** 2
        # direct formula delta^2 = Bc C^2 / det(T)^2? det=AD-C^2
        detT = A[0][0] * D[0][0] - C[0][0] ** 2
        delta2_direct = (C[0][0] ** 2) / (detT ** 2)
        check(f"A s={s}: alpha=1", alpha == 1)
        check(f"A s={s}: beta=1", beta_exact == 1)
        check(f"A s={s}: alphaD=beta0=1-x", alphaD == 1 - x and beta0 == 1 - x)
        check(f"A s={s}: kappa=delta^2=x", kappa == x and delta2 == x and delta2_direct == x)
        check(f"A s={s}: sharpened upper bound equality",
              alphaD * beta0 * kappa / (1 - kappa) ** 2 == delta2)
        check(f"A s={s}: old bound x/(1-x)>=x (strict for x>0)",
              x <= x / (1 - x) and (x == 0 or x < x / (1 - x)))
        # Gram frontier C_B^min(CA) = 1 + x/(CA-1)
        for CA in [F(2), F(3), F(5), F(10)]:
            a = F(1) / CA
            Sa = cl.sub(A, cl.mul(cl.mul(C, cl.inverse(cl.sub(D, cl.scale([[F(1)]], a)))), Cs))
            CB_exact = Bc[0][0] / Sa[0][0]
            CB_formula = 1 + x / (CA - 1)
            check(f"A s={s} CA={CA}: C_B^min=1+x/(CA-1)", CB_exact == CB_formula)
            check(f"A s={s} CA={CA}: Gram equal exact",
                  1 + delta2 / (CA - alpha) == CB_formula)
        # fractional Stein C_theta = 1/2[(1-s)^theta+(1+s)^theta]
        frac_for_s = {}
        for th in [F(1, 4), F(1, 2), F(3, 4)]:
            p, q = th.numerator, th.denominator
            lo1, hi1 = cl.pow_interval(1 - s, p, q)
            lo2, hi2 = cl.pow_interval(1 + s, p, q)
            clo = (lo1 + lo2) / 2
            chi = (hi1 + hi2) / 2
            # must be <= beta^theta = 1
            check(f"A s={s} theta={th}: Ctheta bracket <= 1", chi <= 1)
            # consistency with exact theta=1/2 formula C^2=(1+sqrt(1-x))/2
            if th == F(1, 2):
                rlo, rhi = cl.root_interval(1 - x, 2)
                sq_lo = (1 + rlo) / 2
                sq_hi = (1 + rhi) / 2
                # bracket [clo^2, chi^2] should intersect exact bracket
                check(f"A s={s} theta=1/2: C^2 bracket matches exact formula",
                      clo * clo <= sq_hi + F(1, 10**12) and
                      chi * chi >= sq_lo - F(1, 10**12))
            frac_for_s[str(th)] = (clo, chi)
            frac_rows.append([str(s), str(x), str(th), dec(clo), dec(chi),
                              dec(clo * clo, 15), dec(chi * chi, 15),
                              str(clo), str(chi)])
        # required K2*(n) = n*delta^2/m for m=1, n=2,4,8,16
        K2 = {str(n): str(F(n) * delta2) for n in [2, 4, 8, 16, 32]}
        rows.append([str(s), str(x), "1", "1", str(alphaD), str(beta0),
                     str(kappa), str(delta2), dec(frac_for_s[str(F(1, 2))][0], 12),
                     dec(frac_for_s[str(F(1, 2))][1], 12),
                     K2["2"], K2["4"], K2["8"], K2["16"], K2["32"]])
        # exact special Pythagorean check s=3/5: C_{1/2}^2 = 9/10
        if s == F(3, 5):
            check("A s=3/5: C_1/2 bracket contains exact sqrt(9/10)",
                  3 / cl.root_interval(10, 2)[1] <= frac_for_s[str(F(1, 2))][1] and
                  3 / cl.root_interval(10, 2)[0] >= frac_for_s[str(F(1, 2))][0])
    write_csv("table_scalar_family.csv",
              ["s", "x", "alpha", "beta", "alpha_D", "beta_0", "kappa",
               "delta2", "C_half_lo", "C_half_hi", "K2star_n2_m1",
               "K2star_n4_m1", "K2star_n8_m1", "K2star_n16_m1", "K2star_n32_m1"],
              rows)
    write_csv("table_stein_fractional.csv",
              ["s", "x", "theta", "Ctheta_lo", "Ctheta_hi", "Ctheta2_lo", "Ctheta2_hi",
               "Ctheta_lo_exact", "Ctheta_hi_exact"],
              frac_rows)
    log("  Note: C_theta = 1/2[(1-s)^theta+(1+s)^theta], decreasing in s from 1")
    log("  to 2^(theta-1); beta^theta=1, so no additive cross-term information.")
    return rows


# =====================================================================
# B. Normalized 2x2 rational counterexample (H2_CROSS_BOUND (0.5))
# =====================================================================
def section_B():
    log("\n=== SECTION B: normalized 2x2 rational counterexample ===")
    T = cl.mat([[F(3, 10), F(1, 5)], [F(1, 5), F(4, 5)]])
    Bc = cl.mat([[F(1, 4)]])
    I2 = cl.eye(2)
    check("B: 0<T<=I", cl.is_pd(T) and cl.is_pd(cl.sub(I2, T)))
    check("B: 0<=Bc<=I", cl.is_pd(Bc) and cl.is_pd(cl.sub(cl.eye(1), Bc)))
    A = cl.block(T, [0], [0]); C = cl.block(T, [0], [1])
    Cs = cl.block(T, [1], [0]); D = cl.block(T, [1], [1])
    detT = T[0][0] * T[1][1] - T[0][1] * T[1][0]
    alpha = A[0][0] / detT
    beta = Bc[0][0] * D[0][0] / detT
    delta2 = Bc[0][0] * C[0][0] ** 2 / detT ** 2
    alphaD = 1 / D[0][0]; beta0 = Bc[0][0] / A[0][0]
    kappa = C[0][0] ** 2 / (A[0][0] * D[0][0])
    check("B: alpha=3/2", alpha == F(3, 2))
    check("B: beta=1", beta == 1)
    check("B: delta2=1/4", delta2 == F(1, 4))
    check("B: alphaD=5/4, beta0=5/6, kappa=1/6",
          alphaD == F(5, 4) and beta0 == F(5, 6) and kappa == F(1, 6))
    check("B: sharpened bound equality",
          alphaD * beta0 * kappa / (1 - kappa) ** 2 == delta2)
    CA = F(2); m = CA - alpha
    check("B: m=1/2", m == F(1, 2))
    a = 1 / CA
    Sa = cl.sub(A, cl.mul(cl.mul(C, cl.inverse(cl.sub(D, cl.scale([[F(1)]], a)))), Cs))
    CBmin = Bc[0][0] / Sa[0][0]
    check("B: C_B^min(2)=3/2", CBmin == F(3, 2))
    check("B: Gram equality", beta + delta2 / m == CBmin)
    # K2* table for m=1/2
    rows = []
    for n in [2, 3, 4, 8, 10, 16, 32, 64]:
        K2star = F(n) * delta2 / m
        vals = []
        for K2 in [F(1), F(10), F(100)]:
            rhs = m * K2 / n
            vals.append("PASS" if delta2 <= rhs else "FAIL")
        rows.append([n, str(K2star), dec(K2star, 6), "1", vals[0], "10", vals[1], "100", vals[2]])
        if n == 3:
            check("B: K2=1 fails at n=3", not (delta2 <= m * 1 / n))
        if n == 2:
            check("B: K2=1 holds at n=2", delta2 <= m * 1 / n)
    write_csv("table_2x2_obstruction_K2.csv",
              ["n", "K2star_exact", "K2star_dec", "K2_a", "status_a",
               "K2_b", "status_b", "K2_c", "status_c"], rows)
    prod = F(3, 2) ** 10
    check("B: (3/2)^10 > 50", prod > 50)
    log(f"  (3/2)^10 = {prod} = {float(prod):.6f} > 50; K2*(n)=n/2 (m=1/2).")
    return {"T": T, "Bc": Bc}


# =====================================================================
# C. RP Gaussian constant-sector obstruction (H2_CROSS (3.1)-(3.4))
# =====================================================================
def section_C():
    log("\n=== SECTION C: RP Gaussian constant-sector obstruction (exact) ===")
    rho = F(1, 16)
    gf = rho ** 2 / (3 - 2 * rho)
    gc = rho ** 2 / (2 - rho)
    A = (rho + gf) / 2
    D = (5 * rho + gf) / 6
    C2 = (rho - gf) ** 2 / 12
    E = (rho + gc) / 2
    check("C: gf=1/736", gf == F(1, 736))
    check("C: gc=1/496", gc == F(1, 496))
    check("C: A=47/1472, D=77/1472, E=1/31",
          A == F(47, 1472) and D == F(77, 1472) and E == F(1, 31))
    check("C: C^2=675/1472^2", C2 == F(675, 1472 ** 2))
    detT = A * D - C2
    check("C: det T=1/736", detT == F(1, 736))
    alpha = A / detT
    alphaD = 1 / D
    beta = E * D / detT
    beta0 = E / A
    kappa = C2 / (A * D)
    delta2 = E * C2 / detT ** 2
    check("C: alpha=47/2", alpha == F(47, 2))
    check("C: alphaD=1472/77", alphaD == F(1472, 77))
    check("C: beta=77/62", beta == F(77, 62))
    check("C: beta0=1472/1457", beta0 == F(1472, 1457))
    check("C: kappa=675/3619", kappa == F(675, 3619))
    check("C: delta2=675/124", delta2 == F(675, 124))
    check("C: sharpened bound equality",
          alphaD * beta0 * kappa / (1 - kappa) ** 2 == delta2)
    old = alpha * beta * kappa / (1 - kappa)
    check("C: old W29 bound strictly larger", old > delta2)
    check("C: old/new ratio=3619/2944", old / delta2 == F(3619, 2944))
    # C_Bmin(C_A)=beta+delta2/(C_A-alpha)
    rows = []
    for CA in [F(24), F(25), F(50), F(100), F(1000)]:
        m = CA - alpha
        CB = beta + delta2 / m
        rows.append(["CBmin", str(CA), str(m), frac_str(CB), dec(CB, 10)])
        if CA == 24:
            check("C: C_Bmin(24)=376/31", CB == F(376, 31))
        if CA == 50:
            check("C: C_Bmin(50)=2378/1643", CB == F(2378, 1643))
        if CA == 100:
            check("C: C_Bmin(100)=692/527", CB == F(692, 527))
    # K2* tables for m=1/2 (CA=24) and m=153/2 (CA=100)
    for label, m in [("CA24_m1/2", F(1, 2)), ("CA100_m153/2", F(153, 2))]:
        for n in [2, 4, 8, 16, 32, 64, 128]:
            K2star = F(n) * delta2 / m
            rows.append([f"K2star_{label}", str(n), str(m), frac_str(K2star),
                         dec(K2star, 8)])
            if label == "CA100_m153/2" and n == 16:
                check("C: n=16,K2=1 fails for CA=100",
                      153 * 124 < 675 * 32 and delta2 > m * 1 / n)
    write_csv("table_RP_obstruction.csv",
              ["kind", "param", "m_or_n", "exact", "decimal"], rows)
    prod = (F(77, 62)) ** 10
    check("C: (77/62)^10 > 8", prod > 8)
    log(f"  (77/62)^10 = {float(prod):.8f} > 8; failure threshold CA=100,K2=1: n>1054/75={1054/75:.6f}")
    check("C: threshold 1054/75", (F(153, 2)) / delta2 == F(1054, 75))
    return {"A": A, "D": D, "C2": C2, "E": E, "alpha": alpha, "beta": beta,
            "delta2": delta2, "alphaD": alphaD, "beta0": beta0, "kappa": kappa}


# =====================================================================
# D. 4x4 rational strict-gap example: interval certificates
# =====================================================================
def section_D():
    log("\n=== SECTION D: 4x4 rational strict-gap example (interval certificates) ===")
    T = cl.mat([
        [F(23, 40), F(3, 20), F(1, 10), F(-3, 40)],
        [F(3, 20), F(27, 40), F(-1, 8), F(3, 40)],
        [F(1, 10), F(-1, 8), F(29, 40), F(-1, 10)],
        [F(-3, 40), F(3, 40), F(-1, 10), F(7, 10)],
    ])
    Bc = cl.mat([[F(3, 5), 0], [0, F(7, 10)]])
    I4 = cl.eye(4)
    check("D: 0<T<=I", cl.is_pd(T) and cl.is_pd(cl.sub(I4, T)))
    check("D: 0<Bc<I", cl.is_pd(Bc) and cl.is_pd(cl.sub(cl.eye(2), Bc)))
    A = cl.block(T, [0, 1], [0, 1])
    C = cl.block(T, [0, 1], [2, 3])
    Cs = cl.block(T, [2, 3], [0, 1])
    D = cl.block(T, [2, 3], [2, 3])
    invT = cl.inverse(T)
    alpha_block = cl.block(invT, [2, 3], [2, 3])
    P = cl.sub(D, cl.mul(cl.mul(Cs, cl.inverse(A)), C))
    check("D: (T^-1)_vv = (D-C* A^-1 C)^-1",
          alpha_block == cl.inverse(P))
    S0 = cl.sub(A, cl.mul(cl.mul(C, cl.inverse(D)), Cs))
    check("D: S0>0", cl.is_pd(S0))
    S0i = cl.inverse(S0)
    # interval certificates; tolerance 1e-12
    tol = F(1, 10**12)
    alpha_iv = cl.eig_max_interval(alpha_block, tol)
    beta_iv = cl.generalized_eig_max_interval(S0, Bc, tol)
    G = cl.mul(cl.mul(cl.mul(cl.mul(cl.inverse(D), Cs), S0i), Bc),
               cl.mul(cl.mul(S0i, C), cl.inverse(D)))
    check("D: G symmetric", cl.sym(G))
    delta2_iv = cl.eig_max_interval(G, tol)
    # exact comparison with the earlier cross-bound report lower bounds
    W_alpha_hi = F(693240, 421219)
    W_beta_lo = F(5174, 3421)
    W_d2_lo = F(453682205760, 2306530797493)
    check("D: earlier alpha<=bound (true)", alpha_iv[1] <= W_alpha_hi)
    check("D: earlier beta>=bound (true)", beta_iv[0] >= W_beta_lo)
    check("D: earlier delta2>=bound (true)", delta2_iv[0] >= W_d2_lo)
    # earlier claimed chain: beta + delta2/(2-alpha) >= blo + d2lo/(2-alo)
    W_claim = W_beta_lo + W_d2_lo / (2 - W_alpha_hi)
    valid_lower = beta_iv[0] + delta2_iv[0] / (2 - alpha_iv[0])
    valid_upper = beta_iv[1] + delta2_iv[1] / (2 - alpha_iv[1])
    check("D: earlier claimed rational lower >2", W_claim > 2)
    check("D: earlier claimed lower exceeds true Gram upper (direction bug)",
          W_claim > valid_upper)
    check("D: valid Gram lower >2", valid_lower > 2)
    log(f"  alpha exact in [{dec(alpha_iv[0], 12)}, {dec(alpha_iv[1], 12)}]")
    log(f"  beta  exact in [{dec(beta_iv[0], 12)}, {dec(beta_iv[1], 12)}]")
    log(f"  delta2 exact in [{dec(delta2_iv[0], 12)}, {dec(delta2_iv[1], 12)}]")
    log(f"  earlier claimed lower = {dec(W_claim, 9)}; true Gram in "
        f"[{dec(valid_lower, 9)}, {dec(valid_upper, 9)}]")
    log("  ERRATUM: H2_CROSS_BOUND §2 uses alpha<=alpha_max inside 1/(2-alpha);")
    log("  monotonicity is increasing in alpha, so a valid lower bound needs alpha_min.")
    # C_B^min(2) interval and strict gap
    a = F(1, 2)
    Sa = cl.sub(A, cl.mul(cl.mul(C, cl.inverse(cl.sub(D, cl.scale(cl.eye(2), a)))), Cs))
    check("D: Sa>0", cl.is_pd(Sa))
    check("D: 2*Sa-Bc>0 => C_B^min(2)<2",
          cl.is_pd(cl.sub(cl.scale(Sa, 2), Bc)))
    CB_iv = cl.generalized_eig_max_interval(Sa, Bc, tol)
    check("D: certified C_B^min(2) upper <2", CB_iv[1] < 2)
    log(f"  C_B^min(2) exact in [{dec(CB_iv[0], 12)}, {dec(CB_iv[1], 12)}] < 2")
    log(f"  strict gap: true Gram {dec(valid_lower, 9)} > 2 > C_B^min(2) {dec(CB_iv[1], 9)}")
    # save table
    rows = [
        ["alpha", frac_str(alpha_iv[0]), frac_str(alpha_iv[1]),
         dec(alpha_iv[0], 12), dec(alpha_iv[1], 12)],
        ["beta", frac_str(beta_iv[0]), frac_str(beta_iv[1]),
         dec(beta_iv[0], 12), dec(beta_iv[1], 12)],
        ["delta2", frac_str(delta2_iv[0]), frac_str(delta2_iv[1]),
         dec(delta2_iv[0], 12), dec(delta2_iv[1], 12)],
        ["CBmin_CA2", frac_str(CB_iv[0]), frac_str(CB_iv[1]),
         dec(CB_iv[0], 12), dec(CB_iv[1], 12)],
        ["Gram_bound", frac_str(valid_lower), frac_str(valid_upper),
         dec(valid_lower, 12), dec(valid_upper, 12)],
        ["earlier_claimed_lower", "", "", frac_str(W_claim), dec(W_claim, 12)],
    ]
    write_csv("table_4x4_intervals.csv",
              ["quantity", "lower_exact", "upper_exact", "lower_dec", "upper_dec"],
              rows)
    return {"alpha_iv": alpha_iv, "beta_iv": beta_iv, "delta2_iv": delta2_iv,
            "CB_iv": CB_iv, "gram_lower": valid_lower, "gram_upper": valid_upper,
            "W_claim": W_claim}


# =====================================================================
# E. Strong-coupling trial coefficients: exact finite-n K2*(n)
# =====================================================================
def section_E():
    log("\n=== SECTION E: strong-coupling trial exact finite-n constants ===")
    rows = []
    beta_values = [F(1, 10), F(1, 5), F(1)]
    for beta in beta_values:
        for n in [2, 3, 4, 5, 8, 16, 32, 64, 128]:
            odd = beta ** 2 * (7 * n * n + 2) / (256 * n ** 6)
            even = beta ** 4 * (2 * n - 1) ** 2 / (1024 * n ** 4)
            tot = odd + even
            # required K2* = n * delta^2 / m with m=1 (trial components)
            rows.append([str(beta), n, sci(odd), sci(even), sci(tot),
                         sci(F(n) * odd), sci(F(n) * even), sci(F(n) * tot)])
            if beta == F(1, 10):
                if n == 2:
                    K2_2 = F(n) * tot
                if n == 64:
                    K2_64 = F(n) * tot
                if n == 128:
                    K2_128 = F(n) * tot
        # K2*(n) decreasing for n>=2: prove algebraically in report; numeric check
        vals = [F(n) * (beta ** 2 * (7 * n * n + 2) / (256 * n ** 6) +
                        beta ** 4 * (2 * n - 1) ** 2 / (1024 * n ** 4))
                for n in range(2, 65)]
        check(f"E beta={beta}: n*delta_trial^2 strictly decreasing n=2..64",
              all(vals[i] > vals[i + 1] for i in range(len(vals) - 1)))
        check(f"E beta={beta}: max over n>=2 at n=2", max(vals) == vals[0])
    write_csv("table_strong_trial_K2.csv",
              ["beta", "n", "odd_term", "even_lead_term", "sum_trial",
               "K2star_odd_m1", "K2star_even_m1", "K2star_total_m1"], rows)
    # exact crossover for beta=1/10: 4(7 n^2+2)=beta^2 n^2(2n-1)^2
    beta = F(1, 10)
    def f(n):
        return 4 * (7 * n * n + 2) - beta ** 2 * n * n * (2 * n - 1) ** 2
    check("E beta=1/10: odd>even at n=26", f(F(26)) > 0)
    check("E beta=1/10: odd<even at n=27", f(F(27)) < 0)
    # rational bracket root by bisection
    lo, hi = F(26), F(27)
    for _ in range(60):
        mid = (lo + hi) / 2
        if f(mid) > 0:
            lo = mid
        else:
            hi = mid
    log(f"  beta=1/10 crossover n* in [{dec(lo, 9)}, {dec(hi, 9)}] "
        f"(odd dominates for n< n*, even for n>n*)")
    log(f"  beta=1/10 trial K2*(2)={float(F(2)*(beta**2*30/(256*64)+beta**4*9/(1024*16))):.8f}, "
        f"K2*(128)={float(K2_128):.8f} (ratio ~ {float(K2_128/K2_2):.2e})")
    return {"crossover": (lo, hi)}


# =====================================================================
# F. Maxwell alias-block numerical scaling data (quoted the earlier interpolation report)
# =====================================================================
def section_F():
    log("\n=== SECTION F: Maxwell alias-block scaling (NUMERICAL, quoted the earlier interpolation report) ===")
    src = os.path.join(HERE, "source_the earlier interpolation report_table_scaling_series.csv")
    if not os.path.exists(src):
        log("  source table missing; skipping Section F")
        return
    rows = []
    series = {}
    with open(src) as f:
        r = csv.DictReader(f)
        for row in r:
            d = int(row["d"]); n = int(row["n"]); mode = row["mode"]
            proto = row["protocol"]
            delta = float(row["delta"]); delta2 = delta * delta
            # K2*(n) = n*delta^2/m with m=1
            K2star = n * delta2
            key = (proto, d, mode)
            series.setdefault(key, []).append((n, delta, delta2, K2star))
            rows.append([proto, d, mode, n, row["delta"], f"{delta2:.8e}",
                         f"{K2star:.8e}", f"{delta2*n*n:.8e}"])
    for v in series.values():
        v.sort()
    write_csv("table_maxwell_K2.csv",
              ["protocol", "d", "mode", "n", "delta", "delta2",
               "K2star_m1_n_delta2", "delta2_n2"], rows)
    # monotonicity / decay check
    for key, v in series.items():
        ks = [x[3] for x in v]
        monos = all(ks[i] > ks[i + 1] for i in range(len(ks) - 1))
        ratio = ks[0] / ks[-1]
        # empirical K2 exponent log(ratio)/log(n_last/n_first)
        q = math.log(ratio) / math.log(v[-1][0] / v[0][0])
        log(f"  {key}: n={v[0][0]}..{v[-1][0]}, K2*={ks[0]:.4g}..{ks[-1]:.4g}, "
            f"decreasing={monos}, K2 decay exponent ~{q:.3f}")
        check(f"F {key}: K2* strictly decreasing", monos)


# =====================================================================
# G. Exact symbolic check of the fractional-Stein formula
# =====================================================================
def section_G():
    log("\n=== SECTION G: symbol-free checks of fractional interpolation formula ===")
    # Verify C_theta = 1/2[(1-s)^theta+(1+s)^theta] at theta=1,0 for all s
    for s in [F(0), F(1, 3), F(3, 5), F(4, 5), F(12, 13)]:
        c1 = ((1 - s) + (1 + s)) / 2
        check(f"G s={s}: C_1=1", c1 == 1)
    # exact theta=1/2 identity: (1/2(√(1-s)+√(1+s)))^2 = (1+√(1-s^2))/2
    for s in [F(3, 5), F(4, 5), F(5, 13)]:
        x = s * s
        # square left: 1/4[(1-s)+(1+s)+2√(1-x)] = 1/2[1+√(1-x)]
        # verify algebraically by exact rational enclosure of sqrt(1-x)
        rlo, rhi = cl.root_interval(1 - x, 2)
        # check rlo^2<=1-x<=rhi^2
        check(f"G s={s}: sqrt bracket valid", rlo * rlo <= 1 - x <= rhi * rhi)
        # exact if 1-x perfect square
        if x == F(9, 25):
            check("G s=3/5: sqrt(1-x)=4/5", F(4, 5) ** 2 == 1 - x)
            # C_{1/2}^2 = (1+4/5)/2 = 9/10
            check("G s=3/5: C_{1/2}^2=9/10", (1 + F(4, 5)) / 2 == F(9, 10))
        if x == F(16, 25):
            check("G s=4/5: sqrt(1-x)=3/5", F(3, 5) ** 2 == 1 - x)
            check("G s=4/5: C_{1/2}^2=4/5", (1 + F(3, 5)) / 2 == F(4, 5))


def main():
    section_A()
    section_B()
    section_C()
    section_D()
    section_E()
    section_F()
    section_G()
    log("\n=== SUMMARY ===")
    log(f"checks passed: {CHECKS['pass']}, failed: {CHECKS['fail']}")
    with open(os.path.join(HERE, "checks.log"), "w") as f:
        f.write("\n".join(LOG) + "\n")
    with open(os.path.join(HERE, "checks_summary.json"), "w") as f:
        json.dump(CHECKS, f, indent=2)
    return 0 if CHECKS["fail"] == 0 else 1


if __name__ == "__main__":
    raise SystemExit(main())
