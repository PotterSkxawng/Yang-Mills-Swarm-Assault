# earlier report - Adversarial Red-Team 3 (X3), Campaign C16: separated-parity hidden modes, smooth all-cube-size witnesses, and gauge-invariant Wilson-loop boundary counterexamples

## Integrator card

- **Ledger item moved:** `C16-L5` (Wilson-mixture witness, parity boundary, hidden modes, tensor-network/random-environment observables), with cross-audit of `C16-L1`/`C16-L3` neighboring assumptions.
- **Opening exploited → result → ledger change:** Extend the earlier report smooth isotropic `n=1` counterexample and the earlier report/earlier report parity boundary from a single local triple to every cube size `n < L/3` on a 4D torus, using hidden parity triples at toroidal separation `L/3` (Theorems A, B); lift the same hidden mode to a gauge-invariant U(1) Wilson-loop observable, including a smooth positive-density variant (Theorem C); audit the earlier report density-ratio cost against the earlier report bounded-density barrier (Proposition D). `C16-L5` gains three exact boundary results and one quantitative compatibility audit; actual 4D SU(2) Wilson remains `OPEN`.
- **Exact claims / labels:** Theorem A (smooth separated-parity random-environment witness at every `n<L/3`) `COUNTEREXAMPLE` (abstract probability model) with proof/identities `PROVED`. Theorem B (singular separated-parity hidden mode, `λ_n=0` for every `n<L/3`) `COUNTEREXAMPLE` (abstract model). Theorem C1 (gauge-invariant U(1) Wilson-loop hidden mode) `COUNTEREXAMPLE` (abstract U(1) lattice-gauge testbed); C2 (smooth noisy version, explicit `O(σ²)` bound) `PROVED` in the same testbed. Proposition D (density-ratio bound `a/b ≤ 4/(1+3/(2ε²))` and no contradiction with bounded-density barrier) `PROVED` audit. Actual 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` remains `OPEN`; no 4D Wilson or Clay claim.
- **Constants:** Theorem A `E_n(X_a)/Var(X_a) ≤ (3ε²+ε⁴)/(1+ε²)` for all `n<L/3`; C1 `E_n(f)=0`, `Var(f)=1/2`; C2 `E_n(f)/Var(f) ≤ 2|C_1|(|C_1|+|C_2|)σ²`; D `a/b ≤ 4/(1+3/(2ε²))`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic).
- **One-line public summary:** Hidden parity modes can be separated so that every cube of side below one third of the torus is determined by its complement, yielding smooth full-support isotropic-covariance witnesses at all such cube sizes and a gauge-invariant U(1) Wilson-loop analogue, while still leaving actual 4D SU(2) Wilson open.

## 1. Setting and notation

Let `Λ_L` be a 4D torus of side `L` (`|Λ_L|=L^4`). For cube side `1≤n≤L` and anchor `x∈Λ_L`, `V_x` is the `n×n×n×n` cube anchored at `x`, and

\[
E_n^\mu(f)=\frac{1}{n^4}\sum_{x\in\Lambda_L}\mathbb E_\mu\!\left[\operatorname{Var}_\mu(f\mid \mathcal F_{V_x^c})\right],\qquad
\lambda_n(\mu)=\inf_{f\ \mathrm{nonconstant}}\frac{E_n^\mu(f)}{\operatorname{Var}_\mu(f)} .
\]

This is the earlier report/earlier report normalization (`n^4` is the number of anchored cubes containing a given site; the sum has `L^4` anchors, each weighted `n^{-4}`). For `n=1`, `n^4=1`, so `E_1(f)=Σ_x E Var(f|X_{V_x^c})`.

**Why the earlier boundary stopped at `n=1`.** earlier report used a single parity triple on 3 coordinates and singleton cubes; earlier report smoothed that triple with Gaussian noise and obtained `λ_1(μ_ε)≤(3ε²+ε⁴)/(1+ε²)`. If the three coupled sites are adjacent, a cube of side `n≥2` can contain both the test site and one or both parity partners, breaking the conditional determinism. The fix below is geometric: place the three partners of every hidden-parity triple at toroidal separation `L/3`, so no cube with `n<L/3` meets two sites of the same triple.

## 2. Theorem A - smooth separated-parity random-environment witness for every `n<L/3` (`COUNTEREXAMPLE`, identities `PROVED`)

Let `L=3m`, and partition `Λ_L` into triples
`T_x={x, x+m e_1, x+2m e_1}` (orbits of adding `m` in coordinate 1). Any two sites of one triple have cyclic coordinate-1 separation `m`; a cube of side `n<m` contains at most one site of each triple (checked exhaustively in `checks.py` for `L=9, n=1,2`).

For each triple `T` let `Y_T` be uniform on the four even-parity sign vectors `{y∈{±1}^3:y_1y_2y_3=1}`, independently across triples. Let `Z_i∼N(0,ε²)` be iid on all sites, independent of all `Y_T`, and define

\[
X_i=Y_i+Z_i .
\]

Then:

1. **Smooth full-support positive density.** The density factorizes over triples:
   `p_ε(x)=∏_T [4^{-1}(2πε²)^{-3/2} Σ_{y∈E} exp(-|x_T-y|²/(2ε²))]`, which is strictly positive and `C^∞` for every `ε>0`.
2. **Scalar covariance.** Within a triple, `E Y_i=0`, `E Y_i²=1`, and `E Y_iY_j=0` for `i≠j`; across triples the variables are independent. Hence `Cov(Y)=I` on the whole torus, `E X=0`, and
   \[
   \operatorname{Cov}(X)=(1+ε^2)I .
   \]
   In particular the covariance condition number is exactly `1` for every `ε>0` (stronger than earlier report, which had scalar covariance only on the active 3-coordinate block).
3. **All-cube witness.** Take any site `a` and `f(x)=x_a`, so `Var(f)=1+ε²`. For an anchor `x`:
   - if `a∉V_x`, then `X_a` is `F_{V_x^c}`-measurable and the conditional variance is `0`;
   - if `a∈V_x`, then `n<m` implies the two parity partners `b,c` of `a` lie in `V_x^c`; hence `X_b,X_c` are conditioning variables. Since `Y_a=Y_bY_c` on the even-parity triple,
     \[
     X_a-X_bX_c=Z_a-Y_bZ_c-Y_cZ_b-Z_bZ_c,
     \]
     and by independence and zero means
     \[
     E[(X_a-X_bX_c)^2]=ε^2+ε^2+ε^2+ε^4=3ε^2+ε^4 .
     \]
     Conditional variance is the minimal residual mean square, so `E Var(X_a|F_{V_x^c}) ≤ 3ε²+ε⁴`.

   Every site belongs to exactly `n^4` anchored cubes, so the first case contributes `0` to the sum and the second at most `n^4(3ε²+ε⁴)`; dividing by `n^4`,
   \[
   E_n(X_a)\le 3ε^2+ε^4,\qquad
   \frac{E_n(X_a)}{\operatorname{Var}(X_a)}\le \frac{3ε^2+ε^4}{1+ε^2}\xrightarrow[ε\to0]{}0.
   \]

Consequently, for any sequence with `L_k=3m_k`, `n_k<m_k` and `ε_k→0`, `λ_{n_k}(μ_{ε_k})→0`. This is a smooth, full-support, scalar-covariance random-environment counterexample to any all-cube non-Gaussian resampling-Poincaré bound that does not control triple/higher-order hidden modes. `checks.py` verifies the triple identities and the symbolic polynomial expectation `3ε²+ε⁴` exactly. Scope: abstract `R^{Λ_L}` probability model, not 4D SU(2) Wilson.

## 3. Theorem B - singular separated-parity hidden mode, `λ_n=0` for every `n<L/3` (`COUNTEREXAMPLE`, abstract model)

Take the same torus and triple partition, but drop the noise (`ε=0`): `μ_0` is the product over triples of the uniform even-parity measure on `{±1}^3`. Then every site is uniform on `{±1}`, all pairs of distinct sites are independent (`Cov=I`), yet for every `a` and every `n<m`:

- if `a∉V_x`, `X_a` is observed directly;
- if `a∈V_x`, the two parity partners `b,c` are outside `V_x` and observed, and `X_a=X_bX_c` is determined by parity.

Thus every conditional variance is `0`, so `E_n(X_a)=0` while `Var(X_a)=1`; hence `λ_n(μ_0)=0` for every `n<m` (and every `L=3m`). This strictly extends the earlier report/earlier report `n=1` parity boundary to all cube sizes below one third of the torus. It also shows that pairwise independence and identity covariance on the whole torus do not rescue any barrier at any such cube scale. Scope: abstract model; not actual Wilson.

## 4. Theorem C - gauge-invariant U(1) Wilson-loop hidden modes (`COUNTEREXAMPLE` C1; `PROVED` C2 bound; abstract gauge testbed only)

Let `θ_ℓ∈R/2πZ` be U(1) link angles on the 4D torus with product Haar measure, and let `C_1,C_2` be two disjoint closed loops chosen so that no cube `V_x` of side `n` meets links of both loops (e.g. two small loops separated by torus distance `>n`; `C_1,C_2` may be plaquette boundaries or wrapped loops). Write `W_C(θ)=exp(iΣ_{ℓ∈C}s_ℓθ_ℓ)` for the oriented Wilson loop, `s_ℓ=±1`.

### C1. Singular constrained (hidden-mode) law

Let `μ_0` be the Haar measure conditioned on `W_{C_1}=W_{C_2}`. The event is gauge-invariant because each Wilson loop is invariant under `θ_ℓ→θ_ℓ+α_u-α_{u+e_d}` (the gauge shifts telescope around a closed loop). Let `f(θ)=Re W_{C_1}(θ)`, a bounded gauge-invariant loop-product (tensor-network) observable. Since `C_1,C_2` are disjoint and the link angles are iid Haar, `(W_{C_1},W_{C_2})` are independent uniform phases; conditioning on equality gives a common uniform phase, so `E f=0`, `Var(f)=1/2`.

For any anchor cube `V_x` of side `n`:

- if `V_x` contains no link of `C_1`, then `W_{C_1}` is a function of conditioned links in `V_x^c`, so the conditional variance is `0`;
- if `V_x` meets `C_1`, separation gives `V_x∩C_2=∅`, so all links of `C_2` lie in `V_x^c`; hence `W_{C_2}` is `F_{V_x^c}`-measurable, and the constraint `W_{C_1}=W_{C_2}` makes `W_{C_1}`, and therefore `f`, measurable. Conditional variance is again `0`.

Thus `E_n(f)=0` and `λ_n(μ_0)=0` for every `n` below the loop separation. Gauge invariance and Wilson-loop (loop-product/tensor-network) form do not evade the parity hidden-mode boundary: a single gauge-invariant global relation `W_{C_1}=W_{C_2}` determines a Wilson loop from its cube complement.

### C2. Smooth positive-density noisy version

Let `η_ℓ` be iid wrapped-Gaussian link-angle noises with `Eη_ℓ=0`, `Eη_ℓ^2=σ^2` (small), independent of `θ^0∼μ_0`, and set `θ=θ^0+η mod 2π`. The law `μ_σ` is gauge-invariant (a gauge transformation acts as a fixed translation `T_gθ=T_gθ^0+η`, and `T_gθ^0∼μ_0` is independent of `η`). It has a strictly positive `C^∞` density relative to product Haar (convolution with the positive smooth heat kernel), hence a finite density ratio `a_σ/b_σ>0`.

Let `f=Re W_{C_1}` and condition on `S=V_x^c`. If `V_x` misses `C_1`, the conditional variance is `0`. Otherwise all links of `C_2` lie in `S`, so `W_{C_2}(θ)` is `S`-measurable, and because `W_{C_1}(θ^0)=W_{C_2}(θ^0)`,

\[
W_{C_1}(θ)=W_{C_2}(θ)e^{iΔ},\qquad Δ=Σ_{ℓ∈C_1}η_ℓ-Σ_{ℓ∈C_2}η_ℓ .
\]

Using `|Re W_{C_1}-Re W_{C_2}|≤|W_{C_1}-W_{C_2}|` and minimality of conditional variance,

\[
\mathbb E\!\left[\operatorname{Var}(f\mid S)\right]\le
\mathbb E|W_{C_1}-W_{C_2}|^2
\le \mathbb E|e^{i(Σ_{C_1}η)}-e^{i(Σ_{C_2}η)}|^2
\le \mathbb E\Big[(Σ_{C_1}η_ℓ-Σ_{C_2}η_ℓ)^2\Big]
=(|C_1|+|C_2|)σ^2,
\]

where the last inequality uses `4\sin²(Δ/2)≤Δ²` and independence/mean zero. At most `|C_1|n^4` anchors have `V_x` meeting `C_1` (equal `n^4` incidence per link coordinate). Averaging,

\[
E_n^{\mu_σ}(f)\le \frac{|C_1|n^4}{n^4}\,(|C_1|+|C_2|)σ^2
=|C_1|(|C_1|+|C_2|)σ^2,
\qquad
\frac{E_n^{\mu_σ}(f)}{\operatorname{Var}(f)}
\le 2|C_1|(|C_1|+|C_2|)σ^2\xrightarrow[σ\to0]{}0 .
\]

This is a smooth, full-support, gauge-invariant U(1) lattice-gauge counterexample with a Wilson-loop observable, at every cube scale below the loop separation. It is an abstract U(1) testbed, not 4D SU(2) Wilson. Notice also that earlier report's bounded-density barrier implies `a_σ/b_σ≤E_n/Var≤Cσ²→0`; hence `a_σ/b_σ→0`, so no contradiction with that theorem exists.

## 5. Proposition D - audit of earlier report constants, torus normalization, and density-ratio cost (`PROVED` audit)

1. **Torus `n=1` identity.** On a 4D torus `L≥2`, for `f=X_1`, every anchor `x≠1` has `1∈V_x^c` (singleton cube), so its conditional variance is `0`; the anchor `x=1` has `V_1^c` containing sites `2,3` and all other iid sites, so its conditional variance equals `E Var(X_1|X_2,X_3)`. Since `n^4=1`, `E_1(f)=Σ_x E Var(f|X_{V_x^c})` indeed equals that single term, with **no** `L^{-4}` factor (the sum is divided by `n^4`, not by `L^4`). earlier report's identity is correct.
2. **Density-ratio bound for the smooth family.** For one triple, let `p_ε(x)=4^{-1}Σ_{y∈E}φ_ε(x-y)`, `φ_ε` the 3D Gaussian density. At a vertex `y_0∈E`, `p_ε(y_0)=C/4(1+3e^{-4/ε²})` where `C=φ_ε(0)`; at the origin, `p_ε(0)=C e^{-3/(2ε²)}`. Hence `b≥p_ε(y_0)` and `a≤p_ε(0)`, so using `e^{-x}≤1/(1+x)` for `x>0`,
   \[
   \frac{a}{b}\le \frac{p_ε(0)}{p_ε(y_0)}
   =\frac{4e^{-3/(2ε^2)}}{1+3e^{-4/ε^2}}
   <4e^{-3/(2ε^2)}\le \frac{4}{1+3/(2ε^2)} .
   \]
   For a product of triples the density ratio is at least as small. Thus the smooth witness necessarily has exponentially small `a/b`; the earlier report bounded-density theorem `λ_n≥a/b` is respected. The exact table in `checks.py` verifies `4/(1+3/(2ε²)) < (3ε²+ε⁴)/(1+ε²) < 1` for `ε=1/2,1/10,1/100,1/1000` (e.g. `ε=1/2`: `4/7 < 13/20`).

## 6. Exact checks and reproducibility

`checks.py` → `checks.log` (pure Python 3 stdlib, exact `Fraction`, deterministic):

| Check | Content | Result |
|---|---|---|
| 1 | Enumeration of even-parity triple: means, covariance `I`, `y_0=y_1y_2`; symbolic polynomial expectation of `(X_0-X_1X_2)^2` gives `{ε²:3, ε⁴:1}` | PASS |
| 2 | Exact ratios `(3ε²+ε⁴)/(1+ε²)` and density-ratio bounds `4/(1+3/(2ε²))` for `ε=1/2,1/10,1/100,1/1000`, strict separation and monotonicity | PASS |
| 3 | Exhaustive 4D torus `L=9, m=3, n=1,2`: every anchored cube meets each parity triple at most once; every site has incidence exactly `n^4` | PASS |
| 4 | `Z_4` two-loop constrained model (64 configs): `Var(cos φ)=1/2`; conditioned on all loop-A links or all loop-B links, conditional variance `0`; an uninformative conditioning keeps positive variance | PASS |
| 5 | `Z_4` lattice Wilson loop invariant under five deterministic gauge transformations on a torus | PASS |

Run: `cd [workdir] && python3 checks.py` (exit 0 expected).

## 7. Verdict, labels, and scope

- **Theorem A:** `COUNTEREXAMPLE` (smooth full-support random-environment probability model, scalar covariance, every cube `n<L/3`); identities and symbolic arithmetic `PROVED`. Not 4D SU(2) Wilson.
- **Theorem B:** `COUNTEREXAMPLE` (singular product-of-parity-triples hidden-mode model, `λ_n=0`, all `n<L/3`); exact proof. Not 4D SU(2) Wilson.
- **Theorem C1/C2:** `COUNTEREXAMPLE` / `PROVED` (abstract U(1) lattice-gauge Wilson-loop testbed; C2 smooth positive-density with explicit `O(σ²)` bound). Not 4D SU(2) Wilson.
- **Proposition D:** `PROVED` audit; earlier report torus identity correct; earlier report `a/b` barrier compatible, with `a/b→0` required.
- **Actual 4D SU(2) Wilson:** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`. No Wilson witness, no Wilson no-go, no lattice-continuum or Clay claim is made here. These results move `C16-L5` by sharpening the boundary of what a non-Gaussian smooth/gauge-invariant hidden-mode model can do without being an actual Wilson measure.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
