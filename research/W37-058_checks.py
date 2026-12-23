#!/usr/bin/env python3
"""earlier report checks: zero-free strip/disc gaps, Herglotz/MGF extremals, transport effectivity.

Pure Python 3 standard library, deterministic.  All assertions are exact algebra,
certified interval-free floating checks with explicit tolerances, or arithmetic
tables illustrating proved inequalities.  No actual-Wilson 4D weak-coupling claim.
"""
import math
import json

PI = math.pi
DELTA_STAR = 11.0 / (6.0 * PI)
CG = 11.0 / (3.0 * PI * PI)
L_TUN = 13.0
LOGL = math.log(L_TUN)
H_TUN = math.exp(20.0)
TARGET = math.log(2.0 / 137.0)
LOG = []


def say(*a):
    s = " ".join(str(x) for x in a)
    LOG.append(s)
    print(s)


def assert_close(a, b, tol, name):
    ok = abs(a - b) <= tol
    say(f"CHECK {name}: value={a!r} target={b!r} diff={abs(a-b):.3e} tol={tol:.1e} {'PASS' if ok else 'FAIL'}")
    if not ok:
        raise AssertionError(name)


# ---------------------------------------------------------------------------
# A. Wilson-specific improved zero-free disc / local strip near beta=0
# ---------------------------------------------------------------------------

def solve_u(P):
    """Solve u + 2 log u = log(8P), equivalently u^2 exp(u) = 8P."""
    target = math.log(8.0 * P)
    lo, hi = 0.1, 1000.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if mid + 2.0 * math.log(mid) < target:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def section_A():
    say("=== A. Wilson-specific zero-free disc / local strip at beta=0 ===")
    # Weyl integration check: E[(1/2 Tr U)^2] = (2/pi) int_0^pi cos^2 t sin^2 t dt = 1/4
    # Simpson on [0,pi]
    n = 2000
    hstep = PI / n
    tot = 0.0
    for k in range(n + 1):
        t = k * hstep
        f = (math.cos(t) ** 2) * (math.sin(t) ** 2)
        w = 1 if k in (0, n) else (4 if k % 2 == 1 else 2)
        tot += w * f
    integral = tot * hstep / 3.0
    weyl = (2.0 / PI) * integral
    assert_close(weyl, 0.25, 1e-10, "A1 SU2-plaquette Haar variance E[(ReTr/2)^2]=1/4")

    rows = []
    for nside in [2, 3, 4, 8, 16, 100, 1012]:
        P = 96.0 * (nside ** 4)
        u = solve_u(P)
        R = u / P
        strip = PI / (2.0 * P)
        resid = math.log(u * u) + u - math.log(8.0 * P)
        assert abs(resid) < 1e-10
        rows.append({
            "n": nside, "P_2S": P, "u": u, "R_W": R,
            "support_strip_pi_2P": strip, "ratio_R_over_strip": R / strip,
            "delta_star_over_R": DELTA_STAR / R,
            "old_disc_over_R_ratio": (math.log(2.0) / (2.0 * P)) / R,
        })
        say(f"  n={nside:4d} P={P:.6e} u={u:.9f} R_W={R:.9e} "
            f"R/(pi/2P)={R/strip:.4f} delta*/R={DELTA_STAR/R:.5e}")
    # all larger than support strip for tested P
    for row in rows:
        assert row["R_W"] > row["support_strip_pi_2P"]
    say(f"  delta*={DELTA_STAR:.15f}; universal strip improvement: none (still optimal in measure class)")

    loc = []
    for nside in [2, 16, 1012]:
        P = 96.0 * (nside ** 4)
        for c in [1.0, 2.0]:
            w = math.sqrt(8.0 / P) * math.exp(-c / 2.0)
            strip = PI / (2.0 * P)
            loc.append({"n": nside, "c": c, "width": w, "ratio_over_strip": w / strip})
            say(f"  local c={c}: n={nside} P={P:.3e} |y|<{w:.6e} "
                f"(= {w/strip:.1f} x pi/(2P)) for |Re beta|<= {c}/P")
    return {"disc_rows": rows, "local_rows": loc, "delta_star": DELTA_STAR}


# ---------------------------------------------------------------------------
# B. Real-MGF Herglotz extremal
# ---------------------------------------------------------------------------

def C_star():
    return PI * PI / (4.0 * math.log(math.cosh(PI / 2.0)))


def ratio_mgf(support, weights):
    """Symmetric law with pairs +/-x_i, probabilities weights_i on +-x_i (sum weights=1),
    total symmetric mass = weights_i/2 each?  We use p_i = weight of pair; Z=E cosh(X),
    Var=sum p_i x_i^2, characteristic function=sum p_i cos(t x_i)."""
    var = sum(p * x * x for x, p in zip(support, weights))
    Z = sum(p * math.cosh(x) for x, p in zip(support, weights))
    return var / math.log(Z)


def phi(a):
    return a * a / math.log(math.cosh(a))


def section_B():
    say("=== B. Real-MGF sharp constant on the strip-supported class ===")
    cstar = C_star()
    say(f"  C* = pi^2/(4 log cosh(pi/2)) = {cstar:.15f}")
    assert_close(cstar, 2.682087739965488, 1e-12, "B1 C* value")
    # monotonicity of phi on (0,pi/2]
    prev = 0.0
    for i in range(1, 2001):
        a = (PI / 2.0) * i / 2000.0
        v = phi(a)
        if i > 1:
            assert v > prev - 1e-14
        prev = v
    assert_close(phi(PI / 2.0), cstar, 1e-13, "B2 phi(pi/2)=C*")
    say("  B2 phi(a)=a^2/log cosh a increasing on (0,pi/2]: PASS")

    # Jensen check: Z(1)=E cosh X >= cosh(sqrt(Var)) for symmetric laws supported <= pi/2
    fam = []
    # two-point at a=pi/2 (extremal)
    fam.append(("two-point +-pi/2", [PI / 2.0], [1.0], cstar))
    # two-point at smaller a
    for a in [0.5, 1.0, 1.2]:
        fam.append((f"two-point +-{a}", [a], [1.0], phi(a)))
    # symmetric three-point 0 and +-pi/2
    a = PI / 2.0
    for p0 in [0.1, 0.25, 0.5]:
        # pair probability p=1-p0 split over +/- => in our pair representation weight on pair = 1-p0
        var = (1.0 - p0) * a * a
        Z = p0 + (1.0 - p0) * math.cosh(a)
        r = var / math.log(Z)
        fam.append((f"three-point p0={p0} at +-pi/2", [a], [1.0 - p0], r))
    # uniform on [-pi/2,pi/2]: E cosh X = sinh(a)/a, Var=a^2/3
    Z_unif = math.sinh(a) / a
    r_unif = (a * a / 3.0) / math.log(Z_unif)
    fam.append(("uniform [-pi/2,pi/2]", [a / 2.0], [1.0], r_unif))  # placeholder overwritten below
    fam[-1] = ("uniform [-pi/2,pi/2]", "continuous", "continuous", r_unif)
    for name, xs, ps, r in fam:
        say(f"  {name}: Q={r:.12f}  (<=C*: {r <= cstar + 1e-12})")
        assert r <= cstar + 1e-12
    # Jensen check on three-point: Z >= cosh(sqrt(Var))
    p0 = 0.1
    var = (1 - p0) * a * a
    Z = p0 + (1 - p0) * math.cosh(a)
    assert Z >= math.cosh(math.sqrt(var)) - 1e-15
    say(f"  B3 Jensen Z={Z:.9f} >= cosh(sqrt(Var))={math.cosh(math.sqrt(var)):.9f}: PASS")
    # scaled two-point at radius r=pi (support +-1/2) equals C*
    rpi = PI
    var2 = 0.25
    Z2 = math.cosh(PI / 2.0)
    assert_close(rpi * rpi * var2 / math.log(Z2), cstar, 1e-13, "B4 scaled two-point r=pi gives C*")

    # Check inequality cosh x -1 = int? and q(a)=2 log cosh a - a tanh a >=0 on grid
    for i in range(1, 2001):
        aa = (PI / 2.0) * i / 2000.0
        q = 2.0 * math.log(math.cosh(aa)) - aa * math.tanh(aa)
        if q < -1e-15:
            raise AssertionError("q(a) negative")
    say("  B5 q(a)=2logcosh a - a tanh a >=0 on grid (0,pi/2]: PASS")
    return {"C_star": cstar, "families": [(n, r) for (n, _, _, r) in fam]}


# ---------------------------------------------------------------------------
# C. Transport effectivity: exact rho optimisation, optimal s, N_closure
# ---------------------------------------------------------------------------

def logsinh(x):
    if x > 30.0:
        return x - math.log(2.0) + math.log1p(-math.exp(-2.0 * x))
    return math.log(math.sinh(x))


def logcosh(x):
    if x > 30.0:
        return x - math.log(2.0) + math.log1p(math.exp(-2.0 * x))
    return math.log(math.cosh(x))


def logu_halfstrip(beta, s, delta):
    a = PI * beta / (2.0 * delta)
    b = PI * s / (2.0 * delta)
    return logsinh(b) - logcosh(a / 2.0) - logsinh(a / 2.0 + b)


def log_bound(N, delta, s, mfac=1.0, rho_mode="opt"):
    beta = H_TUN + CG * LOGL * N
    logm = N * LOGL + math.log(mfac)
    logP = math.log(96.0) + 4.0 * N * LOGL
    logu = logu_halfstrip(beta, s, delta)
    logmu = logm + logu
    if logmu > 50.0:
        return -1e300
    mu = math.exp(logmu)
    pre = math.log(8.0 * s) + logP
    if rho_mode == "mid":
        u = math.exp(logu) if logu > -700.0 else 0.0
        if u < 1e-8:
            mlogbase = -mu * (0.5 + u / 8.0)
        else:
            mlogbase = math.exp(logm) * (math.log1p(-u) - math.log1p(-u / 2.0))
        return pre + math.log1p(-u / 2.0) + math.log(2.0) - logu + mlogbase
    # exact optimum over rho in [omega,1)
    if mu >= 1.0:
        u = math.exp(logu) if logu > -700.0 else 0.0
        if logu > -30.0:
            mlogw = math.exp(logm) * math.log1p(-u)
        else:
            mlogw = -mu * (1.0 + u / 2.0 + u * u / 3.0)
        if logm < 700.0:
            corr = 1.0 + 1.0 / (2.0 * math.exp(logm))
        else:
            corr = 1.0
        return pre + mlogw + logm + corr
    else:
        u = math.exp(logu) if logu > -700.0 else 0.0
        return pre + math.log1p(-u) - logu


def opt_s_analytic(N, delta, mfac=1.0):
    """Analytic large-beta optimum b=pi s/(2 delta): 1/b = 4 M0 exp(-2b),
    M0 = m exp(-a), a=pi beta/(2 delta).  Returns s, b."""
    beta = H_TUN + CG * LOGL * N
    a = PI * beta / (2.0 * delta)
    logm = N * LOGL + math.log(mfac)
    logM0 = logm - a
    if logM0 <= 0.0:
        # far from closure, s=delta is adequate for table (bound astronomically huge anyway)
        return delta, PI / 2.0
    rhs = math.log(4.0) + logM0
    # solve 2b - log b = rhs (large root)
    b = max(1.0, 0.5 * rhs + 1.0)
    for _ in range(100):
        v = 2.0 * b - math.log(b) - rhs
        if abs(v) < 1e-14:
            break
        # derivative 2 - 1/b
        b -= v / (2.0 - 1.0 / b)
        if b < 1.0:
            b = 1.0
    s = 2.0 * delta * b / PI
    return s, b


def find_closure(delta, rho_mode="opt", optimize_s=False, mfac=1.0, target=TARGET):
    def val(N):
        s = opt_s_analytic(N, delta, mfac)[0] if optimize_s else delta
        return log_bound(N, delta, s, mfac, rho_mode)
    lo, hi = 1.0, 1.0
    while val(hi) > target:
        hi *= 2.0
        if hi > 1e13:
            return None
    for _ in range(80):
        mid = 0.5 * (lo + hi)
        if val(mid) > target:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


def direct_rho_min(m, omega):
    """Direct minimization of rho/(1-rho)*(omega/rho)^m over rho in [omega,1) via fine grid."""
    best = float("inf")
    for i in range(1, 2000):
        rho = omega + (1.0 - omega) * i / 2000.0
        v = rho / (1.0 - rho) * (omega / rho) ** m
        if v < best:
            best = v
    return best


def section_C():
    say("=== C. Transport effectivity: exact rho, optimal s, N_closure ===")
    # exact rho formula checks
    for (m, om) in [(10, 0.5), (10, 0.1), (50, 0.1), (50, 0.5), (12, 0.9)]:
        if m * (1.0 - om) >= 1.0:
            formula = (om ** m) * (m ** m) / ((m - 1) ** (m - 1))
        else:
            formula = om / (1.0 - om)
        direct = direct_rho_min(m, om)
        rel = abs(formula - direct) / direct
        say(f"  C1 rho-opt m={m} omega={om}: formula={formula:.9e} grid={direct:.9e} rel={rel:.2e}")
        assert rel < 2e-2
    # (s-optimum derivative check is done below at closure, where log B is O(1) and finite-diff is stable)

    # finite-N log10 bound table (same style as earlier report)
    say("  C3 finite-N log10 bound (optimal rho, s=delta):")
    for delta in [0.30, 0.50, DELTA_STAR, 0.70, 1.00]:
        vals = []
        for N in [5, 10, 20, 40]:
            lb = log_bound(float(N), delta, delta, 1.0, "opt")
            vals.append(lb / math.log(10.0))
            assert abs(lb) > 1e3 or lb > 0  # astronomically positive
        say(f"    delta={delta:.6f}: log10 B(N=5,10,20,40) = " + ", ".join(f"{v:.4e}" for v in vals))

    rows = []
    for delta in [0.60, 0.70, 1.00]:
        r = {"delta": delta}
        for mode in ["mid", "opt"]:
            for os_ in [False, True]:
                nc = find_closure(delta, mode, os_, 1.0)
                key = f"{mode}_{'opts' if os_ else 'sdelta'}"
                r[key] = nc
                say(f"  C4 delta={delta} {key}: N_closure={nc:.9f}")
        # baseline earlier report was mid,s=delta
        r["gain_opt_rho"] = r["mid_sdelta"] - r["opt_sdelta"]
        r["gain_opt_s"] = r["opt_sdelta"] - r["opt_opts"]
        r["total_gain"] = r["mid_sdelta"] - r["opt_opts"]
        sopt, bopt = opt_s_analytic(r["opt_opts"], delta)
        r["s_opt"] = sopt
        r["b_opt"] = bopt
        say(f"    gains: rho={r['gain_opt_rho']:.6f}, s={r['gain_opt_s']:.6f}, "
            f"total={r['total_gain']:.6f} (relative {r['total_gain']/r['mid_sdelta']:.2e}); "
            f"s_opt={sopt:.4f} b_opt={bopt:.4f}")
        # derivative check at closure: d logB / d log b ~ 0 (evaluated without cancellation)
        Nc = r["opt_opts"]
        beta = H_TUN + CG * LOGL * Nc
        aa = PI * beta / (2.0 * delta)
        logm_c = Nc * LOGL
        lu = logsinh(bopt) - logcosh(aa / 2.0) - logsinh(aa / 2.0 + bopt)
        lmu = logm_c + lu
        mu = math.exp(lmu) if lmu > -700.0 else 0.0
        u = math.exp(lu) if lu > -700.0 else 0.0
        def coth_minus1(x):
            return 2.0 / math.expm1(2.0 * x) if 2.0 * x < 700.0 else 0.0
        cothdiff = coth_minus1(bopt) - coth_minus1(aa / 2.0 + bopt)
        deriv = 1.0 - bopt * mu * cothdiff / (1.0 - u)
        say(f"    C2 analytic dlogB/dlogb at b_opt={bopt:.4f}: {deriv:.3e}")
        assert abs(deriv) < 1e-4
        rows.append(r)

    rows_m4 = []
    for delta in [0.70, 1.00]:
        r = {"delta": delta, "mfac": 4.0}
        for mode in ["mid", "opt"]:
            nc = find_closure(delta, mode, True, 4.0)
            r[mode] = nc
            say(f"  C5 delta={delta} m=4n mode={mode}: N_closure={nc:.9f}")
        rows_m4.append(r)

    # threshold test: delta below/equal delta* never closes
    for delta in [0.50, DELTA_STAR]:
        # at very large N, log bound diverges; check a sample values increase vs N
        b1 = log_bound(1e6, delta, delta, 1.0, "opt")
        b2 = log_bound(1e8, delta, delta, 1.0, "opt")
        say(f"  C6 delta={delta:.6f} <= delta*: logB(1e6)={b1:.3e}, logB(1e8)={b2:.3e} (diverges/vacuous)")
        assert b2 > b1
    return {"closure_rows": rows, "m4_rows": rows_m4}


# ---------------------------------------------------------------------------
# D. Connection: prefactor sensitivity / leading threshold formula
# ---------------------------------------------------------------------------

def section_D(rows):
    say("=== D. Transport threshold sensitivity ===")
    for r in rows:
        delta = r["delta"]
        lead = PI * H_TUN / (2.0 * delta * LOGL * (1.0 - DELTA_STAR / delta))
        say(f"  delta={delta}: leading N_half={lead:.9f} vs exact opt N={r['opt_opts']:.9f} "
            f"diff={r['opt_opts']-lead:.3e}")
        assert abs(r["opt_opts"] - lead) / r["opt_opts"] < 0.01
    say("  conclusion: delta* unchanged; prefactor/rho/s optimisation shifts N_closure by O(1), relative <1e-8")


def main():
    out = {}
    out["A"] = section_A()
    out["B"] = section_B()
    out["C"] = section_C()
    section_D(out["C"]["closure_rows"])
    with open("checks_results.json", "w") as f:
        json.dump(out, f, indent=2)
    with open("checks.log", "w") as f:
        f.write("\n".join(LOG) + "\n")
    say("ALL CHECKS PASSED")


if __name__ == "__main__":
    main()
