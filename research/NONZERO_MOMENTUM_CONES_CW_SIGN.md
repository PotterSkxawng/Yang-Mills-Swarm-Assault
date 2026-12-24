# Nonzero-momentum resonances, non-uniform cone slopes, and the sign of the W-counterterm in the reduced toron model

**Labels:** `PROVED`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below concerns the reduced constant-mode / flat-chart 9D torus quantum mechanics, the adjoint fiber operator `L_k(A)`, or the reduced-model `(B°)` trace test. **Actual 4D SU(2) Wilson `(B°)/(B_tun)/E`, the nonperturbative effective potential, and the mass gap remain `OPEN`; no actual-Wilson claim is made.**

## Summary

A boundary-case audit of the accepted constant-mode and adjoint one-loop reductions produces three corrections and one boundary theorem, with exact rational certificates:

1. **`PROVED`; `COUNTEREXAMPLE`/`ERRATUM` - nonzero-momentum zero modes.** `L_k(A)=Σ_j(k_jI−B_j)²` with `B_j=i ad_{A_j}` is **not** positive definite for nonzero momentum `k`. On the commuting cone `A_j=α_je_3`, its eigenvalues are `Σ_j(k_j∓2α_j)²` on `e_1±ie_2` and `k²` on `e_3`. Hence `ker L_k≠{0}` exactly at the rational resonances `α=±k/2`. Explicit rational witness: `A_1=(1/2)e_3, A_2=A_3=0, k=(1,0,0)` gives `L_k(e_1+ie_2)=0`, `L_k(e_1−ie_2)=4(e_1−ie_2)`, `L_ke_3=e_3`; exact spectrum `{0,1,4}`. Consequently the literal Casimir sum has conical cusps from every resonant `k≠0` mode, not only from `k=0`; the claim that `k≠0` terms are analytic across the commuting locus is false. In a compact Weyl cell the resonances are the rational grid `k/2` (`|k_j|≤2π`), including physical noncentral holonomies such as `α=(1/2,0,0)`; in the principal-box continuum limit these soft-mode surfaces accumulate at `θ=0` and obstruct a smooth bounded nonzero-mode potential.

2. **`PROVED` - non-uniform `k=0` cone slope at the identity holonomy.** At any nonzero commuting base `A_j=α_je_3` perturbed by `A_j(t)=α_je_3+tz_j` in the tilt gauge `Σα_jz_j=0`, `e_3` is an exact eigenvector of `L_0` with eigenvalue `λ_C=4t²S_z`, `S_z=Σ|z_j|²`, so the conical term is `|t|√S_z`, independent of `α`. At the identity `A=tZ`, all three eigenvalues are `4t²(S_Z−σ_k²)` (`σ_k²` squared singular values of the 3×3 row matrix `Z`, `S_Z=Tr Z^TZ`), giving slope `c(Z)=Σ_k√(S_Z−σ_k²)` with `2√S_Z≤c(Z)≤√6√S_Z` (rank-1 / equal singular value endpoints). For the 3-vector example `z_1=(1,0,0), z_2=(0,1,0), z_3=(−1,−1,0)` one has `c(Z)=3+√3≈4.732`, while along `α=ε(1,1,1)` the slope for every `ε>0` is `√S_Z=2`. Thus `lim_{ε→0} slope_ε=2≠3+√3=slope_0`: the conical term is a direction-dependent homogeneous norm, not a universal `2|t|` cone.

3. **`PROVED` (existence), `NUMERICAL` (threshold); `COUNTEREXAMPLE`/`ERRATUM` - positive `cW` lifts `(B°)`.** The exact rescaling identity `H_cl(β)+cW=(β'/β)H_cl(β')`, `β'=√(β(β+c))`, composed with `H_cl(β')=β'^{−1/3}H_cl(1)` yields at `β=1`
   `H_cl(1)+cW=(1+c)^{1/3}H_cl(1)`.
   Thus every eigenvalue is multiplied by `(1+c)^{1/3}`, and `θ_c=Σ_{j≥1}e^{−(1+c)^{1/3}E_j(1)}→0` monotonically as `c→∞`. Therefore positive `cW` **does** lift `(B°)` for all sufficiently large `c`, contrary to the claim that finite `cW` never lifts it. The objective-free-rotor trial lower bound `6e^{−1/4}+8e^{−3/4}=8.4517` is invalid: states supported on the commuting torus are not in the `H¹` domain, and smoothing costs transverse zero-point energy `≥2√(1+c)|α|`, which grows without bound. On the compact quotient the analogue with `cU_R` obeys the same rescaling identity and again decays. Certified exact bounds from the a=1 K=238 Ritz brackets (ground state omitted) reproduce `B_lb/δ_ub=692.795200` at `c=0`, and give `B_lb/δ_ub=653.8286>1` at `c=3/100`, so failure persists there even though `osc(cW)=3π⁴·0.03=8.7668>6.543111` exceeds the min-max allowance: the allowance is sufficient, not sharp. A numerical cluster-mean  puts the crossing at `c_*≈20.48` (`NUMERICAL`).

4. **Surviving statements.** The `E_harm(α)=2|α|` non-periodicity and Weyl-alcove oscillation `2√3π=10.8828` stand (it is an internal transverse ground energy, not an independent added potential, and exceeding the min-max allowance does not imply lift). The invariant ring `R[V]^{SO(3)}=R[G]⊕det V·R[G]` with odd `det V` sector stands. The lift-fiber algebra, `k=0` spectra (`π²diag(1,2,1)` vs `π²diag(25,26,1)`, determinant ratio 325), and the local heat-kernel coefficient `a_2=−(16/3)W(A)` stand as local algebraic/heat-coefficient statements. The `k=0` kernel classification `ker L_0={X:A_j×X=0}` stands; only the assertion that the conical term is isolated at `k=0` fails.

## Reproducibility

Pure Python 3 standard library, deterministic, exact rational/complex-rational arithmetic; 39 PASS / 0 FAIL. Checks cover exact brackets (`δ`, `√3π`), `L_0` spectra and cone bounds, the non-uniform identity-holonomy slope, exact nonzero-momentum kernels and the `L_k` matrix identity, the perfect-cube scaling witness, certified Ritz lower bounds at `a=1` and `c=3/100`, and robustness identities.

## Scope

All statements are reduced constant-mode / flat-chart / adjoint one-loop model results and reduced-model `(B°)` statements. No actual 4D SU(2) Wilson theorem, counterexample, or mass-gap implication is claimed; actual Wilson remains `OPEN`.

## Credit

Internal model inputs only; no external code or data used. Pure Python 3 standard library.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
