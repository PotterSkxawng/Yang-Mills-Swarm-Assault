# report - Formalization/Reproducibility 1: exact rational Ritz core for the constant-mode toron model

**Slot:** report (Campaign C01, F1) · **Wave:** report · **Date:** 2026-12-23
**Scope:** reduced constant-mode toron Hamiltonian `H_cl(beta) = -(1/(4 beta)) Delta_V + beta W(V)`, `W(V)=sum_{i<j}|v_i x v_j|^2 = 1/2[(Tr G)^2 - Tr G^2]`, `G=VV^T`, trial functions `P(G) exp(-a Tr G)`. This is a local-chart reduced-model result; actual 4D SU(2) Wilson remains `OPEN`.

## 0. Result

1. **Certified rational K=4 core (`PROVED` finite algebra; `PROVED-CONDITIONAL` reduced-model implication).** The exact rational generalized Ritz pencil for the invariant basis `{1, e1, e2, e1^2}` (`e1=Tr G`, `e2=Tr G^2`) at `beta=21/100`, `a=31/100` has exact rational upper bounds on the three excited generalized eigenvalues:
   - `mu_1 = 111773/12500 = 8.94184` with exact Sylvester inertia `n_-(H - mu_1 S) = 2`;
   - `mu_2 = 12385987/1000000 = 12.385987` with `n_-(H - mu_2 S) = 3`;
   - `mu_3 = 18928947/1000000 = 18.928947` with `n_-(H - mu_3 S) = 4`.
   Float diagonalisation gives `(5.539970, 8.941839, 12.385986, 18.928945)` and reproduces the earlier working reports table `(5.5400, 8.9418, 12.386, 18.929)`.
2. **Exact `(B^circ)` failure for all `beta >= 0.21` in the reduced model.** With the rational bracket `delta = exp(1/8192)-1`, `122077/10^9 < delta_lb < delta < delta_ub = 122078/10^9`, and the odd alternating Taylor lower bound `exp(-y) >= sum_{n=0}^{101} (-y)^n/n!`, exact rational arithmetic gives
   `B_4 >= exp(-mu_1) + exp(-mu_2) + exp(-mu_3) = 1.349828704916e-4 > delta_ub`,
   ratio `B_4 / delta_ub = 1.105710 > 1`.
   By the exact scaling law `H_cl(beta) = beta^{-1/3} H_cl(1)` (`V=beta^{-1/3}X`, `a(beta)=beta^{2/3}a_0`) and positivity of the Ritz eigenvalues, `B_4(beta)` is increasing in `beta`; hence `theta_cl(beta) >= B_4(beta) > delta` for every `beta >= 0.21` (local-chart constant-mode model). No floating-point number enters any inequality: floats only propose rational `mu_j`, and exact `Fraction` LDL^T inertia verifies each count.
3. **Exact K=4 check at `beta=1, a=6/5`.** Certified `mu_1=5454989/10^6` (`n_-=2`), `mu_2=920187/125000` (`n_-=3`), `mu_3=8688707/10^6` (`n_-=4`); eigenvalues `(3.280924, 5.454987, 7.361494, 8.688705)` match report `(3.2809, 5.4550, 7.3615, 8.6887)`.
4. **Reproducibility package.** `cert_core.py` is pure Python 3 stdlib, deterministic, reads no files: it builds exact integer Wishart moments (degree `<=2` checked against direct 3-column Wick expansion: 0/28 mismatches), exact integer Ritz matrices `S_int,T_int,Pot_int`, exact rational `Fraction` LDL^T inertia certificates, rational `mu_j`, the rational `delta` bracket, and the rational Taylor lower bound. `cert_core.log` is the captured run (EXIT 0). Runtime ~5 s.
5. **Formalization/audit status.** The finite arithmetic core is fully machine-checkable in the exact-rational script above. A Lean/Mathlib check of the spectral bridge is not available in this workspace: `lean/.lake` is 190 MB (Mathlib oleans absent; `YM/Test.lean` fails `unknown module prefix Mathlib`), while Init-only files run (e.g. `YM/report/SDPIGram.lean` compiled earlier). No new Lean theorem is claimed kernel-checked; the spectral bridge used is the standard Courant-Fischer/min-max theorem (`theta >= e^{-Omega} B_K`) and is stated as a classical analytic step, not as Lean output. Grep audit of `lean/YM` finds comments mentioning `sorry/axiom` and the declared target placeholder in `ChallengeV02/YMChallengeV02.lean`; no new axiom/sorry is introduced by this slot.

## 1. Exact certificate data and method

**Model and basis.** `G=VV^T`, `V in R^{3x3}`, `|F|^2 prop exp(-2a Tr G)` gives `3x3` Wishart `G` with scale `sigma^2=1/(4a)`. Exact moments `E[prod G_v] in Z * sigma^{2 deg}` come from the integer recursion in `cert_core.py` (`mom_int`). Basis polynomials: `{1, e1=Tr G, e2=Tr G^2, e1^2}`.

**Exact scaled matrices.** With `a=p/q` (`q` even) and rational `beta=r/s`, `cert_core.py` builds integer `S_int, T_int, Pot_int` and positive denominators `DS,DH` (`Dmax=6` for degree `<=2` basis), with `S=S_int/DS`, `H=H_int/DH` for `H_cl = (1/(4 beta))(-Delta) + beta W`. At `beta=21/100, a=31/100`: `DS=3635215077376`, `DH=76339516624896000000`; after common integer reduction, `S` has denominator `923521` and `H` denominator `24850103068`. At `beta=1, a=6/5`: denominators `36864` and `53084160` for the reduced matrices.

**Inertia.** For a rational `mu`, `A = H - mu S` is formed in exact `Fraction` arithmetic and factorised as `P L D L^T P^T` (symmetric LDL^T with exact pivoting). `n_-` is the number of negative diagonal entries of `D`; `n_-(A) >= j+1` proves `lambda_j(H,S) < mu` by Sylvester's law of inertia. The exact counts `(n_-,n_+,n_0)` at `beta=21/100` are `(2,2,0)`, `(3,1,0)`, `(4,0,0)`; at `beta=1, a=6/5` they are the same. The rational pairings and triangle inequalities are checked in exact `Fraction` arithmetic; `B_4/delta_ub = 1.105710` at `beta=0.21` and `B_4/delta_ub = 45.824` at `beta=1`.

**Exact Taylor bound.** For odd `N=101`, `exp(-y) >= sum_{n=0}^{N}(-y)^n/n!` for every `y>=0` (alternating Taylor series, positive first omitted term); applied with rational `y=mu_j` (or `y=X mu_j` for all-beta scaling). The rational sum is compared to `delta_ub=122078/10^9`.

## 2. Inherited constants and errata audit

- Verified independently in exact arithmetic: moment recursion vs brute Wick (0/28); report K=4 eigenvalues at `beta=1,a=1.2` and `beta=0.21,a=0.31` (table reproduced to printed digits); rational `delta` bracket; `B_4/delta=41.60` at `beta=1` and `1.106` at `beta=0.21`.
- Quoted and used correctly: report exact scaling `H_cl(beta)=beta^{-1/3}H_cl(1)` and local-chart all-`beta>=0.21` K=10 certificate (not re-formalized here); report corrections (logarithmic Ritz threshold, not linear; zero-flux/free-rotor thresholds `0.0247291026 / 0.0989164105`); report/365 `V_nz` fixed-cell oscillation `3.374903942`; report K=28 full-`G` allowance `6.0751` (report full-`G` basis supersedes symmetric subspace bases). These are reduced-model statements, not actual-Wilson results.
- No actual 4D SU(2) Wilson claim; no breakthrough claim is made.

## 3. Consumer bridge

For the reduced constant-mode model with any bounded `SO(3)`-invariant added potential `U` of dimensionless oscillation `Omega`, min-max gives `theta >= e^{-Omega} B_K(beta)`; hence `Omega < log(B_K(beta)/delta)` forces failure of `(B^circ)` in that reduced model. At `beta=0.21`, our K=4 certificate gives `B_4/delta=1.105710`, so the allowance is `Omega_allow(4,0.21) = log(1.105710) = 0.10049`. This is a rational-core certification of the reduced-model obstruction only; the actual Wilson `(B^circ)/(B_tun)/E`, nonperturbative `V_eff`, compact-quotient cutoff, and SO(3) extension of `V_nz` remain `OPEN`.

## 4. Files and labels

Files: `REPORT.md`, `cert_core.py`, `cert_core.log`. Run:
`cd the working archive && python3 cert_core.py > cert_core.log` (exit 0, ~5 s).
**Labels.** `PROVED` finite rational algebra and inertia/Taylor certificates for K=4 at `beta=0.21` and `beta=1`; `PROVED-CONDITIONAL` failure of the reduced constant-mode `(B^circ)` for all `beta>=0.21` under the principal holonomy/constant-mode reduction; `OPEN` actual 4D SU(2) Wilson, nonperturbative `V_eff`, compact-quotient chart gluing, canonical `SO(3)` extension, noncommuting determinants. Credits: internal report `TORON_QUANTUM`, report, report, report, report, report; report independent rerun (cross-check only); external survey as in report (no external theorem used).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
