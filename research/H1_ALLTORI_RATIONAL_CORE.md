# Machine-checked rational core for the all-tori (H1) posterior score-covariance criterion and an exact discrete counterexample

**Integrator card**

- **Deliverable:** one self-contained Lean 4 file (`H1Core.lean`, `import Init` only, no Mathlib) plus one pure-stdlib Python exact-rational cross-check (`check_h1_core.py`).
- **Label:** `PROVED` for the finite/rational theorems below (machine-checked, standard axioms only); `PROVED-CONDITIONAL` for the Prop. 168 consequence from an assumed uniform exponential shell decay. **Not secondary-tier:** no theorem here is about the actual 4D SU(2) Wilson measure; all-tori (H1) at weak coupling / along the tuning remains `OPEN`.
- **Scope:** rational shell-count reduction, exact tail bounds for `p=5` and exponential decay, rational Prop. 168 constants and tuning certificates, and the exact discrete posterior-form counterexample.
- **Reproduce:** `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean H1Core.lean` (toolchain `leanprover/lean4:v4.37.0-rc2`); `python3 check_h1_core.py` (Python 3 stdlib only).
- **Audit:** Lean exit 0; all 15 checked declarations depend on axioms `[propext, Classical.choice, Quot.sound]` only; no `sorry`, `admit`, `native_decide`, new `axiom`, `unsafe`, or `extern` in source; Python cross-check `PASS=58 FAIL=0`.
- **Pinned inputs (sha256 prefix):** posterior-form analysis `57a36b7b22f6eea5`; straight-path block-map analysis `ae5ad2c8b23e0bab`; internal scope note `84f0bcb876501979`; `H1Core.lean` `bcf004cd6345c749`; `check_h1_core.py` `cbc626449848dcd6`.

---

## 0. What is and is not proved

The all-tori (H1) target is the uniform-in-torus collective covariance bound for the straight-path block law at block size `b = 2^k` along the tuning `beta_W = beta_k = Theta(k)`:

```
sup_{V,X,Y} sum_{e != j} |Cov_{pi_V}(a_e^X, a_j^Y)| <= (1 - h_{b-2}) / 3
```

with `B_W = 6 beta_W`, `q_W = 4 beta_W/(4 beta_W+1)`, `eta = 48 (1+B_W)^2 q_W^{b-4}`, `K_b = B_W eta/(1-eta)`, `h = ((B_W^2+B_W) eta)/(1-eta) + (B_W eta)^2/(1-eta)^2` (One Cube / Hexagon v7 Theorem 164 and Proposition 168). The genuinely open analytic content is the uniform-in-torus decay of `Cov_{pi_V}(a_e^X, a_j^Y)` at weak coupling; it is **not** proved here or elsewhere. This deliverable formalizes the exact finite/rational parts around that wall:

1. the shell-sum reduction and exact rational tail bounds that turn pointwise covariance decay into the Prop. 168 column-sum bound, uniformly in the torus side;
2. the rational constants of Prop. 168, including exact identities, the `b=4` vacuity, exact rational brackets for the threshold `beta_h(b)`, and a complete explicit rational certificate at the tuning point `k=12, b=4096, beta_W=14`;
3. an exact finite rational counterexample showing that local single-link closeness/small score/small curvature plus an arbitrary reference law cannot imply the column-sum bound (the posterior-form mechanism behind Proposition 133(ii) of v7).

No claim of equivalence between the block-map closure form of (H1) and the Prop. 168 posterior form is made.

### 0.1 Current campaign scope note

- The attacked concrete target is **Face B**: the Prop. 168 all-tori posterior score-covariance column-sum bound along the tuning `beta_W = beta_k = Theta(k)`, `b=2^k`, for all `L in L_k`, uniform in coarse data `V` and unit `X,Y`; Face A (closure of the blocked action in a localised normed class with `M`-uniform constants) is a separate formulation not claimed equivalent.
- All four pre-registered attack routes (one-scale fixed-radius polymer expansion; exact-flow/linearised Polchinski RG; local entropy/Poincare tensorization; positivity/local-character/contractible-loop exact character RG) were obstructed in their concrete method scope and recorded as method-class obstructions, **not** as a secondary-tier no-go. The campaign remains live. The residual missing lemma is the uniform latent-variance bound `WILSON-LATENT-BOUND(k0,C)`: `Var_zeta(E_{nu_W} f) <= C E_n^{mu^c}(f)` uniformly in `k >= k0`, `L in L_k` (equivalent to Face B / all-tori `BP(n0,1/2)` up to a constant); new attacks target resummed/multiscale twisted-sector-aware zeta-RG, a diagonal-torus transfer-gap reduction, twisted/winding-sector control, and an actual-Wilson no-go search.
- **Erratum integrated (local tensorization):** the intermediate inequality `E_n(f) <= W(f) + L(f)` is false (a single plaquette has `E_n = 1 + 2/n > 1 = Var`); the corrected bound is `E_n(f) <= (L^4/n^4) Var(f)`. The final latent-variance characterisation `1/(1+Lambda) <= varpi_max <= 1/Lambda` remains valid. This rational core does not use the withdrawn intermediate inequality.
- **Withdrawn claim integrated (positive definiteness):** the straight-path block map `Q_b` is not a group homomorphism for nonabelian SU(2), so the earlier claim that the pushed-forward blocked density is positive definite on the full torus was withdrawn; blocked-density positive definiteness remains open. Nothing in `H1Core.lean` or `check_h1_core.py` relies on that claim (the 0D exact convolution statement and the discrete posterior-form counterexample are unaffected).
- `H1Core.lean` is a finite/rational formalisation core only. It proves no theorem about the actual 4D SU(2) Wilson measure and is not a secondary-tier deliverable.

## 1. Shell reduction and exact tail bounds

Let a coarse column contain `C r` aggregate covariance magnitudes at displacement shell `r>=0`. In four dimensions the shell `r=0` has at most `3` links with the same base point (the three other directions) and shell `r>=1` has

```
4 * ((2r+1)^4 - (2r-1)^4) = 4*(64 r^3 + 16 r) = 256 r^3 + 64 r <= 320 r^3
```

links. The combinatorial identity and bound are checked exactly for `r=1..200` in `check_h1_core.py`; the Lean core takes the `3` / `320 r^3` shell-capacity caps as hypotheses of the sequence reduction.

Formal declarations (all in `H1Core.lean`):

- `psum_shift`, `psum_telescope`: finite-sum shift and telescoping lemmas for `psum f N = f 0 + ... + f (N-1)`.
- `shell_reduction`: if `C 0 <= K^2 * (3 phi 0)` and `C(r+1) <= K^2 * (320 (r+1)^3 phi(r+1))` for all `r`, then for every `N`,
  `sum_{r=0..N} C r <= K^2 * (3 phi 0 + 320 * sum_{r=1..N} r^3 phi(r))`.
- `tailP_poly5_le`: for `phi(r) = (1+r)^{-5}`, `sum_{r=1..N} r^3/(1+r)^5 <= 1` (proved by the exact telescoping bound `k^3/(1+k)^5 <= 1/(k(k+1)) = 1/k - 1/(k+1)`, `poly5_aux`).
- `shell_poly5`: hence `sum C <= K^2 * 323`, where `323 = 3 + 320*1`. This sharpens the line-locked general-`p` bound `S_p = 3 + 320(1 + 1/(p-4))` evaluated at `p=5`, namely `643`; `643` is valid but `323` is the exact sharp telescope for `p=5` (`check_h1_core.py` verifies the exact partial sum is `< 0.241`).
- `tailP_exp_le`: for `0 <= x < 1`, `sum_{r=1..N} r^3 x^r <= x(1+4x+x^2)/(1-x)^4`, proved from the explicit cubic telescoper `G(x,k) = x^k P_x(k)/(1-x)^4` satisfying `G(x,k) - G(x,k+1) = k^3 x^k` (`G_step`, verified symbolically in Python for six rational `x`).
- `shell_exp` and `cov_column_bound`: with exponential decay `|Cov_e| <= K^2 x^{|Delta|}` one gets the column bound `K^2 * (3 + 320 x(1+4x+x^2)/(1-x)^4)`; if this is at most `(1-h)/3`, the Prop. 168 hypothesis holds on any torus `L` and any `V` with those shell bounds. `PROVED-CONDITIONAL` (the uniform decay is the open input).

## 2. Prop. 168 rational constants and tuning certificate

Definitions in Lean: `BW`, `qW`, `eta168`, `K168`, `h168`.

- `h168_decomp`: exact identity `h = K^2 + (B+1) K` whenever `eta != 1`.
- `b4_vacuous`: for `beta >= 0`, `1 < eta168 beta 4 = 48 (1+6 beta)^2`; the Prop. 168 hypotheses are vacuous at `b=4`.
- `beta_h_8_lo`, `beta_h_8_hi`: exact bracket `43/500 < beta_h(8) < 87/1000` (`h(43/500,8) < 1 < h(87/1000,8)`).
- Additional exact brackets computed by `check_h1_core.py` (integer arithmetic, no floating point): `beta_h(16) in (7/25, 281/1000)`, `beta_h(32) in (119/200, 149/250)`, `beta_h(64) in (1131/1000, 283/250)`, and `beta_h(4096) in (39.58, 39.59)`.
- `tuning_k12_certificate`: at `k=12`, `b=2^12=4096`, `beta_W=14` (`B_W=84`, `q_W=56/57`) one proves in Lean
  - `eta < 1`, `eta < 1/2`, and `K <= 58262400 * (1/2)^63 <= 1/10^6`;
  - `h < 1` and the complete shell margin
    `K^2 * (3 + 320 * (x (1+4x+x^2)/(1-x)^4)) <= (1-h)/3` at `x = 1/1000` (indeed the left side is `< 10^-6`, the right side is `> 0.33`).
  The bound on `eta` is proved via `q_W^{4092} <= (63/64)^{4092} <= (1/2)^63`, using the formal Bernoulli inequality `bernoulli` with `t=1/63`. All arithmetic is exact rational.
- `arith_certificate`: the reusable rational lemma (`0<=B<=100`, `0<=K<=1/10^6`, `h=K^2+(B+1)K`, `0<=x<=1/1000` imply `h<1` and the exponential shell margin).

## 3. Exact discrete posterior-form counterexample

Formal declarations `scoreMean`, `score`, `condW`, `condW_sum`, `condW_mean`, `cov_pair_formula` give the exact rational algebra of Proposition 4.1 of the posterior-form analysis: for fixed balanced coarse data `V`, hidden sign `S=+-1` uniform, conditional `X_e in {+-1}` with mean `S mu`, and tilt `p_e(V_e|W) = 1 + eta V_e X_e` with `V` balanced (`sum V_e = 0`),

```
Cov_{pi_V}(a_e, a_j) = eta^2 mu^2 / (1 - eta^2 mu^2)^2      (e != j),
sum_{e != j} |Cov| = (M-1) eta^2 mu^2 / (1 - eta^2 mu^2)^2.
```

`check_h1_core.py` independently enumerates the full model `pi_V` over all `2^{M+1}` states for `M=2,4,6`, several `(eta,mu)`, and balanced `V`, and matches the formula exactly in `Fraction` arithmetic.

The divergence family is formalized in Lean:

- `Mk k = 2^{5k}`, `etak k = 2^{-k}`, `colSum k = (Mk k - 1) * (etak^2 etak^2)/(1 - etak^2 etak^2)^2`.
- `colSum_ge`: for `k>=1`, `colSum k >= 2^k / 2`.
- `colSum_unbounded`: for every rational `B`, some `k>=1` has `colSum k >= B`.
- `counterexample_squeeze`: for every rational `B` there is `k>=1` with `colSum k >= B` while simultaneously
  `eta_k = mu_k <= 1/(k+1)`, `eta_k/(1-eta_k) <= 2/(k+1)`, and `(eta_k/(1-eta_k))^2 <= 4/(k+1)^2`.

Thus local closeness `eta -> 0`, small score `K = eta/(1-eta) -> 0` and small curvature `h_curv = K^2 -> 0` coexist with an unbounded column sum. This concerns the abstract posterior-form class only; it is not a counterexample to the actual SU(2) Wilson posterior, for which the plaquette structure is the missing input.

## 4. Axiom, sorry and dependency audit

- Lean toolchain pinned to `leanprover/lean4:v4.37.0-rc2`; source imports only `Init`.
- `H1Core.lean` compiles with exit code 0. `#print axioms` output for all 15 exported declarations:
  `[propext, Classical.choice, Quot.sound]` only (`Classical.choice`/`Quot.sound`/`propext` are Lean's standard kernel axioms; no `sorryAx`, no `Lean.ofReduceBool` from `native_decide`, no new axioms).
- Source scan (comments stripped): zero occurrences of `sorry`, `admit`, `native_decide`, `axiom`, `implemented_by`, `unsafe`, `extern`.
- Numeric inequalities in Lean are proved via integer `decide` on `Nat` cross-multiplied facts or explicit order lemmas, not by `native_decide`.

## 5. Reproducibility

Files and SHA-256:

```
bcf004cd6345c7491faf99cb13573325ed3eb94bfef3a77fef3c81f2f20ceb71  H1Core.lean
cbc626449848dcd68329ccbbee9c7ae22cafed6a7ed1fb365a15fcb57c119db3  check_h1_core.py
```

Clean-room commands (from the directory containing the two files):

```
~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean H1Core.lean
python3 check_h1_core.py
```

Expected: Lean exits 0; Python prints `SUMMARY PASS=58 FAIL=0` and exits 0. The Python script uses only `fractions`, `hashlib`, `math`, `pathlib`, `re`, `sys`, `itertools`.

## 6. Credits and scope

- One Cube / Hexagon v7 (`arXiv:2610.00341v7`, Theorems 160-164, Proposition 168, Remark 150) for the Prop. 168 constants and posterior reduction; quoted, not reproved here.
- Earlier internal analyses: the posterior-form analysis (Proposition 4.1, Lemma 1.1, equation (3.0)) and the straight-path block-map analysis (Definitions/Lemmas on the straight-path map and fixed-torus form preservation).
- Any earlier rational-core project file for the Archimedean helper pattern; no unlicensed material was copied.
- All statements here are finite/rational or conditional. Actual all-tori (H1) for the 4D SU(2) Wilson coarse block law along tuning remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
