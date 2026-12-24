# Certified toron thresholds, escape-window relocation, and the sharp 1027/1028 flat-layer phase boundary

## Scope

This note records an exact rational (interval/spectral) computation package for the reduced constant-mode toron Hamiltonian, its compact-quotient family, and the restricted-flat pure-link phase boundary. All positive results concern these reduced or constrained models. Actual four-dimensional SU(2) Wilson `(B°)`, `(B_tun)`, the defect condition `E`, and the mass gap remain open; the actual-Wilson-facing escape-window statements below are conditional on the named hypotheses `(P)` and `(P_hol)` of the principal-box reduction.

## 1. Setting and certified inputs

The principal-box constant-mode Hamiltonian is
```
H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V),   V in R^{3x3}, G = V V^T,
W(V) = sum_{i<j} |v_i x v_j|^2 = ((Tr G)^2 - Tr G^2)/2.
```
Under `V = beta^{-1/3} X`, `H_cl(beta) = beta^{-1/3} H_cl(1)` in `X`. For the trial family `P(G) exp(-a_0 Tr G)` at `beta=1`, certified rational Ritz upper bounds `hi_j` give, for every `beta>0` using the rescaled trial family `P(G) exp(-a_0 beta^{-2/3} Tr G)`, Ritz upper bounds `beta^{-1/3} hi_j`. Hence
```
B_K(beta) = sum_{j=1}^{K-1} exp(-lambda_j^{Ritz}(beta)) >= sum_{j=1}^{K-1} exp(-beta^{-1/3} hi_j).
```
For rational `beta`, the certificate uses `X = m/10^5 >= beta^{-1/3}` (checked exactly by `X^3 beta >= 1`); then for every `beta' >= beta`,
`beta'^{-1/3} <= X` and `exp(-beta'^{-1/3} hi_j) >= exp(-X hi_j)`. A single exact rational lower bound therefore certifies an interval `[beta, infinity)`.

For a bounded SO(3)-invariant added potential `U` with oscillation `Omega = sup U - inf U`, the min-max principle gives
`theta(s) >= exp(-Omega) B_K(beta_eff)` and `s(E_1 - E_0) <= beta_eff^{-1/3} lambda_1(1) + Omega`.
Thus `(B°)` fails whenever `exp(-Omega_0) B_K(beta) > delta`, where `delta = exp(1/8192) - 1`.

Inputs embedded verbatim in the certificate script:

- Published K=238 full invariant Ritz cluster endpoints at `a=6/5, beta=1`: 36 even clusters (210 states including the ground state) and 8 odd clusters (28 states), each with rational lower and upper endpoints of denominator `10^6`; the trace sums the 237 excited states.
- Certified upper bound `lambda_1 < 4.8049669` (degree-4 K=210 basis, `a=1, beta=1`).
- `delta = exp(1/8192) - 1` is bracketed by exact Taylor bounds inside `(122077/10^9, 122078/10^9)`.
- `pi` is bracketed by exact rational Machin bounds `pi/4 = 4 atan(1/5) - atan(1/239)`, giving `c_1 = 11/(3 pi^2)` inside `(0.371511007, 0.371511007)`.
- `a_* = log(1/delta) > 9.0108` is certified by `exp(9.0108) < 1/delta_lo`.

The exact exponential bounds are pure integer fixed-point computations after an exact rational Taylor partial sum: an odd-order alternating partial sum gives a lower bound for `exp(-y)`, an even-order one gives an upper bound; range halving followed by floor (respectively ceiling) squaring preserves the bound direction.

## 2. Certified all-beta thresholds

Let `hi_j` be the embedded K=238 cluster upper endpoints and `delta_ub = 122078/10^9`. For every rational `Omega_0` in the table and every `beta >= B_F(Omega_0)`, with the K=238 trial space and any bounded SO(3)-invariant added potential with `osc U <= Omega_0`, exact rational arithmetic certifies `exp(-Omega_0) B_K(beta) > delta`, hence failure of `(B°)` in the reduced local-chart model. The predecessor grid point `(m-1)/10^5` fails the same certificate.

| `Omega_0` | `B_F(Omega_0)` (exact) | decimal | certified `exp(-B_F/C1_LO)` lower bound |
|---:|---:|---:|---:|
| 0 | `8839/100000` | 0.08839 | 0.788266 |
| 2 | `3183/20000` | 0.15915 | 0.651560 |
| 2.066494 | `813/5000` | 0.16260 | 0.645537 |
| 3 | `22281/100000` | 0.22281 | 0.548954 |
| 3.37 | `3181/12500` | 0.25448 | 0.504097 |
| 3.374904 | `12747/50000` | 0.25494 | 0.503473 |
| 3.38 | `25541/100000` | 0.25541 | 0.502837 |
| 3.5 | `3337/12500` | 0.26696 | 0.487444 |
| 4 | `16141/50000` | 0.32282 | 0.419397 |
| 4.2 | `2183/6250` | 0.34928 | 0.390565 |

Additional certified constants:

- `B_238^lb(1)/delta_ub >= 684.826475 > 684.8`, and `Omega_allow(238,1) >= 6.529165 > 6.528`.
- `lambda_1 < 4.8049669`, so `Omega_gap = a_* - lambda_1 > 9.0108 - 4.8049669 = 4.2058331`.
- For `Omega <= 3.374904`, `lambda_1 + 3.374904 = 8.1798709 < 9.0108 < a_*`, so the gap form `s(E_1-E_0) < a_*` is violated at `beta=1` with certified margin `0.8309291`.

These improve on the earlier K=84-certified thresholds `beta >= 0.092` (Omega = 0) and `beta >= 0.268` (Omega <= 3.374904), and on the earlier gap allowance `4.1770` and margin `0.8022`.

## 3. Escape-window relocation

Use the principal-box tuning `beta_eff(s) = c_1 (C(h) - log s) + o(1)` with `c_1 = 11/(3 pi^2)`, and `(B°)` at box `s` iff `theta(s) <= delta`. Assume spectral convergence `(P)` and the holonomy-sector reduction `(P_hol)` with bounded SO(3)-invariant potential `U` of oscillation `Omega <= Omega_0`.

If the uniform condition `(B_tun)` holds, then any witness box `s = t_0` must satisfy
```
beta_eff(t_0) < B_F(Omega_0),      t_0 > exp(-B_F(Omega_0)/c_1) e^{C(h)} (1 + o(1)).
```
With `c_1 >= C1_LO`, the certified lower constants are:

- `Omega = 0`: `beta_eff(t_0) < 0.08839` and `t_0 > 0.788266 e^{C(h)}` (previously `0.092` and `0.78064`).
- `Omega <= 3.374904`: `beta_eff(t_0) < 0.25494` and `t_0 > 0.503473 e^{C(h)}` (previously `0.268` and `0.48608`).
- `Omega <= 2.066494`: `beta_eff(t_0) < 0.16260` and `t_0 > 0.645537 e^{C(h)}`.

Since `E` implies `(B°)` at the dyadic box `2048 l_0`, under `(P) + (P_hol) + Omega <= 3.374904` the defect condition `E` forces
```
beta_eff(2048 l_0) < 0.25494.
```
Thus a proposed `l_0` with `beta_eff(2048 l_0) >= 0.2550` refutes `E` under those hypotheses. This is a strictly sharper conditional consumer test than the previous `0.268` threshold. It does not refute `(B_tun)` or `E` unconditionally: the remaining large-box escape window is nonempty, and `(P)` and `(P_hol)` remain open for actual Wilson.

## 4. Compact-quotient transfer extension

For the explicit compact constant-mode family
```
M_R = SU(2)_R^3 / Ad(SU(2)),
H_{beta,R} = -(1/(4 beta)) Delta_{g_R} + beta U_R,
U_R(V) = (R^4/2) sum_{i<j} (1 - cos(2 |v_i x v_j| / R^2)),
```
the cutoff-transfer lemma (multiplication of flat-chart trial functions by a smooth invariant cutoff, with `R_0 -> infinity` first and then `R -> infinity`) applies whenever `B_K(beta) > delta` with a strict margin. Using the K=238 certificate, this gives: for every `beta >= 0.08839` there exists a finite `R_c(beta)` such that `H_{beta,R}` violates `(B°)` for all `R >= R_c(beta)`; along the scaling family `R = N -> infinity`, failure holds at every `beta >= 0.08839`. With a bounded SO(3)-invariant added potential of oscillation at most `3.374904`, the range extends to every `beta >= 0.25494`. The radius `R_c(beta)` is existence-only and is not computed explicitly. The model is still reduced constant-mode, not actual Wilson.

## 5. Exact restricted-flat phase boundary

Let `x_0 = 2/2055`, `q = 1/(exp(x_0) - 1)`, and `D(n) = 15 log(1 + 1/n)`. Exact rational Taylor and alternating-logarithm bounds certify:

- `1027 < q < 1028`, with a high-precision bracket of width below `10^{-24}`: `q = 1027.0000811029995...`.
- `D(1027) = 15 log(1028/1027) > 2/137 > D(1028) = 15 log(1029/1028)`.
- Razor margins: `D(1027) - 2/137` lies in `[1.152295e-9, 1.152297e-9]`, and `2/137 - D(1028)` lies in `[1.419286e-5, 1.419286e-5]`.
- Cyclic realization: `Hom(Z^4, C_n) = C_n^4` has `n^4` elements and simultaneous conjugation is trivial, so every subset of size `M <= n^4` is a conjugation-invariant layer. Since `1028 <= 1027^4` and `1029 <= 1028^4`, `C_1027` with `M = 1028` realizes the fail side `D > 2/137`, and `C_1028` with `M = 1029` realizes the hold side `D < 2/137`.

This is the sharp E-defect constant in the constrained restricted-flat pure-link class. The failure margin at 1027 is only `1.1523e-9`, so any attempt to replace `2/137` by a larger universal defect margin in that class fails at the 1027 witness; the witnesses are flat pure-link laws, not finite-beta Wilson Gibbs measures.

## 6. Reproducibility and corruption checks

The companion certificate script is pure Python 3 standard library, deterministic, exact `Fraction` arithmetic, reads no files, and reports 49 PASS / 0 FAIL with exit code 0. All certificate decisions are exact rational or integer comparisons; floating point appears only in printed decimal summaries. Eleven adversarial or corrupted inputs are explicitly rejected:

1. threshold `2/137 + 2e-9` against the 1027 lower certificate (margin `1.1523e-9`);
2. threshold `2/137 - 2e-5` against the 1028 upper certificate (deficit `1.4193e-5`);
3. swapped 1027/1028 logarithm certificates (both directions);
4. swapped `q` bracket endpoints;
5. an even-order exponential partial sum (`1/2` for `exp(-1)`) used as a lower bound;
6. first-excited cluster upper endpoint shifted by `1/1000` at `B_F(0)`;
7. claiming `Omega = 0.1` still fails at `B_F(0)`;
8. predecessor grid point `B_F(0) - 1e-5` claimed to certify failure;
9. swapped cluster `lo/hi` endpoints;
10. using the upper bound on `c_1` instead of the lower bound in the escape constant;
11. claiming `Omega_allow(238,1) > 6.53`.

Final scope summary: exact rational theorems in the reduced constant-mode local-chart model, its explicit compact family, and the constrained flat-layer class; conditional actual-Wilson escape-window and `E` consumer bounds on `(P)` and `(P_hol)`; actual four-dimensional SU(2) Wilson `(B°)`, `(B_tun)`, `E`, and the mass gap remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
