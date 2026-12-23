# report - Certified Ritz spectra K=84 and K=112 for the constant-mode toron Hamiltonian

**Slot:** report (C01 / E4 Computation-Certification) · **Wave:** report · **Date:** 2026-12-23

---

## 0. Verdict at a glance

All statements below are exact finite-dimensional theorems about the reduced constant-mode toron quantum Hamiltonian `H_cl(β)=-(4β)^{-1}Δ_V+βW(V)` (report), not about actual 4D SU(2) Wilson. Actual Wilson `(B°)`, `(B_tun)`, `E` remain `OPEN`.

1. **`PROVED` (exact rational certificates, model): complete degree-3 even Ritz spectrum, K=84.** For the full 84-dimensional monomial basis in the six entries of `G=VV^T` of total degree `≤3`, at `a=1, β=1`, exact integer Ritz matrices and exact fraction-free symmetric inertia certify every one of the 17 non-ground eigenvalue clusters (`μ_j` in the table below). This gives, with exact rational `δ` brackets (`|δ_ub−δ_lb|<1.3×10^{-36}`),
   \[
   B_{84}=\sum_{j=1}^{83}e^{-\lambda_j}>7.01803458\times10^{-2},
   \qquad \frac{B_{84}}{\delta_{\rm ub}}>574.8823,
   \qquad \Omega_{\rm allow}(84)=\log\frac{B_{84}}{\delta}>6.35
   \]
   (floating `log(B_84/δ)=6.3542`), and first gap `E_1−E_0≤λ_1<4.833765<9<L=log(1/δ)=9.010852…`. This upgrades report's K=84 values (`λ0=3.2743, λ1=4.8338, B/δ=574.88, Ω=6.3542`) from `NUMERICAL` to `PROVED` for the even block at `a=1`. It resolves the report open item “rigorous interval certification of Ritz eigenvalues … requires fraction-free elimination for large K”.

2. **`PROVED` (exact rational certificates, model): parity-complete extension K=112.** Adding the pseudoscalar block `det(V)·G_{≤2}` (28 states; exact odd kinetic/potential form verified below) to the even K=84 block gives 112 states and
   \[
   B_{112}=B_{84}+B_{\rm odd}>7.16555033\times10^{-2},
   \qquad \frac{B_{112}}{\delta_{\rm ub}}>586.9661,
   \qquad \Omega_{\rm allow}(112)>6.37
   \]
   (float `6.3750`); the odd block contributes `12.0838 δ` to `B` with lowest eigenvalue `7.016017`. This confirms report's pseudoscalar correction: report's K=84 “full SO(3)-invariant” basis was the parity-even (`P(G)`) sector only; the full SO(3) invariant ring also contains `d=det V` (`d²=det G`). Our engine independently reproduces report's K=34 (23 even + 11 odd) spectrum to `4.3×10^{-9}` and `B/δ=79.96` (`test_odd1.py`).

3. **`PROVED` (model + exact scaling): uniform-in-β failure for all `β≥0.092` in the local-chart constant-mode model.** Exact homogeneity `H_cl(β)≅β^{-1/3}H_cl(1)` (`V=β^{-1/3}U`) gives `λ_j(β;a)=β^{-1/3}λ_j(1;aβ^{-2/3})`. Using the exact rational K=84/K=112 certificate at `β0=23/250=0.092`, `X=2769/1250≥β0^{-1/3}`, exact alternating rational Taylor sums give
   \[
   B_{\rm lb}(\beta_0)/\delta_{\rm ub}=1.0352\ (K=84),\qquad 1.0355\ (K=112),
   \]
   hence `B(β)>δ` for every `β≥0.092`. Numeric crossing is `β_c≈0.09113` (K=84) / `0.09109` (K=112), improving report's certified K=28 threshold `0.102`. For `β≥0.21` the compact-quotient cutoff budget is inherited (`PROOF SKETCH WITH GAPS` only for the compactification/cutoff, not the local-chart min-max certificate).

4. **`PROVED` (conditional min-max comparison; inherited extension): added-potential allowance.** For any bounded SO(3)-invariant added potential `U` of oscillation `Ω`, min-max gives `θ(H_cl+U)≥e^{−Ω}B_K`, so `(B°)` still fails whenever `Ω<log(B_K/δ)`. Our certified allowances `>6.35` (K=84) and `>6.37` (K=112) strictly exceed the fixed fundamental-cell `V_nz` chart oscillation `3.374904` (`=√3π−Ω_1ℓ`, with the explicit bounded SO(3)-invariant clipping/dist extension of report/006/010) and even `√3π=5.441398`, as well as `Ω_1ℓ=2.066494`. The global range of `V_nz` and the noncommuting/nonzero-momentum determinant remain `NUMERICAL`/`OPEN` as in report; nothing here claims actual Wilson.

---

## 1. Exact engine and certifying inertia (`PROVED`)

**Moment engine.** For `V∈R^{3×3}` iid `N(0,σ²)`, `G=VV^T`, the integer recursion (`ritz_engine.mom_int`) is the Stein/Wishart identity
\[
\mathbb E[G_{ij}X]=3\sigma^2\delta_{ij}\mathbb E[X]+2\sigma^2\sum_l\mathbb E[(S_X)_{il}G_{jl}],
\]
matching brute-force 3D Wick enumeration; it reproduces earlier working reports K=4,K=7,K=28 eigenvalues. For rational `a=p/q` (q even) and `β=r/s`, all matrices are returned as exact integer symmetric matrices `S_int,H_int` with positive denominators `DS,DH` (`sm(m)=mom_int(m) q^{|m|}(4p)^{D_{\max}-|m|}=DS·E[m]`).

**Trial spaces.** Even: `F_P=P(G)e^{-aTrG}`, `S_ij=E[P_iP_j]`, `T_ij=E[Tr(N_i G N_j)]` with `N_i=qS_{P_i}-pP_iI`, `Pot_ij=E[P_iP_jW]`, assembled so `H/DH` equals `(1/(4β))K_even+βPot` with `K_even=4E[Tr(A_iGA_j)]`. Odd: `F_P=dP(G)e^{-aTrG}` (`d=det V`, `d²=E3=det G`); using `∇(dPe^{-aE1})=e^{-aE1}(P C+2dV A)` with `C=cof(V)`, `C^T V=dI`, `|C|²=E2=W(V)`, the physical kinetic integrand is
\[
E2\,P_iP_j+2E3(P_i\Tr A_j+P_j\Tr A_i)+4E3\Tr(A_iGA_j),
\]
with `A_i=S_{P_i}-aP_iI`; `S_odd=E[E3P_iP_j]`, `Pot_odd=E[E3P_iP_jW]`. `test_odd1.py` reproduces report's K=34 spectrum to `4.3e-9`.

**Fraction-free inertia certificate (`PROVED`).** For rational `μ=num/10^6`, let `A=10^6 DS H_int − num DH S_int` (integer symmetric, congruent to `H−μS`). Exact fraction-free symmetric elimination (Bareiss) with pivot sign tracking gives the inertia of `A` in `O(K^3)` big-integer operations with exact division; no floating-point value enters the inequality. If `n_-(A)≥j+1` then `λ_j<μ` (Sylvester law + Courant-Fischer). The implementation is checked against Fraction LDL^T on five integer test matrices; every certificate below passed exact-division and inertia checks (`checks.log`). This is the required fraction-free replacement for the Fraction LDL^T prototype noted `OPEN` in report.

### 1.1 Certified cluster bounds (`a=1, β=1`, `DEN=10^6`)

**Even K=84** (each `μ` is a certified strict upper bound on the listed multiplicity; cumulative count includes the ground state `λ0=3.274349`):

| r | mult | cum | μ_r certified | r | mult | cum | μ_r certified |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 5 | 6 | 4.833765 | 10 | 5 | 55 | 9.187782 |
| 2 | 1 | 7 | 5.265761 | 11 | 1 | 56 | 9.592131 |
| 3 | 9 | 16 | 6.594500 | 12 | 7 | 63 | 10.500002 |
| 4 | 5 | 21 | 6.791330 | 13 | 5 | 68 | 11.302991 |
| 5 | 1 | 22 | 7.021022 | 14 | 9 | 77 | 11.620805 |
| 6 | 5 | 27 | 7.955259 | 15 | 1 | 78 | 12.653130 |
| 7 | 1 | 28 | 8.033664 | 16 | 5 | 83 | 13.428882 |
| 8 | 13 | 41 | 8.625002 | 17 | 1 | 84 | 15.159952 |
| 9 | 9 | 50 | 9.034700 | | | | |

The 17 certified upper bounds sum to `B84_lb=7.01803458e-2`; exact `B84_lb/δ_ub=574.8823`, and exact rational `exp` upper bound proves `B84_lb/δ_ub>e^{6.35}`. `μ_1=966753/200000=4.833765` gives `λ1<4.833765<9<L` (since `δ<e^{-9}` verified exactly).

**Odd `det(V)·G_{≤2}`, K=28** (all 28 states contribute to `B` because `λ0^odd=7.016017` exceeds even ground):

| r | mult | cum | μ_r | r | mult | cum | μ_r |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0 | 1 | 1 | 7.016018 | 4 | 1 | 17 | 12.709753 |
| 1 | 5 | 6 | 9.249678 | 5 | 5 | 22 | 13.086993 |
| 2 | 1 | 7 | 9.919053 | 6 | 5 | 27 | 15.538333 |
| 3 | 9 | 16 | 12.500002 | 7 | 1 | 28 | 18.355182 |

Exact `B112_lb=B84_lb+B_odd_lb=7.16555033e-2`, `B112_lb/δ_ub=586.9661`, certified `>e^{6.37}`; `B_odd_lb/δ_ub=12.0838`.

**Exact β certificate.** With `β0=23/250`, `X=2769/1250` satisfies `X^3≥1/β0`; exact alternating Taylor lower bounds (`N=121`) on `Σ mult·e^{−X μ_r}` give `B_lb(β0)/δ_ub=1.0352` (K=84) and `1.0355` (K=112), both `>1`. By exact scaling `λ_j(β;a)=β^{-1/3}λ_j(1;aβ^{-2/3})`, the same certificate proves failure for all `β≥0.092`.

---

## 2. Red-team audit and integration

- **Inherited constants checked:** `δ=1.220777633837710763e-4`, `L=9.0108523115`, `λ1(K=84)=4.833764` (fivefold), `λ0=3.274349`, `B84/δ=574.88`, `Ω84=6.3542`, odd28 lowest `7.016017`. K=28 `a=1` reproduces `λ1=5.011562, B/δ=429.98, Ω=6.0637`; scaling `(β=1/8,a=1/4)` equals exactly `2×` `(β=1,a=1)` to `0.00e+00`.
- **Erratum carried forward:** report's “full SO(3)-invariant” K=84 is only the `P(G)` parity-even sector; report's `d=det V` odd sector raises the allowance from `>6.35` to `>6.37` and `B` by `12.08 δ`. report's numbers themselves are correct (reproduced).
- **report OPEN resolved:** exact fraction-free inertia + rational exp certification for K=84/112; report's K=34 and report's K=28 constants independently reproduced.
- **No overclaim:** compact-quotient cutoff below/at β=0.21 and nonperturbative Wilson `V_eff^{(s)}` remain as labelled; `V_nz` global range is inherited numerical (grid), not re-proved here; noncommuting one-loop determinant not evaluated here (`OPEN`).

---

## 3. Consumer bridge

The certified bounds strengthen C01's reduced-model decision: in the local-chart constant-mode model, `(B°)` fails for all `β≥0.092` with explicit rational margin, and no bounded SO(3)-invariant added potential with oscillation `<6.37` can lift it at `β=1` (in particular the fixed-cell `V_nz` clipping extension with oscillation `3.374904` cannot). For the principal-box programme this feeds `(B°)` negative side / `E` obstruction in the reduced model only: actual Wilson `(B°)`, `(B_tun)`, `E`, and compact-quotient transfer remain `OPEN`/`PROOF SKETCH WITH GAPS`. Reusable artifacts: exact Ritz/inertia engine `ritz_engine.py`, certificate generator `checks.py`, cluster list and 20 PASS log `checks.log`.

---

## 4. Reproduction

```sh
cd the working archive
python3 checks.py > checks.log      # 20 PASS / 0 FAIL, ~78 s
```
No external data, no network, pure Python 3 stdlib; all matrices and inequalities are exact integers/Fractions; floats only propose candidate `μ_j`, whose inertia is certified exactly.

---

**Labels:** `PROVED` for the finite-dimensional exact integer/rational Ritz matrices, inertia certificates, exact `B_K`, exact scaling and exact `β≥0.092` statement in the reduced constant-mode model; `PROVED` (conditional min-max) for the added-potential oscillation comparison; `NUMERICAL` for float eigen/root values and inherited `V_nz` range; `PROOF SKETCH WITH GAPS` for compact-quotient cutoff transfer; `OPEN` for actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, nonperturbative `V_eff^{(s)}`, and noncommuting one-loop determinant.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
