# REPORT - Exact-limit constant for the 4D Maxwell second-chaos obstruction on the mass-gap routeI / H2 chain

## Integrator card

- **Exact claims / labels.**
  1. `PROVED` (exact finite-dimensional algebra): for the 4D `n'=4` local-cube lattice-Maxwell cycle Green form, the `q→0` coefficient `C_2 := lim_{q→0} q_4(q e_4)_{11}/q^2` is the **rational** number `C_2 = v^T B^{-1} v / 4^4`, where `B = Q^T A Q` is the symmetric positive-definite `513×513` integer matrix (`E=1024` edges, `V=512` touched vertices, `2304` curl plaquettes), `Q` is an integer fundamental-cycle basis, and `v = Q^T (x_4 1_{dir=1}) ∈ Z^{513}`. The expansion `b_1(q e_4)= i q v + O(q^2)` proves the identity.
  2. `NUMERICAL` (double Cholesky + exact rational residual certificate): `C_2 = 0.154987984680946...`, inside the rational bracket `[15498798468/10^11, 15498798469/10^11]`; exact rational residual `||v-Bx||^2 = 7.402e-25`, inverse-power spectral scale `λ_min(B) ≈ 3.45 > 3`, so the energy error is `< 2.5e-25`. Direct evaluation reproduces `q_4(qe_4)_{11}/q^2 = 0.154981048372, 0.154986250573, 0.154987915316` at `q=0.01, 0.005, 0.001`, and Richardson extrapolation from `q=0.001, 0.0005` gives `0.154987984681`, matching the analytic limit.
  3. `PROVED` (rational π/C interval arithmetic): `c_1 = 29/(24π^2 C_2) = 0.7899306763... ∈ [0.789930676321, 0.789930676372]` and the second-chaos coefficient `K = c_1^2 = 0.6239904734... ∈ [0.623990473393, 0.623990473474]`.
  4. `ERRATUM`: the inherited constants `C_2=0.154981...`, `c_1=0.789966...`, `K=0.624046...` are values at `q=0.01`, not the `q→0` limit; propagated `K=0.624046` overstates the sharp asymptotic coefficient by `5.5855×10^-5`. The intermediate "corrected q→0" value `C_2=0.1549879153...`, `c_1=0.78993103` is still the `q=0.001` finite-difference value (difference `6.94×10^-8` in `C_2`, `5.6×10^-7` in `K`); the exact limit above is the sharpened constant.
- **Scope.** Constrained massless linearised 4D lattice-Maxwell Gaussian straight-path class only (first chaos and gauge-invariant second chaos). This is a model-class obstruction to `L`-uniform `C_A`: no `L`-uniform first-/all-chaos `(C_A,C_B)` exists at fixed cube size. It does **not** refute actual 4D SU(2) Wilson diagonal `(H2)`; the actual-Wilson `(H2)_diag` leaf remains `OPEN`.
- **Constants.** `C_2 = 0.154987984680946...` (exact rational `v^T B^{-1}v/256`, bracket `[0.15498798468, 0.15498798469]`); `c_1 = 29/(24π² C_2) = 0.789930676...`; `K = (29/(24π² C_2))² = 0.623990473...`; old finite-`q` proxies `0.154981048372` (`q=0.01`) and `0.154987915316` (`q=0.001`); residual norm² `7.402e-25`; `K_old - K_true = 5.5855e-5`; `(29/24)² = 841/576`.
- **Files.** `CLAIM.md`, `REPORT.md`, `solve_exact.py`, `checks.py`, `checks.log` (`SUMMARY PASS=33 FAIL=0 TOTAL=33`).
- **One-line public summary.** A finite-dimensional exact reduction and independent computation fix the `q→0` local-cube Maxwell constant to `C_2=0.15498798468...`, sharpening the constrained second-chaos `C_A` obstruction to `0.623990473... L^4` and correcting two inherited finite-`q` numerical constants.
- **Opening exploited.** Conflicting constants quoted for the same Wall-II/H2 constrained-class counterexample: earlier report and `H2_COUNTEREXAMPLE` use `C_2=0.154981...`, `c_1=0.789966...`, `K=0.624046...`, while `MAXWELL_ALLCHAOS` reports a "corrected q→0" `C_2=0.1549879153`, `c_1=0.78993103`; neither is the exact limit and no certificate existed.
- **Ledger item moved.** Campaign C22 items **C22-L3** (sharpened obstruction constant in the mass-gap routeI/H2 chain; constrained model class only) and **C22-L7** (corrected theorem-card constant and erratum adjudication). Actual-Wilson `(H2)_diag` status stays `OPEN`; no actual-Wilson leaf is promoted.

---

## 1. Opening exploited → result → ledger change

The mass-gap routeI/H2 chain records an exact constrained-class obstruction: for massless 4D lattice Maxwell with the straight-path coarse map, the first-chaos fibre constant at the lowest axial momentum is

`C_A^{min}(K_L) = [29/(24π² C_n)] L² + o(L²)`, `C_n := lim_{q→0} q_{n'}(q e_4)_{11}/q²`,

and the tensor-square lemma gives on gauge-invariant quadratic (second-chaos) observables `C_A^{chaos2} ≥ (C_A^{chaos1})²`. The inherited campaign chain uses `n'=4`, `C_2=0.154981...`, hence `c_1=0.789966...` and `C_A^{chaos2} ≥ 0.624046... L^4` (earlier report §4; `H2_COUNTEREXAMPLE` (0.2)). A later note (`MAXWELL_ALLCHAOS`) observed that `0.1549810484` is the `q=0.01` value and quoted `0.1549879153` as the `q→0` value (`c_1=0.78993103`).

We resolve this disagreement by deriving the exact `q→0` limit algebraically and computing it independently. The result is `C_2 = 0.154987984680946...`, `c_1 = 0.789930676367...`, `K = c_1² = 0.623990473466...`. Both previously quoted values are finite-`q` evaluations (`q=0.01` and `q=0.001` respectively), reproduced exactly by direct evaluation of `q_4(qe_4)_{11}/q²`; the exact limit is `6.94×10^-8` above the `q=0.001` value and `6.9×10^-6` above the `q=0.01` value. Thus the sharpened second-chaos constant is `0.623990473... L^4 + o(L^4)`, not `0.624046... L^4`.

**Ledger status change.** C22-L3/C22-L7: constrained-class obstruction constant sharpened and theorem card corrected; both inherited pre-limit constants flagged as errata. Actual 4D SU(2) Wilson `(H2)_diag` remains `OPEN` (the obstruction is not a Wilson counterexample).

## 2. Exact reduction

For the 4D cube of side `n'=4`, let `E=1024` be the links with tail in `[0,4)^4`, `V=512` the touched vertices, and `Q` an integer fundamental-cycle basis of `ker(div)` (`K=E-(V-1)=513`). Let `A = curl^T curl` be the integer curl-energy matrix (`2304` plaquette rows), `B=Q^T A Q ∈ Z^{513×513}`, and

`q_{μν}(k) = 4^{-4} b_μ(k)^* B^{-1} b_ν(k)`, with `b_μ(k)=Q^T h_μ(k)`, `h_μ(k)[(x,ν)] = e^{i k·x} δ_{μν}`.

At `k = q e_4`, every constant/linear gradient term lies in the cut space `(ker div)^⊥`, so `b_μ(0)=0` and `b_μ(qe_4) = i q Q^T(x_4 1_{dir=μ}) + O(q²)`. For the `(1,1)` matrix element (`μ=1`, direction `e_1`) set `v = Q^T(x_4 1_{dir=1}) ∈ Z^{513}`. Then

`q_{11}(q e_4)/q² → C_2 = 4^{-4} v^T B^{-1} v`,

which is rational because `B` and `v` are integer. The computed data: `B` symmetric, positive diagonal, `nnz(B)=143257`, `max|B_ij|=684`, `v` has `309` nonzero entries with `max|v_i|=10`.

## 3. Independent computation and checks

`solve_exact.py` builds the graph, spanning tree, fundamental cycles `Q`, curl-energy matrix `A`, `B` and `v` from scratch (pure stdlib; no seed code imported). `checks.py` runs the certificate (`python3 checks.py`, deterministic, ~35 s, writes `checks.log`):

- **B/Q checks:** dimensions `E=1024, V=512, plaq=2304, K=513`; `B=B^T` integer; `v` reproduced from an independently rebuilt `Q`; derivative check `b_1(q)/(iq)→v` (`maxdev=1.5×10^-4` at `q=10^-5`).
- **Solve:** double Cholesky with `min_pivot=11.213`, giving `C_2=0.154987984680946`. Exact rational residual for the binary-float `x`: `||v-Bx||²=7.402×10^-25` (`max|r|=1.734×10^-13`); inverse power gives `λ_min(B)≈3.45>3`; energy error `<2.5×10^-25`. Hence `C_2` lies in `[15498798468/10^11,15498798469/10^11]`.
- **Direct finite-`q` reproduction:** `q=0.01 → 0.154981048372` (matches `0.1549810484`), `q=0.005 → 0.154986250573` (matches `0.1549862506`), `q=0.001 → 0.154987915316` (matches `0.1549879153`), `q=0.0005 → 0.154987967340`; monotone increasing to `C_2`; Richardson `(4·v(0.0005)-v(0.001))/3 = 0.154987984681`.
- **Constant brackets:** rational Machin bracket for `π` (width `<10^-60`), exact rational interval arithmetic gives `c_1 ∈ [0.789930676321, 0.789930676372]` and `K ∈ [0.623990473393, 0.623990473474]`; old `q=0.01` proxies reproduce `c_1=0.789966030245`, `K=0.624046328942`; `q=0.001` pseudo-limit reproduces `c_1=0.789931029983`; `K_hi<0.624045<0.624046` and `K_old_low-K_hi>5.5×10^-5`.
- **Tensor-square sanity:** on a random `3×3` SPD pair `(Φ,V)`, the symmetric-square generalized eigenvalue equals `λ₁²` (`6.530757133` vs `6.530757133`), confirming the lemma used to pass from first to second chaos.
- **Result:** `SUMMARY PASS=33 FAIL=0 TOTAL=33`.

## 4. Corrected theorem card (constrained class only)

**Proposition (exact-limit Maxwell alias constants, `n'=4`).** In the massless linearised 4D lattice-Maxwell straight-path Gaussian class on `n'=4`, let `C_2 = 4^{-4} v^T B^{-1} v`. Then:

1. `C_2 = 0.154987984680946...` (rational; bracket `[0.15498798468, 0.15498798469]`);
2. first chaos: `C_A^{min}(K_L) = c_1 L² + o(L²)` with `c_1 = 29/(24π² C_2) = 0.789930676... ∈ [0.789930676321, 0.789930676372]`;
3. second chaos: `C_A^{chaos2} ≥ (C_A^{chaos1})²`, hence `C_A^{chaos2} ≥ K L⁴ + o(L⁴)` with `K = c_1² = 0.623990473... ∈ [0.623990473393, 0.623990473474]`.

**Erratum card.** Replace inherited `C_2=0.154981...`, `c_1=0.789966...`, `K=0.624046...L^4` by the values above; the old values are the `q=0.01` finite-difference proxies. Also replace the intermediate `q=0.001`  `C_2=0.1549879153`, `c_1=0.78993103` by the exact `q→0` limit. The structural conclusion (`no L-uniform first-/all-chaos (C_A,C_B) at fixed cube size`, and its restriction to the constrained Gaussian class) is unchanged; actual SU(2) Wilson `(H2)_diag` remains `OPEN`.

## 5. Scope, limits, credits

No external files were copied and no network was used. Construction is pure Python 3 stdlib (`fractions.Fraction`); `checks.py` imports only its sibling `solve_exact.py`. The exact rational identity is proved algebraically; the 15-digit value is a double-Cholesky computation with exact residual and spectral-scale evidence, labelled `NUMERICAL`; all bracket conversions use rational `π` and interval arithmetic. The obstruction concerns the constrained linearised massless Maxwell class, not the nonabelian Wilson measure; no actual-Wilson theorem or counterexample is claimed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
