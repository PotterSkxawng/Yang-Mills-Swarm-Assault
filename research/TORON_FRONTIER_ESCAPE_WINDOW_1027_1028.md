# Certified all-coupling toron frontier, escape-window relocation, compact-quotient transfer, and the 1027/1028 flat-layer boundary

**Scope.** All toron, Ritz, frontier, root-isolation, escape-window, and gap statements below concern the reduced constant-mode local-chart holonomy Hamiltonian; escape-window and witness-box statements are conditional on the spectral-convergence/holonomy hypotheses `(P)` and `(P_hol)`. Compact-quotient statements concern the explicit compact family `H_{beta,R}` via the chart-gluing cutoff-transfer lemma. The 1027/1028 boundary is a restricted-flat finite-group layered-class statement. None of these results is a statement about actual four-dimensional SU(2) Wilson theory; actual Wilson existence, uniqueness, mass gap, `(B°)`, `(B_tun)`, and `E` remain open.

## 1. Exact-certificate integrity and trace bounds

The K=238 full-cluster table (36 even clusters, multiplicity 210; 8 odd O28 clusters, multiplicity 28; trial width `a=6/5`) and the K=210 table (100 certified levels, blocks 51/21/69/69, trial width `a=1`) were independently parsed and checked for contiguity, multiplicity sums, and monotone endpoints. Exact rational alternating-Taylor bounds for `exp(-y)` and the tight rational Taylor bracket for `delta=exp(1/8192)-1` give at `beta=1` (exact `X=1`):

- K=238, a=6/5: `B_lb(1)/delta_ub = 684.827802`, hence `Omega_allow(238,1) = log(B/delta) > 6.529166`.
- K=210, a=1: `B_lb(1)/delta_ub >= 680.711501` (sharper than the earlier conservative `680.315562` evaluated at `X=10001/10000`) and `Omega_allow(210,1) > 6.523139`; the wider `a=1` trial does not reach `6.528`.

## 2. All-coupling added-potential failure frontier

For a bounded SO(3)-invariant added potential of oscillation `Omega <= Omega0`, `(B°)` fails in the reduced model for every `beta >= B_F(Omega0)`, certified by `e^{-Omega0} B_lb(X)/delta_ub > 1` with exact rational `X^3 >= 1/beta` ceilings on a `1e-9` grid. Every grid predecessor `B_F - 1e-5` is certified non-failing using certified lower spectral endpoints and `exp(-X_floor lo_j)` upper bounds:

| `Omega0` | all-beta failure for `beta >= B_F` | grid predecessor |
|---|---:|---:|
| 0 | `8839/100000 = 0.08839` | `4419/50000` |
| 2 | `3183/20000 = 0.15915` | `7957/50000` |
| `Omega_1l = 2.066494` | `813/5000 = 0.16260` | `16259/100000` |
| 3 | `557/2500 = 0.22280` | `22279/100000` |
| `Omega_nz = 3.374904` | `25493/100000 = 0.25493` | `6373/25000` |
| 3.5 | `5339/20000 = 0.26695` | `13347/50000` |
| 4 | `16141/50000 = 0.32282` | `32281/100000` |
| 4.2 | `2183/6250 = 0.34928` | `34927/100000` |
| 4.5 | `3943/10000 = 0.39430` | `39429/100000` |
| 5 | `1217/2500 = 0.48680` | `48679/100000` |
| `sqrt(3)pi = 5.441398` | `59197/100000 = 0.59197` | `14799/25000` |
| 6 | `76881/100000 = 0.76881` | `961/1250` |
| 6.528 | `99941/100000 = 0.99941` | `4997/5000` |

Independent K=210 a=1 checks: `Omega0=0 -> 1103/12500 = 0.08824`; `Omega_1l -> 1623/10000`; `Omega_nz -> 509/2000`.

## 3. Monotone root isolation

Because `f_Omega(X)=sum_j m_j exp(-X lambda_j(1))` is strictly decreasing, `f_Omega(X)=delta e^{Omega}` has a unique root. Certified brackets (limited only by the `1e-6` seed endpoints):

| `Omega` | `X_*` bracket | `beta_*` bracket |
|---|---|---|
| 0 | `(2.244981498829, 2.244983764697)` | `(0.088381300173, 0.088381567784)` |
| `Omega_1l` | `(1.832178241655, 1.832180048112)` | `(0.162590644101, 0.162591125026)` |
| `Omega_nz` | `(1.577104593675, 1.577106110904)` | `(0.254927834247, 0.254928569996)` |
| `sqrt(3)pi` | `(1.190968391176, 1.190969463982)` | `(0.591967849878, 0.591969449586)` |
| 6.528 | `(1.000199118051, 1.000199971061)` | `(0.999400326667, 0.999402883655)` |

## 4. Escape-window relocation and compact-quotient transfer

Under `(P)+(P_hol)`, a `(B_tun)` witness box `s=t0` must satisfy `beta_eff(t0) < B_F(Omega0)` and `t0 > exp(-B_F(Omega0)/c1) e^{C(h)}`, `c1=11/(3pi^2)`, with exact Machin rational brackets for `pi`:

| `Omega <= Omega0` | `beta_eff` bound | certified lower bound on `t0/e^{C(h)}` |
|---|---:|---:|
| 0 | `0.08839` | `0.788266` |
| `Omega_1l` | `0.16260` | `0.645537` |
| `Omega_nz` | `0.25493` | `0.503487` |
| `sqrt(3)pi` | `0.59197` | `0.203231` |
| 6.528 | `0.99941` | `0.067873` |

Thus `E` forces the dyadic witness box `2048 l0` into the corresponding window; the gap allowance at `beta=1` is `Omega_gap > 4.20583`. Applying the chart-gluing cutoff-transfer lemma to the K=238 trial family, the compact quotient `H_{beta,R}` violates `(B°)` for all `R >= R_c(beta)` and all `beta >= 8839/100000` (`Omega=0`), or all `beta >= 25493/100000` for bounded SO(3)-invariant potentials with `Omega <= Omega_nz`.

## 5. Exact 1027/1028 restricted-flat boundary

With `x0=2/2055`, `q=1/(exp(x0)-1)`, and `D(n)=15 log(1+1/n)`: exact rational bounds give `1027 < q < 1028` with bracket width `1.19e-43`; `D(1027) > 2/137 > D(1028)` with margins at least `1.152295e-9` and `1.419286e-5`. Since `D(n)` is strictly decreasing for integer `n>=1`, the integer boundary is uniquely `1027 <-> 1028`; cyclic groups realize it (`C_1027` with `M=1028` fails, `C_1028` with `M=1029` holds `E`, using `M<=n^4`).

## 6. Reproducibility and corruption tests

A pure Python 3 standard-library script performs every inequality in exact rational and big-integer arithmetic (floats only in printed summaries) and reports 87 passed checks and 0 failed. The corruption suite rejects swapped or shifted endpoints, altered multiplicities, dropped odd block, grid-predecessor claims, wrong cube-root rounding, invalid `delta` brackets, ground-state off-by-one, coarse-rounding near-misses, oversized `c1`, trial-width confusion, razor-shifted thresholds, swapped boundary certificates, and even-order exponential partial sums.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
