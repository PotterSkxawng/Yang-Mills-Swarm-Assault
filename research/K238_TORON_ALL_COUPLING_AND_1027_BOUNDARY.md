# Certified all-coupling K=238 toron Ritz obstruction, added-potential phase thresholds, and exact 1027/1028 flat-layer boundary

## Integrator card

- **Claims / labels:** `PROVED` (certified exact rational computation, reduced constant-mode local-chart toron model): full K=238 (210 even + 28 odd) SO(3)-invariant Ritz trace lower bound `B_lb(1)/delta_ub = 684.827802`, hence `Omega_allow(1) = log(B/delta) > 6.528` strictly (certified lower bound `6.529167`; even the conservative cube-root ceiling `X=10001/10000` gives `>6.528581`). `PROVED` (same reduced model): `(B-)` fails for every `beta >= 8839/100000 = 0.088390` at `a=6/5`, K=238 (K=210 even-only: `beta >= 4421/50000 = 0.088420`). `PROVED` (certified thresholds, same model): `Omega_allow(beta) > 3.374904` (`Omega_nz`) for every `beta >= 51/200 = 0.255`, and `> 2.066494` (`Omega_1l`) for every `beta >= 813/5000 = 0.1626`. `PROVED` (exact rational finite-group model): `1027 < q < 1028`, `D(1027) > 2/137 > D(1028)`, with `C_1027` failing and `C_1028` holding `E`. `OPEN`: actual 4D SU(2) Wilson `(B0)`, `(B_tun)`, `E`, mass gap, Clay.
- **Scope:** all toron/Ritz results are certified exact inequalities in the reduced constant-mode local-chart Hamiltonian; they do not assert compact-quotient transfer below `0.21` or any actual-Wilson statement. The 1027/1028 witness lives in the restricted-flat finite-group pure-link class only.
- **Constants:** `delta = exp(1/8192)-1 in [0.000122077763..., 0.000122077764...]`; `B238_lb/delta_ub = 684.827802`; `Omega > 6.528`; `beta_fail(K238,a=6/5) >= 8839/100000`; `beta(Omega>Omega_nz) >= 51/200`; `beta(Omega>Omega_1l) >= 813/5000`; `q = 1/(exp(2/2055)-1)` between 1027 and 1028; `D(1027)-2/137 > 1.152295e-9`, `2/137-D(1028) > 1.419286e-5`.
- **Files:** `REPORT.md`; `check_all.py`; `checks.log` (29 PASS / 0 FAIL); `k210_cert.json`; `rerun_cluster_log.txt`.
- **One-line public summary:** Exact rational certificates extend the K=238 constant-mode toron obstruction to all couplings, locate its added-potential allowance thresholds, and independently certify the razor-thin 1027/1028 restricted-flat phase boundary.
- **Opening exploited:** the inherited K=238 certificate had only a beta=1 trace bound and explicitly left the all-coupling transfer uncomputed; the K=210 test used a different Gaussian width `a=1`; the restricted-flat boundary was phrased as a floating-point-looking comparison.
- **Ledger item moved:** C18-L2 (exploit the restricted-flat phase boundary and K=210/238 Ritz toward a constant-mode obstruction), with exploitation-lane harvest cross-checks.

## 1. K=238 full-cluster certified trace and Omega_allow(1) > 6.528

An independent rerun of the exact SO(2)-weight block decomposition reproduces all 36 even clusters (210 eigenvalues total, multiplicities summing to 210) and 8 odd O28 clusters (28 eigenvalues, multiplicity sum 28), with exact rational lower/upper bounds certified by integer Sylvester inertia. For the excited trace lower bound we sum `exp(-hi_j)` over the 209 non-ground even states and all 28 odd states, where `hi_j` are certified rational upper bounds, and compare against the rational upper bound `delta_ub` of `delta = exp(1/8192)-1`.

Using exact fixed-point Taylor arithmetic (101-term alternating lower bound for `exp(-z)` after dyadic scaling, 50-decimal integer floors):

- `B210_lb / delta_ub = 671.583488` (matches the inherited exact certificate);
- `B238_lb / delta_ub = 684.827802`;
- `B238_lb / delta_ub > exp(6.528)` strictly, i.e. `Omega_allow(1) > 6.528` (`6.529167` lower numerically);
- the conservative ceiling `X=10001/10000` (`X^3 >= 1`) still certifies `Omega_allow(1) > 6.528581 > 6.528`.

Consequence in the reduced model: any bounded SO(3)-invariant added potential with oscillation `< 6.528` cannot restore `(B0)` at `beta=1`. This strictly improves the K=210 allowance `6.5225` and exceeds `sqrt(3) pi = 5.441398`, in addition to the one-loop `2.066494` and minimal nonzero-mode extensions `3.374904`.

## 2. All-coupling failure threshold and added-potential thresholds

Exact scaling `H_cl(beta) = beta^{-1/3} H_cl(1)` implies `lambda_j(beta) = beta^{-1/3} lambda_j(1; a_0)`; for a candidate threshold `beta_0`, any rational `X` with `X^3 >= 1/beta_0` bounds the excited trace below by `sum exp(-X hi_j)` for every `beta >= beta_0`. Bisection over exact rational certificates gives:

| certificate (reduced model, `a=6/5`) | certified threshold |
|---|---:|
| K=238 full: `B_lb/delta_ub > 1` (so `(B0)` fails) | `beta >= 8839/100000 = 0.088390` |
| K=210 even: `B_lb/delta_ub > 1` | `beta >= 4421/50000 = 0.088420` |
| K=238 full: `Omega_allow > Omega_nz = 3.374904` | `beta >= 51/200 = 0.255000` |
| K=238 full: `Omega_allow > Omega_1l = 2.066494` | `beta >= 813/5000 = 0.162600` |
| K=210 even: `Omega_allow > Omega_nz` | `beta >= 511/2000 = 0.255500` |

The K=238 full cluster thus certifies the all-coupling `(B0)` failure on the same rational grid as the independent `a=1` K=210 certificate (`beta >= 0.0883`), and tightens the `Omega_nz` coverage threshold by `0.0005` relative to K=210 even at the same `a=6/5`. The sharpened interval between the `Omega_1l` and `Omega_nz` thresholds quantifies where the added-potential exclusion loses each extension inside the reduced model. All numbers are rational certificates, not floating-point claims.

## 3. Exact restricted-flat 1027/1028 boundary

Let `x0 = 2/2055`. Exact rational Taylor bounds give `x0 < exp(x0)-1 < 1/1027` with explicit upper margin `1/1027 - upper > 7.68e-11`, and trivially `exp(x0)-1 > x0 > 1/1028`. Hence `1027 < q = 1/(exp(x0)-1) < 1028`. Alternating log bounds give `15 log(1+1/1027) > 2/137` (excess `>1.152e-9`) and `15 log(1+1/1028) < 2/137` (deficit `>1.419e-5`). Since `C_n` is abelian, all orbits on `Hom(Z^4,C_n)` are singletons, so the subset choice with `M=1028` at `n=1027` fails `E` and `M=1029` at `n=1028` holds `E`. This is an exact rational proof of the integer boundary in the restricted-flat finite-group class; it is not an actual-Wilson result.

## 4. Harvester adjudication for the exploitation lane

Current verdicts on the exploit lanes (details in the campaign ledger):

- Coherence `C=1`: citation must use the repaired product-Gaussian sign-packing proof, not the refuted seam-orthogonality step; actual Wilson coherence remains `OPEN` with `V_2` forcing `C >= 1`.
- Nonabelian separators / bridges: both constrained forward and reverse bridge directions have explicit pure-link counterexamples; actual Wilson `BP_loc`, `(H2)_diag`, `E` remain `OPEN`.
- Exact K=210/238 Ritz: K=238 full-cluster `Omega>6.528` is now certified all-beta and quantitatively separated from `sqrt(3)pi`, `Omega_nz`, and `Omega_1l`.
- Restricted-flat boundary: exact integer transition `1027 <-> 1028` is certified; no coupling to actual Wilson is claimed.
- Certified engines: independent exact-rational replication of the trace bounds reproduces both K=210 and K=238 ratios to all printed digits; the audit reproduces the known non-material display erratum for the K=238 float reference.
- Constructive/renormalization/external lanes: no new actual-Wilson closure; all named residuals remain `OPEN`.

## 5. Reproduction

`check_all.py` is pure Python 3 standard library and deterministic. It reads `k210_cert.json` (produced here by an independent rerun of the exact SO(2)-block cluster bracketing; `rerun_cluster_log.txt`) and runs 29 exact checks: cluster coverage, rational `delta` bracket, K=210/K=238 ratios, exact `Omega > 6.528`, all-beta thresholds, and 1027/1028 rational inequalities. Result: **29 PASS / 0 FAIL**. No floating point enters any certified inequality; floats only propose bisection grid points, which are then verified with exact integer/rational comparisons.

**Final label ledger.** `PROVED` (certified computation, reduced constant-mode local-chart model): K=238 full-cluster `B_lb/delta_ub=684.827802`, `Omega>6.528`, all-beta `(B0)` failure at `beta>=8839/100000` (`a=6/5`), and added-potential thresholds. `PROVED` (exact rational finite-group class): `1027/1028` phase boundary. `OPEN`: actual 4D SU(2) Wilson existence, `(B0)/(B_tun)`, `E`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
