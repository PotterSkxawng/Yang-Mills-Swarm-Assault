# Adversarial exact audit of coherence, fibre-margin, and SDPI bridge lemmas

**Public summary.** An independent exact-arithmetic red-team audit of the 4D straight-path product-Gaussian coherence testbed, finite-dimensional fibre/SDPI block lemmas, and a 1D Z2 finite-group block testbed. The audit resolves an internal status conflict by confirming the product-Gaussian weighted coherence constant K_W^* = 2, records three precise errata, independently reproduces the sharp fibre/SDPI constants and finite-group spectra, and classifies the load-bearing bridge lemmas. Every actual 4D SU(2) Wilson target remains open; no testbed or block-algebra result is presented as a Wilson theorem.

## 1. Headline verdicts

1. **K_W^* = 2 survives, and the conflicting "open" record is stale.** In the product-Gaussian testbed, for every finite support, multiplicities m_e >= 1, even n' >= 2, and mean-zero coarse g,
   `R_w(g) <= 2n'/(n'+3) < 2`.
   The proof uses the termwise bound, the denominator bound, and the incidence inequality `C(n'-1) <= 8 N_I`, which is validated line by line. The 8-edge two-shell star attains `R_w = 2n'/(n'+8) -> 2`, so the constant 2 is sharp and not attained. Earlier claims that sharp K_W is open in `[2, infinity)` are superseded.
2. **Erratum: a stale 4-star witness.** A parenthetical in the K_W = 2 proof cites `1048591/1572608 > 2/3` for the 4-star at n' = 4. That is the retracted pre-correction numerator. The corrected value is `1044495/1572608`, and `1044495/1572608 < 2/3`. The example is invalid; the upper-bound proof is unaffected. Exhaustive small-support checks at n' = 4 (max `11911/22496`) and random checks (max `6/11`) stay below the 8-star lower value 2/3.
3. **Erratum: "K_W = 2 equivalently L(g) <= 2/n'" is not an equivalence.** Since `R_w = R_coh L / n'^2`, the condition `L <= 2/n'` together with `R_coh <= n'^3` implies `R_w <= 2`, but the converse does not follow when `R_coh < n'^3`. The weighted-constant theorem proves `R_w < 2`; it does not prove the stronger all-g statement `L <= 2/n'`.
4. **Coherence testbeds survive.** Exact full-Gram enumeration reproduces the corrected 4-star laws at n' = 4,6,8; the 8-edge star laws at n' = 4,6,8,10 (`R_coh = n'^3`, `L = 2/(n'+8)`, `R_w = 2n'/(n'+8)`, so `L > 1/n'` exactly for n' > 8); the collinear boundary at n' = 2 (`R_coh = 24/11`, `L = 11/60`, `R_w = 1/10`); and single-edge ratios. The anti-correlated fair-half-bit model gives `R_coh/n'^3 = 2(1-2a)` (`= 3/2` at a = 1/8), and the dense reflection-positive common-mode Gaussian gives `720/47` at N = 16, V = 1 and grows linearly in N (`12096/191` at N = 64, V = 1).
5. **Fibre and SDPI block lemmas survive.** Exact rational arithmetic confirms:
   - The q-criterion `q = n'^2 kappa / W in [0, alpha_D]`, fibre margin is sufficient but not necessary (`n' = 4, A = 1, C = (0,1/16), D = diag(1/100,1)`: `W = 1/16`, `kappa = 1/256`, `q = 1`, `alpha_D = 100`), and the two-sided Schur bracket `alpha_D <= alpha_SDPI <= alpha_D/(1-kappa)`.
   - Tight block `A = D = 1/2`, `C^2 = 1/512`, `n' = 16`: `W = 1`, `kappa = 1/128`, `alpha_D = 2`, `alpha_SDPI = 256/127 = alpha_D/(1-kappa)`.
   - Unbounded-gap family `T_c = [[1,c],[c,1]]`: `alpha_D = 1`, `kappa = c^2`, `alpha_SDPI = 1/(1-c^2)` (`100/19, 10000/199, 1000000/1999` at c = 9/10, 99/100, 999/1000).
   - Cross-leakage `delta^2 <= alpha beta kappa`, scalar extremizer `(alpha, beta0, kappa, beta, delta^2) = (1, 11/10, 1/10, 11/9, 11/90)` with `C_B* = 77/60` (exact PSD singular Loewner matrix), general-block strict Schur `beta = 2 < 8/3`, and non-scalar Gram gap `beta(2) = 6/5 < 60/49` (gap 6/245).
   - Exact threshold brackets `0.59417 < K_1^{*,ex} < 0.59418` and `2.0834 < K_1** < 2.0835`, certified by rational partial sums with geometric tail bounds.
   - Level-dependent recurrence `U_0 = 2`, `U_j` the larger root of `U_j^2 - [u0 + U_{j-1} a_j(1+c_j)] U_j + U_{j-1} a_j u0 = 0`: benchmark `U_1 = (5+sqrt17)/2`, `U = 8.5744777792...`, `1/U = 0.1166251783...` (in `(0.1166251783, 0.1166251784)`), and p = 2 benchmark `1/U = 0.2952739208...`.
6. **Finite-group 1D Z2 block testbed survives.** Exact nullity and trace certificates on the 16-dimensional fine configuration space verify the claimed spectra: `spec(A) = {1^2, (3/2)^2, 7/4, 2^3}`, `spec(D_block) = {1^2, 3/2, 7/4, 2^3}`, `spec(S_V) = {1^2, 3/2, 12/7, 2^3}`, `B` rank 1 with `spec(B) = {0^6, 1/28}`, `D^{-1}B` spectrum `{0^6, 1/49}`, hence `W = 1/7`, `kappa = 1/49`, `alpha_D = alpha_SDPI = 1`, sandwich `1/56 < 1/49 < 1/28`, Schur bracket `1 = 1 <= 49/48`.

## 2. Reproducibility

The bundled `redteam.py` (pure Python 3 standard library, exact Fraction arithmetic with Decimal only for printed high-precision constants, deterministic, reads no files) runs to `TOTAL PASS=141 FAIL=0`; the output is in `redteam.log`. It is a clean-room implementation that does not import prior engines. All computations are scoped to the product-Gaussian testbed, finite-dimensional block algebra, the Z2 finite-group testbed, or exact constant replay. Actual 4D SU(2) Wilson coherence, uniform fibre margin, SDPI Gram bounds `(M1)-(M4)`, all-tori `(H1)`, `BP_loc`, the continuum limit, and the mass gap remain open.

## 3. Scope warning

No result in this note is an actual 4D SU(2) Wilson theorem, continuum construction, mass-gap proof, or Clay claim. The counterexamples are model-class or block-class witnesses whose role is to delimit the hypotheses of the bridge lemmas.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
