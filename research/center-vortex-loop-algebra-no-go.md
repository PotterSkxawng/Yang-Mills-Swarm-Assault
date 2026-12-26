# Loop-Algebra No-Go for Z2 Center-Vortex / Random-Cluster Representations of Actual 4D SU(2) Wilson

**Scope:** Exact results for the finite-volume 4D hypercubic SU(2) Wilson lattice gauge theory. **Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and the Clay problem remain OPEN.** The no-go below concerns the precisely stated Z2 center-vortex / Z2 random-cluster loop-functional class; it does not rule out non-center, thick-vortex, gluon-dressed, or signed non-Z2 dual representations.

## 1. Setup and SU(2) character algebra

Let `Lambda_L` be the finite periodic 4D hypercubic torus with side lengths `L >= 2`, link variables `U_e in SU(2)` with normalized Haar measure, and single-plaquette Wilson weight `w_x(U) = exp(x chi_{1/2}(U))`, `x > 0`, where `chi_j` are SU(2) characters and `chi_{1/2}(U) = Tr(U)`. For a closed lattice loop `C`, let `hol_C(U)` be its oriented product of link variables and define the normalized fundamental and adjoint Wilson loops

    O(C) := (1/2) chi_{1/2}(hol_C) = (1/2) Tr(hol_C),
    W_adj(C) := (1/3) chi_1(hol_C).

The exact character expansion is

    w_x(U) = sum_{j in (1/2)Z_{>=0}} c_j(x) chi_j(U),   c_j(x) = (2j+1) I_{2j+1}(2x) / x > 0  (x > 0),

with single-plaquette partition function `Z_1(x) = c_0(x) = I_1(2x)/x`.

**Theorem 1 (`PROVED`).** For every `U in SU(2)`,

    chi_{1/2}(U)^2 = 1 + chi_1(U),      O^2 = (1 + 3 W_adj) / 4.

*Proof.* The spin-1/2 tensor square decomposes as `1 ⊕ spin-1`, so `chi_{1/2}^2 = chi_0 + chi_1 = 1 + chi_1`. Explicitly, with `t = Tr U = 2 cos(theta)`, `chi_1(U) = sin(3 theta)/sin(theta) = 4 cos^2(theta) - 1 = t^2 - 1`. Divide by 4. `QED`

Equality `O^2 = 1` holds iff `|Tr U| = 2`, i.e. iff `U = +I` or `U = -I` (central elements). Exact rational quaternion, 2x2 matrix, and grid checks confirm this identity.

## 2. Z2 center-vortex / random-cluster loop algebra

**Theorem 2 (`PROVED`).** Let `v` range over any configuration space of Z2 vortex/random-cluster variables with weights summing to 1 (weights may be signed), and let `C -> W_v(C) in {+1,-1}` be the Z2 center charge given by `(-1)` to the mod-2 intersection/linking number of `C` with the vortex support. Then for every `v` and all closed loops `C, C1, C2`:

1. `W_v(C)^2 = 1`;
2. `W_v(C1) W_v(C2) = W_v(C1 triangle C2)`, where `triangle` is symmetric difference of mod-2 loops;
3. every integer-spin (trivial-center) representation has normalized adjoint loop `+1` identically.

*Proof.* Each `W_v(C)` is a product of signs `(-1)^{n_e}` over occupied support variables. Squaring any sign gives 1, and the product of signs on `C1` and `C2` equals the sign on their mod-2 symmetric difference. Integer-spin representations have trivial center character. `QED`

Consequently every such ensemble has `<W(C)^2> = 1` for every loop `C`, and predicts `<W_adj(C)> = 1` for every loop. These identities were verified exhaustively on all `2^12 = 4096` Z2 link configurations of the `3x2` torus, including two adjacent plaquettes sharing exactly one link and their 6-link outer symmetric-difference loop.

Independently, `pi_1(SU(2)) = 0`: SU(2) admits no nontrivial homomorphism from its loop group to its center Z2, so there is no exact topological center-valued loop homomorphism; center projection necessarily uses a nonlocal gauge-fixing/vortex-defect construction.

## 3. Second-moment and adjoint no-go on actual 4D SU(2) Wilson

**Theorem 3 (`PROVED`).** For every finite periodic 4D torus `Lambda_L` (`L >= 2`), every coupling `x > 0`, and every fundamental plaquette loop `C`:

1. `hol_C` is non-central with probability 1 under the actual SU(2) Wilson measure, hence `0 < <O(C)^2> < 1` and `<W_adj(C)> < 1`.
2. At small `x`,

       <chi_1(hol_C)> = x^2/2 - x^4/8 + O(x^6),
       <O(C)^2>      = 1/4 + x^2/8 - x^4/32 + O(x^6),
       <W_adj(C)>    = x^2/6 + O(x^4).

3. No Z2 center-vortex / Z2 random-cluster loop functional (Theorem 2) can reproduce the actual 4D SU(2) Wilson expectation of `O(C)^2` or of `W_adj(C)` at any `x > 0`. The forced identity `<O(C)^2> = 1` contradicts Theorem 3(1); as `x -> 0` the actual value tends to `1/4`, while the vortex value is `1`. For the exact single-plaquette model the certified rational brackets are `<O^2>(x=1) in [0.35030885991653237799, 0.35030885991653237799]` and `<O^2>(x=1/2) in [0.27941882838973075565, 0.27941882838973075565]`.

*Proof of (1).* On a finite lattice and finite `x > 0`, the Wilson weight is continuous and strictly positive on the compact product `SU(2)^{links}`, so the measure is mutually absolutely continuous with respect to product Haar. Under product Haar, the boundary links of a plaquette are independent Haar variables, so their ordered product is Haar-distributed and non-central almost surely (`{+I,-I}` has Haar measure 0). Mutual absolute continuity preserves this. Pointwise `O(C)^2 = 1` iff `hol_C in {+I,-I}` (Theorem 1 equality case); outside that measure-zero set `O(C)^2 < 1`. Hence its expectation is strictly below 1, and `(1 + 3<W_adj(C)>)/4 = <O(C)^2> < 1`. `QED`

*Proof of (2).* At order `x^2`, only `c_1(x) = x^2/2 + O(x^4)` on the plaquette itself and `c_{1/2}(x) = x + O(x^3)` can enter. A single `c_{1/2}` insertion cannot contribute (the other boundary links integrate to zero), and two distinct `c_{1/2}` plaquettes each have at least three boundary links with only one insertion, also zero; adjacent plaquettes share only one link and need a third plaquette, raising the order to `x^3`. Thus the exact `x^2` coefficient is the single-plaquette coefficient `c_1/c_0 = x^2/2 + O(x^4)`; dividing by 4 and using `O^2 = (1 + chi_1)/4` gives the stated series. `QED`

**Single-plaquette Bessel benchmark (`PROVED` exact).** For `dmu_x ∝ exp(x chi_F(U)) dU`, orthogonality gives `<chi_1> = c_1/c_0 = 3 I_3(2x)/I_1(2x)`, so

    <O^2>_single = (1 + 3 I_3(2x)/I_1(2x))/4,      <W_adj>_single = I_3(2x)/I_1(2x).

Certified rational intervals from the positive Bessel series `I_n(z) = sum_{k>=0} (z/2)^{2k+n}/(k!(k+n)!)` with geometric tail bounds (80 terms; widths below `1e-240` at `x=1` and `1e-289` at `x=1/2`) give `I_3/I_1 = 0.13374514655537647623...` at `x=1` and `0.03922510451964103528...` at `x=1/2`, both far below the center-vortex prediction `1`. The exact power-series coefficients `c_0 = 1 + x^2/2 + x^4/12 + ...`, `c_{1/2} = x + x^3/3 + x^5/24 + ...`, `c_1 = x^2/2 + x^4/8 + x^6/80 + ...` were checked in exact rational arithmetic.

## 4. What is excluded and what remains open

- **Ruled out (`PROVED`):** any Z2 center-vortex / Z2 random-cluster / vortex-sheet loop-functional in which the fundamental Wilson loop is the Z2 center charge `±1`, on the actual finite-volume 4D SU(2) Wilson model at every coupling `x > 0`, including signed weights; also any center-only dual representation predicting normalized adjoint Wilson loops identically `1`.
- **Not ruled out (`OPEN`):** non-center or thick-vortex models with additional continuous/gluon degrees of freedom, models with explicit adjoint/Higgs fields, non-Z2 dualities, and signed non-center regroupings. Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and the Clay problem remain `OPEN`.
- **Consumer consequence:** a viable duality/random-cluster route must carry non-center (adjoint) degrees of freedom and reproduce `O^2 = (1 + 3 W_adj)/4`, not a Z2 ±1 loop algebra. Matching only first moments of fundamental loops is insufficient.

## 5. Reproducibility

All assertions are checked by deterministic pure Python 3 standard-library exact `Fraction` arithmetic (`30 PASS / 0 FAIL`): exact SU(2) character identities on rational unit quaternions and matrices, exhaustive `2^12` Z2 loop-algebra check on the `3x2` torus, exact rational power series for character coefficients and expectations, and certified Bessel intervals. No floating-point decision is used in any assertion.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
