# Source Condition on Frame Lists: Source Lock, Non-Derivation from I2 plus UV_FEAS, and Exact Finite Separation

## Summary

This note pins down the open hypothesis `SD_FRAME` used in the frame-list reconstruction step for four-dimensional SU(2) Wilson lattice gauge theory, and settles what the printed stress input `I2` together with the ultraviolet feasibility condition `UV_FEAS` can and cannot supply.

1. **Source lock.** In the primary manuscript, `SD_FRAME` is the source condition `(SD)` for the finite dictionary `D_W` of renormalized curvature-frame components, their first derivatives, and Ward words. It is an analytic source condition (uniform signed cumulant bounds without support restriction, joint Schwartz bounds uniform in cutoff and volume, convergence along a common extraction, translation and hyperoctahedral covariance, and the derivative rule). It is **not** a Schwinger-Dyson, loop, or integration-by-parts equation. The printed verification covers one separated frame-type insertion plus scalar-sector spectators and two reflected bare frame insertions without spectators. The two-frame-insertion-plus-scalar-spectator case is separately **assumed** in the Euclidean-covariance theorem.

2. **Non-derivation from `I2` plus `UV_FEAS`.** The stress input `I2` is the increment-birth bound `(IB)` for the frame-transport conditions. In the printed source it is stated literally under the hypotheses `Assume (SD) and (LF)`, and the frame-transport condition it serves is defined under `Assume (SD)`. Moreover, after the scope declaration a probe of a frame list has a scalar-sector list, with stress candidates and Ward words entering only as single insertions. The ultraviolet parameter node `UV_FEAS` is a purely numerical feasibility condition, with the exact rational witness `beta_B = 1/7`, `A_L = 1`, `E = 0`, `D' = 3/2`, `gamma^2 = 15/343`, satisfying `D' gamma^2 = 45/686 <= 15/49 = R1(1/7)` and `2E gamma^2 = 0 <= 15/64 = R2(1/7)`, and failing at `beta_B = 1/100`. It carries no frame-moment content. Consequently there is no non-circular formal derivation of the frame-list source condition from `I2` plus `UV_FEAS`; any derivation that invokes the printed `(IB)` already assumes `(SD)`, and the proof of `(IB)` itself is explicitly left open and requires an operator-product expansion outside the printed dictionary.

3. **Exact finite-dimensional separation (declared finite-model scope only).** Explicit exact rational probability models satisfy the printed scalar, one-frame-plus-scalar, and bare two-point frame bounds uniformly and are reflection-positive, while the two-frame-plus-scalar joint moment and cumulant diverge. A 48-atom filtered model satisfies a declared algebraic analogue of `(IB)` exactly (mean-zero increments, vanishing covariance with base-measurable probes, fixed odd `L = 5`, `eta = 1/2`, constant `1`) and the exact `UV_FEAS` inequalities, while still violating the two-frame-plus-scalar bound. These are finite-dimensional model-class statements, not statements about the actual-Wilson input `I2`. They show that the written inequality content of `(IB)` plus `UV_FEAS` does not imply the two-frame-plus-scalar estimate.

4. **Actual-Wilson status.** For actual four-dimensional SU(2) Wilson lattice gauge theory, the frame-list source condition `SD_FRAME` remains **open**. The minimal missing lemma is `L2F` (the two-frame-insertion-plus-scalar-spectator joint Schwartz/convergence estimate), equivalently the single separated product-piece bound `(PB2)`. A sufficient analytic package is `(H_var2) + (H_UV2)`: a uniform variance bound for one frame insertion multiplied by a scalar product, and an averaged ultraviolet birth bound for that mixed source. Existence, mass gap, continuum limit, and the Clay target remain open. No numerical constant attaches to `SD_FRAME`.

---

## 1. Source-locked statements

Let `D_W` be the finite set of lattice fields consisting of the renormalized curvature-frame components `J_C`, their first derivative fields, and the Ward words of the `J_C`. The source condition `(SD)` (Section 7, Definition "Source condition") states that the conclusions of the uniform-sources theorem, the continuum-Schwinger theorem, and the pairing-convergence corollary hold for `D_W`:

- the cutoff cumulants of smeared fields satisfy the uniform signed cumulant bound with a continuous seminorm on `S(R^4)`, with no condition on the supports of the tests;
- mixed moments satisfy joint Schwartz bounds uniformly in cutoff and volume;
- every fixed-test pairing, including pairings with multipliers, lattice differences, and tensored tests, converges along the common extraction;
- limits are translation-invariant, hyperoctahedrally covariant with the tensor laws, and satisfy the derivative rule for derivative fields.

The printed verification proposition (Section 7, "Verification of the source condition") proves these conclusions only for one separated frame-type insertion plus scalar-sector spectators, and separately for two frame insertions at supports reflected in a coordinate hyperplane and separated from it. The Euclidean-covariance theorem (Section 8, clause (iii)) assumes in addition `(SD)` for lists with two frame insertions and scalar spectators, together with the Ward identity and annulus condition on one-frame-plus-scalar lists; its final sentence separately assumes all frame-list Schwinger distributions are defined on the non-coincident configuration space and satisfy the listed properties.

The dictionary restriction in Section 8 admits only lists with at most one field outside the scalar sector, or exactly two such fields and no other field; lists with two frame insertions and scalar spectators enter the Euclidean-covariance theorem only through its assumptions.

**Exact minimal leaf.** `L2F` is the statement that for each fixed finite list `(Psi_1, Psi_2, Phi_1, ..., Phi_m)` with two frame-type insertions and scalar spectators, each frame insertion at distance at least `d0 > 0` from every other point, the mixed moments have joint Schwartz bounds with constants `C(d0, list)` and Schwartz order `q` uniform in cutoff, volume, and volume-sequence member, together with convergence and the stated symmetries. Through the printed transfer machinery it is equivalent to the single separated product-piece bound `(PB2)`: on boxes of side `3 min(d0/20, 1)` whose two frame blocks are at distance at least `d0/2` from every other block,
\[
|S_a(\Psi_1(u_1)\otimes\Psi_2(u_2)\otimes\Phi_1(v_1)\otimes\cdots\otimes\Phi_m(v_m))|
\le K(d_0,\text{list})\prod_i\max(C_1(u_i),\nu_{1,9}(u_i))\prod_j\nu_{1,9}(v_j).
\]

## 2. `I2` and `UV_FEAS` carry no derivation of `SD_FRAME`

**`I2` (increment-birth bound).** The existence theorem lists two unproved inputs, `(I1)` and `(I2)`. Input `(I2)` is the increment-birth bound `(IB)`: for every probe `F_pi = (nu, chi, f)` of a frame list and every `0 <= j < N`,
\[
|\mathrm{Cov}_{\mu_a}(F_\pi, D_j)|\le C_{\pi,\eta}\|\chi\|_{C^3} L^{(1+\eta)(j-N)}\|I_j\|_j/\|\chi\|_\infty ,
\]
with `eta in (0,1)`, fixed odd `L`, `C_{pi,eta}` independent of `j, N`, and uniformity in cutoff, volume, and member. The proposition introducing `(IB)` begins literally: `Assume (SD) and (LF) ... Assume also the following increment-birth bound ...`. The frame-transport condition `(FT)` it establishes is defined under `Assume (SD)`, and its clause `(FT2)` states that the limits exist by `(SD)`. The scope paragraph after the verification proposition declares that a probe of a frame list has a scalar-sector list, with stress candidates and Ward words entering only as single insertions covered by that proposition. Therefore `(IB)` bounds a scalar probe against the single-insertion Ward-source increment under `(SD)`-type hypotheses; it neither quantifies over two-frame-plus-scalar lists nor bounds their joint moments. The remark attached to `(IB)` states that its own proof is not supplied: the residual against frame fields lies outside the operator-product-expansion dictionary, and that expansion itself takes input `(I1)`.

**`UV_FEAS`.** The ultraviolet stability proposition requires `0 < beta_B <= 1/7`, `D' = 3A_L/2 + 2E`, and
\[
D'\gamma^2 \le R_1(\beta_B):=(1+\beta_B)^2-1,\qquad
2E\gamma^2 \le R_2(\beta_B):=1-(1+\beta_B)^{-2},\qquad
(\gamma^2+C_{\kappa_*})\gamma^4\le\theta_B,
\]
plus finitely many smallness conditions. The constructible rational witness `A_L = 1, E = 0, D' = 3/2, beta_B = 1/7, gamma^2 = 15/343` satisfies `D' gamma^2 = 45/686 <= 210/686 = 15/49 = R1(1/7)` (slack `165/686`), `2E gamma^2 = 0 <= 15/64 = R2(1/7)`, and `gamma^2 <= 10/49 = max admissible gamma^2`; the same witness fails at `beta_B = 1/100` because `45/686 > 201/10000`. The block contains no occurrence of `Schwartz`, `cumulant`, `J_C`, `frame`, or `D_W`. It is a parameter condition only.

**Consumer-graph closure.** In the statement-locked dependency graph, no rule outputs the frame-list source condition. Closing only the stress input and the ultraviolet parameter node yields neither the frame-list source condition nor the frame-covariance, all-field Wightman, existence, or Clay targets. The frame-list condition occurs as an input only to the frame-covariance step and is a singleton cut for the downstream existence/Wightman/Clay target.

**Conclusion.** There is no non-circular formal derivation of `SD_FRAME` from `I2` plus `UV_FEAS`. Any derivation that assumes `(SD)` to state `(IB)` is circular and does not remove the leaf.

## 3. Exact finite-dimensional separation at declared model scope

### 3.1 Dyadic family

For every even integer `N >= 4`, let `p = 2^{-N^2}`, `f = 2^{N^2/2}`, `s = 2^N`, and take the three-atom probability space with variables `(X, Y, Z)`:
- `(0, 0, 0)` with weight `1 - p`;
- `(f, f, s)` with weight `p/2`;
- `(-f, -f, s)` with weight `p/2`.

All quantities are exact dyadic rationals. Exact identities and bounds:
- positive normalized weights; positive measure, hence reflection-positive; the moment Gram matrix on `(1, X, Z)` has leading minors `1`, `1`, and `p s^2 (1 - p s)`, all strictly positive; translation and hyperoctahedral actions are trivial on constant configurations;
- `E[X^2] = E[XY] = p f^2 = 1` exactly;
- `E[X Z^l] = 0` for every `l >= 0` (exact cancellation of the two nonzero atoms);
- `E[Z^k] = p s^k = 2^{kN - N^2} <= 2^{\lfloor k^2/4\rfloor} <= 2^{k^2/4}` for every `k >= 1` and integer `N` (exact exponent inequality `4(kN - N^2) <= k^2 - (k mod 2)`);
- two-frame-plus-scalar moments diverge:
\[
E[XYZ] = 2^N,\qquad
\kappa_3(X,Y,Z) = 2^N(1 - 2^{-N^2}) > 2^N - 1,\qquad
\mathrm{Var}(XZ) = E[X^2 Z^2] = 4^N.
\]

**Quantifier violation.** For any proposed constant `C` and Schwartz order `q` on a fixed nonzero test shape `phi` with `Q_q(phi) > 0`, every even `N` with `2^N > C Q_q(phi)` violates the uniform joint Schwartz bound for the two-frame-plus-scalar list. Explicit exact witnesses include `2^20 = 1,048,576 > 10^6`, `2^102 > 2^100`, and `2^1002 > 2^1000`. Thus the printed one-frame-plus-scalar, scalar, and bare two-point bounds together with reflection positivity cannot imply `L2F`.

### 3.2 Filtered model satisfying a declared algebraic `(IB)` and exact `UV_FEAS`

At `N = 4`, take the base atoms above times independent Rademacher increments `d_0, d_1, d_2, d_3 in {+1, -1}` with uniform weight `2^{-4}` (48 atoms). Let `G_{j+1} = sigma(base, d_{j+1}, ..., d_3)` for `j = 0, 1, 2, 3`. Then:
- `E[d_j | G_{j+1}] = 0` exactly on every cell;
- with `I_j = d_j` and `T_j = 0`, so `D_j = I_j - T_j I_j = d_j`, and for every base-measurable probe `F_pi` in `{1, X, Z, XZ, Z^2, X^2 Z, XYZ}`, `Cov(F_pi, d_j) = 0` exactly for all `j`;
- the declared algebraic `(IB)` inequality holds exactly: with fixed odd `L = 5`, `eta = 1/2`, `C_{pi,eta} = 1`, `||chi||_{C^3} = ||chi||_inf = ||I_j||_j = 1`, the right side is `5^{(3/2)(j-4)} > 0` for every `j`, while the left side is `0`;
- the exact `UV_FEAS` inequalities hold with the witness `A_L = 1, E = 0, D' = 3/2, beta_B = 1/7, gamma^2 = 15/343`;
- the two-frame-plus-scalar bound fails at the same `N`: `Var(XZ) = 256 = 4^4` and `E[XYZ] = 16 = 2^4`; across the even-`N` family the same construction has `(IB)` satisfied with zero covariance and `E[XYZ] = 2^N` unbounded.

**Scope firewall.** This finite-dimensional model satisfies a declared algebraic analogue of `(IB)`. The stress input `I2` is a statement about the actual-Wilson lattice law, not a finite-model axiom. The model is not a construction or counterexample inside actual four-dimensional SU(2) Wilson lattice gauge theory and is not a counterexample to the truth of `SD_FRAME` for actual Wilson theory. It demonstrates only that the written inequality content of `(IB)` plus `UV_FEAS` does not imply the two-frame-plus-scalar estimate.

### 3.3 Corruption controls

All deterministic negative controls fire: (i) dropping the negative atom breaks `E[XZ] = 0` (`E[XZ] = 1/32` at `N = 4`); (ii) scaling `s -> 2s` doubles `E[XYZ]`; (iii) `p > 1` violates positivity; (iv) dropping the zero atom breaks normalization; (v) a constant increment breaks `E[d_j | G_{j+1}] = 0`; (vi) a probe depending on `d_0` has covariance `1`, so a zero-right-side `(IB)` with `C = 0` fails.

## 4. Shortest chain and exact failing lemma

1. `L2F` follows from `(PB2)` through the printed transfer machinery (test decomposition into separated product pieces, product-piece bound, and list-independent convergence/symmetry transfers).
2. Applying the frame two-point covariance machine to `A = Psi_1` and `F = Psi_2 F_sc`, where `F_sc` is the scalar product, yields `(PB2)` from:
   - `(H_var2)`: a uniform bound on `Var(Psi_2(u_2) F_sc)`, equivalently on `E[Psi_2(u_2)^2 F_sc^2]`, for separated product pieces; and
   - `(H_UV2)`: an averaged ultraviolet birth bound for the mixed source `Psi_2 F_sc` against `Psi_1` at separation `d0/2`.
   Hence `(H_var2) + (H_UV2) => (PB2) => L2F`.
3. The bare two-point theorem requires separation `d0 > 0` and has no coincident-frame variance; the scalar and one-frame verifications give no two-frame-plus-scalar product bound; the averaged ultraviolet lemma covers admitted frame or fixed scalar-product sources, or three first sources, and explicitly excludes extra tensor-source families. The dyadic model has `Var(XZ) = 4^N` diverging with all printed one-frame/scalar/bare-two-point bounds satisfied; the filtered model shows `(IB)` does not supply `(H_var2)` either.
4. Therefore the exact minimal missing lemma remains `L2F`, equivalently `(PB2)`, with sufficient analytic package `(H_var2) + (H_UV2)`.

## 5. Scope and reproducibility

- All source statements are line-locked against the frozen primary manuscript files; their SHA-256 fingerprints are: Section 7 source `0f5cfd284ebfe28a8e0744d66420c64f735a9e316c4dbee2c96dad3d3e5813bf`; Section 8 source `6d8db1e10089f9c52cc5aeebb64b218bfad745d97bdb936d6d0777cdefeb590e`; Section 3 source `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`; Section 1 source `3a7f1357a928a20d520e189265ea8c76baae9f6cf6be3b8c631c14c1f47e1cfa`.
- All moment identities, positivity checks, exponent inequalities, graph-closure checks, fixed-parameter inequalities, and corruption controls are exact integer/rational computations in a deterministic standard-library script: 171 checks, 0 failures, two fresh runs byte-identical (log SHA-256 `c7c17d66310046fc56601f357eb37aeeed58d7d7fc9474d1407e8f02252d118b`).
- This note proves no actual four-dimensional SU(2) Wilson existence, mass gap, continuum, frame-covariance, or Clay-level statement. `SD_FRAME` for actual Wilson theory remains open; no toy, finite-model, model-class, or conditional result is promoted to an actual-Wilson theorem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
