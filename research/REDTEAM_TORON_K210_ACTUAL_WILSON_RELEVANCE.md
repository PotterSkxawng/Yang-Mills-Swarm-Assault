# Adversarial audit: K≥210 toron Ritz certification and actual-Wilson relevance of the toron threshold

## Integrator card

- **Exact claims / labels.** (1) `PROVED` (certified computation, reduced constant-mode model): the K=210 degree-≤4 exact rational Ritz certificate survives independent re-derivation - 210 certified upper levels in blocks of dimensions 51+21+69+69, exact rational trace bound `B_210(1)/δ_ub > 680.710` at `X=1` (`>680.315` at the seed's conservative `X=10001/10000`), `Ω_allow(1) > log(680.710) > 6.523137`, and `(B°)` failure for every `β ≥ β0 := 125000000000000000/1416592183116442571 = 0.08823993…` (sharper than the seed's `883/10000=0.0883`). The K=238 (`a=6/5`) SO(2)-weight certificate also survives: `B_238(1)/δ_ub = 684.827802`, `Ω_allow(238,1)>6.528`; the K=210 (`a=6/5`) value `671.583488` is valid but strictly weaker than the `a=1` K=210 value. (2) `PROVED-CONDITIONAL` / `ERRATUM`: the toron threshold does **not** unconditionally control actual-Wilson `(B°)`, `(B_tun)` or `E`; exact K=210 threshold sharpenings are given below, and the strict escape-window constants require correcting the unspecified `o(1)` in the tuned coupling relation. (3) `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `(P_hol)`, `(P)`, nonperturbative `V_eff^(s)`, mass gap.
- **Scope.** All quantitative Ritz/oscillation results are statements about the reduced constant-mode/SO(3)-invariant torus Hamiltonian `H_cl(β)=-1/(4β)Δ_V+βW(V)` plus a bounded invariant potential `U`; transfer to actual Wilson is conditional on `(P_hol)+(P)` and remains `OPEN`.
- **Constants.** `δ_ub=122078/10^9`; `K=210 a=1`: `B_lb/δ_ub(1)=680.314243` at `X=10001/10000`, `680.710182` at `X=1`; exact thresholds: `Ω=0: β0=0.08823993…`; `Ω≤Ω_nz=3.374904: β0=0.25449776…`; `Ω≤Ω_1l=2.066495: β0=0.16229922…`; `Ω≤√3π=5.441399: β0=0.59195810…`; K=238 analogous thresholds `0.08838163` / `0.25492886`; escape-window factors improve from `0.4861` to `0.50407` (`Ω_nz`) and `0.7806` to `0.78858` (`Ω=0`).
- **Files.** `check_ham.py`, `audit_k210_inertia.py`, `thresholds.py`, `thresholds.log`, `audit_A.log`, `audit_B.log`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary.** Independent red-team audit confirms the exact K=210/K=238 Ritz certificates, sharpen their exact negative-β and oscillation thresholds, and corrects the quantifiers and constants in the claim that the toron threshold controls actual-Wilson `(B°)/(B_tun)/E`.
- **Opening exploited.** Seed exact K=210 S_3-block Sylvester certificate and K=238 SO(2)-weight certificate; seed min-max added-potential theorem and escape-window consumer bridge.
- **Ledger item moved.** Campaign C03 items L1 (K≥210 certification: independently confirmed and sharpened) and L4 (actual-Wilson relevance: quantifier audit, explicit errata, exact K=210 threshold sharpening, verdict `OPEN` unconditionally); feeds global bottleneck G3.

---

## 1. Method and independent checks

All work is in the slot directory; seed artifacts were read only and temporary clean re-runs were made in a scratch copy. Three independent checks were performed.

1. **Clean re-run of the two seed computation chains.** The K=210 `S_3`-block build (`probe_build.py → build_blocks.py → cert210.py → fast_exact.py`) reproduced the seed log bit-for-bit (`680.315562`, `1.002394` at `β=883/10000`, `0.989567` at `β=0.088`). The K=238 SO(2)-weight check (`certify_k210.py`, `checks.py`) reproduced `10 PASS / 0 FAIL`, direct-full-210 vs block-union `maxdiff=5.22e-12`, `B210_lb/δ_ub=671.583488`, `B238_lb/δ_ub=684.827802`.
2. **Own exact Sylvester inertia re-verification.** `audit_k210_inertia.py` implements an independent Fraction symmetric-congruence inertia routine. For the K=210 `a=1` package it verified every one of the 210 certified upper levels in all four blocks (`n_-(A)≥cum`; `PASS470 TOTAL certified upper levels: 210`, 57.3 s). For the K=238 `a=6/5` package it re-verified every bracket of all 36 even clusters and 8 odd clusters (`PASS467 TOTAL brackets verified`, 73.5 s).
3. **Own direct 9-variable Gaussian Hamiltonian check.** `check_ham.py` expands trial functions in the nine entries of `V`, applies `H=-(1/(4β))Δ_V+βW(V)` symbolically, and integrates the resulting polynomials against the exact Gaussian weight `e^{-2aTrG}`. It matches the seed matrix builders **exactly** for:
   - even sector `{1,G_00,G_01,W}`, `a=6/5`, `β=1` (engine `S,H` match);
   - odd sector `{det(V)·P}`, `a=6/5`, `β=1` (engine odd-sector `S,H` match, including all determinant cross terms);
   - even sector, `a=1`, `β=1` (the `a=1` K=210 engine `S,H` match);
   - the polynomial identity `det(V)^2=det(G)` holds exactly.
   This validates the Hamiltonian convention, kinetic/potential coefficients, Gaussian variance `1/(4a)`, and the previously less-audited odd-sector kinetic formula. Output: `OVERALL: ALL PASS`.

---

## 2. Audit of C03-L1 (K≥210 Ritz/interval certification)

### 2.1 What survives (confirmed)

- **K=210 `a=1` is a valid certified Ritz computation.** Basis: all 210 monomials of degree ≤4 in the six entries of `G=VVᵀ`; S_3-invariant decomposition into `51` (triv) + `21` (sign) + `69` (s11) + `69` (s22) dimensions; sum 210. Exact rational Sylvester inertia certifies every Ritz eigenvalue upper bound at `β=1`; exact rational alternating-Taylor lower bounds certify the trace. I independently re-verified all 210 inertias and recomputed the exact trace lower bound.
- **“210 / 209” is correct, not a gap.** The trace lower bound uses the 209 excited Ritz values (index `j=1..209`), dropping one ground state because the normalized trace `θ=Σ_{j≥1}e^{-(ε_j-ε_0)}` excludes the ground level; the certificate list still certifies all 210 levels. The text's `λ_209<22.5118209` and `count certified 210` are consistent.
- **Exact dilation scaling transfers the Ritz bounds to every `β>0`.** With `V=β^{-1/3}X`, `H_cl(β)=β^{-1/3}H_cl(1)` and `λ_j(β;a=β^{2/3})=β^{-1/3}λ_j(1;a=1)`. For any `β>0` and rational `X≥β^{-1/3}`, `E_j(β)≤β^{-1/3}λ_j(1)≤Xλ_j(1)<Xμ_j`. Thus the exact rational Ritz upper bounds exist for all `β>0` (this is the legitimate meaning of “across all beta sectors”). The **trace inequality** `B_210(β)>δ` is certified exactly for all `β≥β0`, and is not certified below `β0` by this trial space.
- **Sharper exact threshold.** Searching the rational grid `X=j/10^6` with the exact integer comparison gives `X_max=1123091/500000=2.246182`, hence
  \[
  \beta_0=\frac{1}{X_{\max}^3}=\frac{125000000000000000}{1416592183116442571}=0.08823993\ldots,
  \qquad B_{\rm lb}(X_{\max})/\delta_{\rm ub}=1.000002>1 .
  \]
  Therefore `(B°)` fails in the reduced local-chart model for every `β≥β0`. This strengthens the seed's `β≥883/10000=0.0883` (which remains a valid conservative certificate). The stated approximate `β_c≈0.08825` is consistent with `β_c≤0.08823993` only within its `≈10^{-5}` rounding; the seed's certified failure interval and its below-threshold non-certification statements are otherwise correct.
- **Oscillation allowance at `β=1`.** At `X=1`, `B_lb/δ_ub=680.710182`, so `Ω_allow(1)=log(B_lb/δ)>6.523137` (seed's conservative `X=10001/10000` gives `680.314243`, log `6.522555`, matching the reported `6.522557` after seed rounding). Hence any bounded SO(3)-invariant `U` with oscillation `<6.5231` cannot lift reduced-model `(B°)` at `β=1`.
- **K=238 (`a=6/5`) survives and gives the best certified `Ω_allow(1)`.** Re-verified: `B_238(1)/δ_ub=684.827802`, `Ω_allow>6.528` (exact recomputation gives `log(684.826475)>6.529165` at `X=1` with `δ_ub=122078/10^9`). The underlying trial space is the 210 even degree-≤4 functions at `a=6/5` plus 28 odd functions `det(V)·P(G)` with `deg P≤2`; the odd block is genuinely SO(3)-invariant and was independently validated by `check_ham.py`. The erratum to the earlier float reference is confirmed: the odd-sector ground contribution is `7.5637δ`, omitting it shifts `B_238/δ` from `~684.83` to `~677.3`; the certified ratio and `Ω` were not affected.
- **K=210 `a=6/5` is valid but weaker.** `671.583488` at `β=1` is a valid lower bound; it is dominated by K=210 `a=1` (`680.710182`). Consumers wanting K=210 thresholds should use the `a=1` certificate; K=238 gives the largest `Ω_allow(1)` but slightly weaker β thresholds than K=210 `a=1` for `Ω>0` (same reason: `a=6/5` shifts the Ritz spectrum upward at `X>1`).

### 2.2 Errata / caveats found in C03-L1

1. **Artifact availability (minor reproducibility erratum).** In the seed K=238 package directory the claimed `k210_cert.json` was not present; `checks.py` raises `FileNotFoundError` until `certify_k210.py` is run. After running `certify_k210.py` first, all `10` checks pass. (Our clean re-run took 36 s for `certify_k210.py` vs the seed's logged 9.5 s; this is timing only, no mathematical discrepancy.)
2. **Non-relocatable imports (minor).** Seed scripts use absolute paths to earlier seed engines; copying the scripts alone is insufficient without those engines. No mathematical effect.
3. **Scope wording.** `K≥210 across all beta sectors` must be read as: exact Ritz eigenvalue upper bounds transfer to all `β>0` by exact scaling, while the certified `(B°)`-failure inequality holds for `β≥β0=0.08823993…`. It does **not** prove actual-Wilson `(B°)` failure for any `β`, nor reduced-model failure for `β<β0`.

**C03-L1 verdict:** all substantive seed claims survive independent re-verification; two minor artifact/portability errata are recorded, and the exact threshold and trace constants are sharpened.

---

## 3. Audit of C03-L4 (actual-Wilson relevance of the toron/effective-potential threshold)

### 3.1 What the reduced-model min-max argument actually proves

Let the fixed-box constant-holonomy Hamiltonian in `s`-units be `H_hol = H_cl(β)+U` with `U` bounded measurable SO(3)-invariant and oscillation `Ω=sup U−inf U`, and let `ε_0≤ε_1≤…` be its spectrum. For any K-dimensional trial subspace with Ritz values `λ_1≤…≤λ_{K-1}` (excited, ground dropped), Courant-Fischer gives `ε_j≤λ_j+sup U` for `j<K` and `ε_0≥inf U`, hence with `θ(s)=Σ_{j≥1}e^{-s(E_j-E_0)}=Σ_{j≥1}e^{-(ε_j-ε_0)}`,
\[
\theta(s)\ge e^{-\Omega}B_K(\beta),\qquad s(E_j-E_0)\le \beta^{-1/3}\lambda_j(1)+\Omega .
\]
The argument is internally valid (it was re-derived line by line; no circular use of the conclusion). Two precision points: (i) `(B°): X=log(1+Σ_{j≥1}e^{-sE_j})≤1/8192 ⇔ θ≤δ` holds when the ground energy is normalized to `E_0=0`; in the unnormalized definition `θ` must be defined with `E_j−E_0`, otherwise the stated equivalence is off by `e^{sE_0}`. In the transfer-operator definition `R=T/λ_max(T)` the normalization is exact. (ii) `B_K` is a **sufficient** obstruction: if `Ω≥log(B_K(β)/δ)` the bound is inconclusive; `Ω_allow(β)=log(B_K(β)/δ)` is a K-dependent lower bound on the true critical oscillation, not the exact threshold.

### 3.2 Sharper exact thresholds from K=210 (`a=1`)

Using the re-verified K=210 `a=1` certified upper bounds and exact directed-rounding `e^{-Ω}` lower bounds (for rational upper bounds on `Ω`: `Ω_nz≤3.374904`, `Ω_1l≤2.066495`, `√3π≤5.441399`), exact rational certificates at `X=j/10^6` give:

| oscillation bound | K=210 `a=1` certified `β0` (all `β≥β0` fail reduced-model `(B°)`) | K=238 `a=6/5` `β0` (for comparison) | old K=84 reference |
|---|---:|---:|---:|
| `Ω=0` | `125000000000000000/1416592183116442571 = 0.08823993…` | `0.08838163…` | `0.092` |
| `Ω≤Ω_1l=2.066495` | `0.16229922…` | `0.16259146…` | not in older bridge |
| `Ω≤Ω_nz=3.374904` | `125000000000000000/491163466332302973 = 0.25449776…` | `0.25492886…` | `0.268` |
| `Ω≤√3π=5.441399` | `0.59195810…` | `0.59197152…` | not in older bridge |

Each exact `β0` is `1/X_max^3` for the largest grid `X_max` at which the exact rational inequality `e^{-Ω}B_lb(X)>δ_ub` holds (ratio at `X_max` is `1.000001-1.000005`). These are exact sufficient thresholds; the true (transcendental) roots are slightly below them. The `Ω=0` and `Ω_nz` thresholds strictly improve the older K=84 constants.

**Escape-window consequence (conditional).** Under `(P)+(P_hol)` with `Ω≤Ω_nz=3.374904`, a witness box for `(B_tun)` must satisfy `β_eff(s)<0.25449776…` (rather than `<0.268`). With the tuned one-loop relation `β_eff(s)=c1(C(h)−log s)`, `c1=11/(3π^2)=0.3715110067…`, this gives
\[
s > e^{C(h)}e^{-\beta_0/c_1} = 0.504073\ldots\,e^{C(h)}
\quad(\Omega\le\Omega_{nz}),
\qquad
s > 0.788584\ldots\,e^{C(h)}
\quad(\Omega=0),
\]
improving the older factors `0.486082` and `0.780643`. Equivalently, no collection of reduced-model failures at `β_eff≥0.2545` (or `≥0.08824` for `Ω=0`) can refute `(B_tun)`; the load-bearing missing lemma remains a uniform large-box/`β_eff<0.2545` obstruction. If the inherited dyadic consumer theorem `E⇒(B°)` at `T1=2048ℓ0` is assumed with its cited hypotheses, then `E` forces `β_eff(2048ℓ0)<0.25449776…`; if a proposed `ℓ0` has `β_eff(2048ℓ0)≥0.25449776…`, then `E` is refuted under `(P_hol)+(P)+Ω≤3.374904`. The constants `2048` and `2/137` were not re-derived here; this arrow is `PROVED-CONDITIONAL` on the cited consumer chain.

### 3.3 Explicit errata / obstructions in the C03-L4 claims

1. **`o(1)` inversion erratum (strict constants).** The tuned trajectory is `β_eff(s)=c1(C(h)−log s)+o(1)`. Inverting gives `s=exp(C(h)−β_eff(s)/c1)\exp(o(1)/c1)`, so a witness box obeys `s ≥ \exp(C(h)−β_0/c1)(1+o(1))`, or the strict bound `s>e^{C(h)}e^{-β_0/c1}` only if `β_eff(s)=c1(C(h)−log s)` is imposed exactly or the `o(1)` is absorbed (e.g. `s>(1−ε)e^{C(h)}e^{-β_0/c1}` for large `s`). The older strict `s>0.4861 e^{C(h)}` and the new `s>0.50407 e^{C(h)}` are therefore correct only in that exact-relation/large-`s` sense; with an unspecified `o(1)` the strict inequality is not a theorem as written.
2. **`(B°)⇔θ≤δ` normalization erratum (clarification).** As noted in §3.1, `X=log(1+Σ_{j≥1}e^{-sE_j})` equals `log(1+θ)` only when `E_0=0` (true for the normalized transfer operator); for `H_cl+U` with `E_0≠0`, use `θ=Σ_{j≥1}e^{-s(E_j−E_0)}`. The min-max proof handles `E_0` correctly via `ε_0≥inf U`, so no constant changes, but the definition should be stated explicitly.
3. **Box-level failure ≠ `(B_tun)` failure (quantifier obstruction).** `(B_tun)` is `∃s>0 ∀N≫1: X_N(s)≤1/8192`, whereas the Ritz obstruction is at a single fixed box `s` with `β_eff(s)≥β0`. Because `β_eff(s)` decreases with `s`, the existential witness can escape to the large-box window `β_eff<β0`; conversely, abstract positive spectral families (already in the seed bridge) show that box-level pass/fail data in the window cannot decide `(B_tun)`. The threshold therefore does not control `(B_tun)` in either direction without a uniform large-box lemma.
4. **Circularity / conditionality of `(P_hol)`.** The Hamiltonian `H_cl(β_eff(s))+U` with common running coupling and bounded SO(3)-invariant `U` is an assumption `(P_hol)`, not a proved feature of actual 4D SU(2) Wilson. Actual verification of `(P_hol)`, `(P)`, the 9D nonperiodic compactification/cutoff, and the noncommuting one-loop determinant (oscillation could exceed `6.523`) remain `OPEN`. No step of this audit closes actual Wilson `(B°)`, `(B_tun)`, `E`, or the mass gap.
5. **K-dependence of the threshold.** `Ω_allow(β)` is monotone increasing in the trial-space size K; `6.5231` at `β=1` (K=210 `a=1`) and `6.528` (K=238 `a=6/5`) are lower bounds on the exact reduced-model critical oscillation. The statement “threshold controls `(B°)`” is one-sided (failure when `Ω<Ω_allow`), not an iff.

**C03-L4 verdict:** the reduced-model conditional theorem survives, exact K=210 thresholds and escape-window constants are sharpened, two precision errata (the `o(1)` strict inversion and the ground-energy normalization) are issued, and every unconditional actual-Wilson reading is rejected: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, mass gap remain `OPEN`.

---

## 4. Files and reproducibility

- `check_ham.py` - independent 9-variable exact Gaussian Hamiltonian check of even/odd seed matrix builders and `det(V)^2=det(G)`. Run `python3 check_ham.py` (`OVERALL: ALL PASS`).
- `audit_k210_inertia.py` - independent exact Fraction Sylvester inertia re-verification for all 210 K=210 levels and all 44 K=238 cluster brackets. Outputs `audit_A.log`, `audit_B.log` (both PASS).
- `thresholds.py` - exact directed-rounding trace lower bounds and threshold search; output `thresholds.log` (all constants in this report).
- Seeded clean re-runs were made in temporary scratch copies (K=210 chain reproduced seed log exactly; K=238 chain reproduced `10 PASS / 0 FAIL`).

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
