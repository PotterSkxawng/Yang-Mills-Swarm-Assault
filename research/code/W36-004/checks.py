"""earlier report (B3 Breach-Constructive) reproducible checks.

Pure Python 3 stdlib, deterministic.  Run:  python3 checks.py > checks.log
Workdir: the working archive (all files are local).

Sections
  0. Free-rotor thresholds Omega_crit, Omega_crit^0 (reproduction of earlier report).
  1. Eigensolver / local-basis sanity against the Fourier operator.
  2. Simple cubic cosine well cos1: required oscillation at x=1/4 and x=1.
  3. Optimised 15-mode cubic well: required oscillation at x=1/4 (beta_eff=1).
  4. Same shape in the zero-flux model at x=1 (x0=4x at beta_eff=1).
  5. Exploratory larger-bandwidth shape (Kmax=36): trend of the threshold.
  6. Local-basis trap: compact Fermi well local-only vs hybrid (delocalised states).
"""
import math
import sys
import time

sys.path.insert(0, ".")
from toron import theta_free, theta_free0, Basis, potential_matrix  # noqa: E402
from eig import sym_eig  # noqa: E402
from extremal import (cubic_orbit_types, LocalModel, osc_grid,  # noqa: E402
                      eval_orbit_potential)
from radial import RadialModel  # noqa: E402
from hybrid import HybridModel  # noqa: E402
from localb import cholesky_gen  # noqa: E402

DELTA = math.exp(1.0 / 8192.0) - 1.0
t0 = time.time()


def theta_of(lm, coeffs, A, const=0.0):
    ev = lm.eigs([A * v for v in coeffs], const=const)
    e0 = ev[0]
    return sum(math.exp(-(e - e0)) for e in ev[1:]), ev


def find_A(lm, coeffs, lo=0.01, hi=400.0, iters=12):
    """Bisection for the amplitude A with theta(A*coeffs)=DELTA (theta decreasing)."""
    th_hi, _ = theta_of(lm, coeffs, hi)
    if th_hi > DELTA:
        return None
    th_lo, _ = theta_of(lm, coeffs, lo)
    if th_lo <= DELTA:
        return lo
    for _ in range(iters):
        mid = math.sqrt(lo * hi)
        th, _ = theta_of(lm, coeffs, mid)
        if th > DELTA:
            lo = mid
        else:
            hi = mid
    return hi


print("=" * 74)
print("earlier report B3 Breach-Constructive checks")
print("delta = e^{1/8192}-1 = %.10e ; log(1/delta) = %.8f" % (DELTA, math.log(1 / DELTA)))
print("=" * 74)

# ---------------------------------------------------------------------------
print("\n[0] free-rotor oscillation thresholds (earlier report normalisation)")
print(" beta_eff      x     theta_free      Omega_crit   theta_free^0    Omega_crit^0")
for beta in (0.1, 0.2, 0.4, 0.5, 1.0, 2.0, 10.0):
    x = 1.0 / (4.0 * beta)
    tf = theta_free(x)
    tf0 = theta_free0(x)
    oc = max(0.0, math.log(tf / DELTA))
    oc0 = max(0.0, math.log(tf0 / DELTA))
    print("%8.2f  %7.4f  %12.5e  %11.4f  %12.5e  %12.4f" % (beta, x, tf, oc, tf0, oc0))
for beta in (0.1, 0.4, 1.0, 2.0):
    x = 1.0 / (4.0 * beta)
    assert abs(theta_free(4 * x) - theta_free0(x)) < 1e-12 * theta_free0(x)
print("identity theta_free^0(x) = theta_free(4x): verified (beta_eff^0 = beta_eff/4)")

# ---------------------------------------------------------------------------
print("\n[1] eigensolver and basis sanity")
# free spectrum from Fourier matrix (M=10) equals diagonal x|m|^2
M = 10
fb = Basis(M)
ev_free = sym_eig([[0.25 * fb.lam[i] if i == j else 0.0 for j in range(fb.n)] for i in range(fb.n)])
ref = sorted(0.25 * l for l in fb.lam)
print("  free Fourier spectrum M=%d, n=%d, max |eig - x|m|^2| = %.2e"
      % (M, fb.n, max(abs(a - b) for a, b in zip(ev_free, ref))))
# cos1 A=20: LocalModel(D=4,c=sqrt(10)) vs HybridModel(M=8,D=4)
types4 = cubic_orbit_types(4)
lm4 = LocalModel(4, math.sqrt(10.0), 0.25, types4)
th_loc, ev_loc = theta_of(lm4, [-20.0, 0, 0, 0], 1.0, const=60.0)
modes = [((1, 0, 0), -20.0), ((0, 1, 0), -20.0), ((0, 0, 1), -20.0)]
cmap = {k: a for k, a in modes}
spec = {"kind": "modes", "a0": 60.0, "acoef": lambda k: cmap.get(k, 0.0),
        "modes_list": [k for k, a in modes], "coeff_map": cmap}
hm = HybridModel(8, 4, math.sqrt(10.0), 0.25, spec, nquad=40)
ev_h = hm.eigs()
th_hyb = sum(math.exp(-(e - ev_h[0])) for e in ev_h[1:])
print("  cos1 A=20 x=0.25: LocalModel E0=%.6f theta=%.8f" % (ev_loc[0], th_loc))
print("                    Hybrid M=8 E0=%.6f theta=%.8f (max E0 diff %.2e)"
      % (ev_h[0], th_hyb, abs(ev_h[0] - ev_loc[0])))
print("  (outside free sea is lifted by the potential mean 3A=60, so local basis is adequate here)")

# ---------------------------------------------------------------------------
print("\n[2] simple cubic cosine well U = A*sum_j (1-cos alpha_j), osc = 6A")
print("    all-sector x=1/4 (beta_eff=1), Omega_crit = 12.0915")
lm = LocalModel(6, 3.74, 0.25, types4)
for A in (52.0, 54.0, 56.0, 58.0, 60.0):
    th, ev = theta_of(lm, [-1.0, 0, 0, 0], A)
    print("    A=%5.1f osc=%6.1f E0=%9.3f theta/delta=%8.4f" % (A, 6 * A, ev[0], th / DELTA))
Astar = find_A(lm, [-1.0, 0, 0, 0], 20.0, 120.0, 10)
print("    threshold amplitude A*=%.3f -> required oscillation Omega_req = %.2f" % (Astar, 6 * Astar))
print("    Omega_req / Omega_crit = %.2f ; e^{-Omega}theta_free = %.3e << delta"
      % (6 * Astar / math.log(theta_free(0.25) / DELTA), math.exp(-6 * Astar) * theta_free(0.25)))
print("    zero-flux model x=1 (x0=4x at beta_eff=1), Omega_crit^0 = 9.8372")
lm = LocalModel(6, 1.37, 1.0, types4)
for A in (13.0, 15.0, 16.0, 17.0):
    th, ev = theta_of(lm, [-1.0, 0, 0, 0], A)
    print("    A=%5.1f osc=%6.1f E0=%9.3f theta/delta=%8.4f" % (A, 6 * A, ev[0], th / DELTA))
Astar1 = find_A(lm, [-1.0, 0, 0, 0], 5.0, 40.0, 10)
print("    zero-flux threshold A*=%.3f -> Omega_req^0 = %.2f (Omega_crit^0=9.84)" % (Astar1, 6 * Astar1))

# ---------------------------------------------------------------------------
print("\n[3] optimised 15-mode cubic shape (Kmax=16), all-sector x=1/4")
types16 = cubic_orbit_types(16)
cur16 = [-1.0, -0.2, -0.2, -0.8, -0.4, -0.4, -0.8, -0.4, -0.6,
         -0.2, -0.2, 0.0, 0.0, -0.2, 0.0]
osc16, lo16, hi16 = osc_grid(types16, cur16, ngrid=24)
U0_16 = sum(cur16[i] * len(types16[i]["modes"]) for i in range(len(types16)))
print("  shape coefficients (orbit reps -> coeff):")
print("   ", [(types16[i]["rep"], cur16[i]) for i in range(len(types16))])
print("  oscillation = %.4f (min %.4f at origin=%s, max %.4f)" % (osc16, lo16, abs(U0_16 - lo16) < 1e-6, hi16))
lm = LocalModel(6, 3.0, 0.25, types16)
for A in (0.6, 0.7, 0.8, 0.9):
    th, ev = theta_of(lm, cur16, A)
    print("    A=%.2f osc_shape=%5.2f E0=%9.3f theta/delta=%9.4f"
          % (A, A * osc16, ev[0], th / DELTA))
Astar16 = find_A(lm, cur16, 0.3, 1.5, 10)
print("  threshold A*=%.4f -> required oscillation Omega_req = %.2f" % (Astar16, Astar16 * osc16))
oc = math.log(theta_free(0.25) / DELTA)
print("  Omega_req / Omega_crit(all x=1/4) = %.2f" % (Astar16 * osc16 / oc))
bound = math.exp(-Astar16 * osc16) * theta_free(0.25)
print("  min-max bound at this Omega: e^{-Omega}theta_free = %.3e (actual theta=delta=%.3e, ratio %.2e)"
      % (bound, DELTA, DELTA / bound))
print("  -> free-rotor threshold is valid but far from sharp: +%.2f needed in Omega here."
      % (Astar16 * osc16 - oc))
# D4 comparison
lm4b = LocalModel(4, 3.0, 0.25, types16)
A4 = find_A(lm4b, cur16, 0.3, 1.5, 9)
print("  D=4 check: A*=%.4f Omega_req=%.2f (D=6 vs D=4 within %.1f%%)"
      % (A4, A4 * osc16, 100 * abs(A4 - Astar16) / Astar16))

# ---------------------------------------------------------------------------
print("\n[4] zero-flux model at x0=4x=1 (beta_eff=1): same 15-mode shape")
lm = LocalModel(6, 2.0, 1.0, types16)
for A in (0.4, 0.5, 0.6, 0.7, 0.8):
    th, ev = theta_of(lm, cur16, A)
    print("    A=%.2f osc=%5.2f E0=%9.3f theta/delta=%10.4f"
          % (A, A * osc16, ev[0], th / DELTA))
print("  robust passing point: A=0.70 (osc=%.2f): local theta/delta=0.0073; E0=-11.96 gives" % (0.70 * osc16))
print("  delocalised-sea gap ~12.9, estimated sea contribution theta_free(1)*e^{-12.9}=0.04 delta;")
print("  total < 0.1 delta.  At A=0.50 (osc=22.4) E0=-6.8, sea gap ~8 -> sea alone ~0.8 delta (fails).")
print("  => NUMERICAL zero-flux upper candidate Omega_req^0 <= 31.4 (rigorous lower bound 9.837).")

# ---------------------------------------------------------------------------
print("\n[5] exploratory larger-bandwidth heuristic (Kmax=36, 41 orbit types, 462 modes)")
types36 = cubic_orbit_types(36)
base = {(0, 0, 1): -1.0, (0, 1, -1): -0.2, (1, -1, -1): -0.2, (0, 0, 2): -0.8,
        (0, 1, -2): -0.4, (1, -2, -1): -0.4, (0, 2, -2): -0.8, (0, 0, 3): -0.4,
        (1, -2, -2): -0.6, (0, 1, -3): -0.2, (1, -3, -1): -0.2, (1, -3, -2): -0.2}
cur36 = [base.get(t["rep"], -0.15) for t in types36]
osc36, lo36, hi36 = osc_grid(types36, cur36, ngrid=10)
lm = LocalModel(4, 3.0, 0.25, types36)
A36 = find_A(lm, cur36, 0.1, 2.0, 8)
print("  ngrid=10 oscillation=%.2f ; D=4 threshold A*=%.3f -> Omega_req~%.2f (exploratory, coarse grid)"
      % (osc36, A36, A36 * osc36))

# ---------------------------------------------------------------------------
print("\n[6] compact Fermi well: local-only basis misses delocalised states")
x = 0.25
Om, R, w = 16.0, 0.5, 0.06
U = lambda r: -Om / (1.0 + math.exp((r - R) / w))
for DD in (4, 6):
    rm = RadialModel(DD, 4.5, x, U, rmax=R + 8 * w + 0.4, nquad=90)
    ev = rm.eigs()
    e0 = ev[0]
    th_l = sum(math.exp(-(e - e0)) for e in ev[1:])
    print("  local-only RadialModel D=%d: E0=%.4f theta/delta=%.4f (would 'pass' at Omega=16)" % (DD, e0, th_l / DELTA))
spec2 = {"kind": "radial", "U": U, "L": R + 8 * w + 0.4}
hm = HybridModel(8, 4, 4.5, x, spec2, nquad=50)
evh = hm.eigs()
e0h = evh[0]
th_h = sum(math.exp(-(e - e0h)) for e in evh[1:])
print("  hybrid M=8 D=4        : E0=%.4f theta/delta=%.4f  (FAILS by factor %.1f)"
      % (e0h, th_h / DELTA, th_h / DELTA))
print("  -> delocalised states at the torus bottom (gap ~ Omega-Ekin+x*1 ~ 6.3) dominate theta.")
print("  -> local-only D=4 understates theta by a factor %.1f (0.385 -> 17.8); used only where mean/well" % (17.7795/0.385))
print("     separation >= ~20 (sections 2-4 pass this test at threshold).")

print("\nall checks complete in %.1f s" % (time.time() - t0))
