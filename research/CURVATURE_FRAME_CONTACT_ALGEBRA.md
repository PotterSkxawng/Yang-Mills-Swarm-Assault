# Curvature-frame contact algebra: metric-skew dimension 6, 18 isolated Lie actions, and a noncanonical full-block contact

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (exact finite representation theory): for the hypercubic group `B4` (order 384) acting on `V19=A⊕W ⊂ F=Sym²(Λ²R⁴)` (dim 19), `dim Hom_{B4}(Λ²,End V19)=10`. With the `O(4)`-invariant inner product induced from `Sym²(Λ²R⁴)`, the contact space splits as `4` symmetric-adjoint plus `6` skew-adjoint contacts: `dim Hom_{B4}(Λ²,so(V19))=6`, `dim Hom_{B4}(Λ²,Sym² V19)=4`.
  2. `PROVED` (exact rational certificate): explicit rational bases of all 10 contacts and of the 6-dimensional metric-skew space `S` are supplied and certified (`contact_certificate.json`); the canonical derivative contact `dD` is metric-skew and has coordinates `(-2,1,-2,0,1,1)` in the certified `S` basis.
  3. `PROVED` (exact polynomial classification): the Lie-algebra homomorphism locus `S_Lie={K∈S: K([X,Y])=[K(X),K(Y)] for all X,Y∈so(4)}` is exactly 18 isolated real points including `0`. In the certified splitting `S=S_A⊕S_W⊕S_cross`, every solution has zero cross coordinate and factorizes as `3 A-sector choices × 6 W-sector choices`; the complete list is given in Theorem 2 below. In particular there are no non-zero continuous Lie-action families inside the metric-skew contact space.
  4. `PROVED` (explicit counterexample to algebraic rigidity): the full-block metric-skew Lie contact with coordinates `(2,1,0,0,-1,0)` is not conjugate to `dD` under the `B4`-commutant: the conjugation invariant `I(K)=Σ_p tr(K(X_p)²)` equals `-96` for it and `-192` for `dD`. Hence `B4`-equivariance + `O(4)`-invariant skewness + the infinitesimal `SO(4)` Lie identity do **not** force the canonical frame contact `dD`; the dynamical twisted/one-frame identity (and matching the frame law) is logically indispensable.
- **Scope:** exact finite-dimensional representation/algebra on the curvature-frame index module. Not an actual 4D SU(2) Wilson theorem: actual-Wilson `(I2)`, frame `E1`, scalar reconstruction and mass gap remain `OPEN`; Clay status unchanged.
- **Constants:** `|B4|=384`; `dim F=21`, `dim F0=2`, `dim A=9`, `dim W=10`, `dim V19=19`; `dim Hom_{B4}(Λ²,End V19)=10`; `dim S=6`; `dim S_sym=4`; `|S_Lie|=18` (including `0`); `I(dD)=-192`, `I(2,1,0,0,-1,0)=-96`; metric weights `(2 on [P]², 1 on [P][Q], P<Q)`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`TOTAL PASS=25 FAIL=0`, pure Python 3 stdlib, 6.9 s), `contact_certificate.json` (explicit rational contact/skew bases).
- **One-line public summary:** On the curvature frame the 10 hypercubic-equivariant contacts split as 4 symmetric plus 6 skew-adjoint; imposing the SO(4) Lie identity leaves 18 isolated algebraic actions, including a full-block noncanonical action not conjugate to the canonical derivative contact, so scalar F3 plus symmetry and unitarity alone cannot force frame covariance.
- **Opening exploited:** the curvature-frame contact-space theorem `dim Hom_{B4}(Λ²,End V19)=10=3+5+1+1` with a 3-dimensional canonical commutant orbit and a 7-dimensional noncanonical gap, and its stated top open question whether the actual `R_ν`-frame contact can be pinned algebraically (Smith `sec08.tex`, `s08:frame-facts`, `s08:frame-cov`, `s07:prop:block`; seed conditional chain).
- **Ledger item moved:** frame-E1 contact gate of the Ward/F3-clustering-scalar Wightman reconstruction item (Campaign C14-L4): refined from a 10-parameter/7-gap dimension count to an exact metric-skew 6-space and a complete 18-point Lie-integrability classification with a certified noncanonical full-block contact outside the canonical orbit. Actual-Wilson status unchanged (`OPEN`).

---

## 1. Opening exploited → result → ledger status change

The preceding frame analysis established a 10-dimensional space of `B4`-equivariant linear contacts `K:so(4)=Λ²R⁴→End(V19)` on the curvature-frame index space, with block dimensions `3+5+1+1 =10` and a 3-dimensional orbit of the canonical derivative contact `dD` under the `B4`-commutant. That left a 7-dimensional noncanonical count and raised the question whether natural algebraic conditions - reflection positivity/unitarity (skew-adjointness) and the infinitesimal `SO(4)` Ward/Lie relation - reduce the contact to the canonical `dD` or leave genuine noncanonical alternatives.

Two results change the ledger status of this gate.

1. **The physically relevant skew-adjoint contact space is 6-dimensional, not 7.** Under the actual `O(4)`-invariant inner product on `Sym²(Λ²R⁴)` the 10-dimensional contact space splits exactly as `4` symmetric-adjoint plus `6` skew-adjoint contacts. The canonical `dD` lies in the 6-dimensional skew subspace. The earlier `7` is the arithmetic codimension `10−3` of the commutant orbit; it is not the dimension of unitary/skew contacts.
2. **Imposing the Lie algebra identity isolates, but does not eliminate, noncanonical contacts.** The equations `K([X,Y])=[K(X),K(Y)]` on the 6-dimensional skew space are quadratic and have exactly 18 real solutions including zero. All are explicitly listed, all are `B4`-equivariant and metric-skew, and one of them - `(2,1,0,0,-1,0)` in the certified basis - is a full-block action not conjugate to `dD` (different trace invariant `-96` vs `-192`).

Ledger change: the frame-E1 contact obstruction is now an exact algebraic classification, not a dimension count. Any conditional proof of frame `E1` must use the dynamical one-frame/twisted identity (or a group-matching condition on the frame law); `B4`-equivariance, an `O(4)`-invariant inner product, skewness and the Lie relation alone admit multiple full-block algebraic contacts.

---

## 2. Setup, notation and the metric correction

Let `F=Sym²(Λ²R⁴)` with coordinate basis `[P][Q]` for planes `P≤Q` (21 elements). The hypercubic group `B4` has order 384. The `O(4)`-invariant decomposition is
`F = F0 ⊕ A ⊕ W`, `F0=span{s,ω}` (dim 2), `A≅Sym²_0 R⁴` (dim 9), `W=F0^⊥∩A^⊥` (dim 10), and `V19=A⊕W` (dim 19).

The natural `O(4)`-invariant inner product on `Sym²(Λ²R⁴)` is **not** the unweighted coordinate dot product: in the polynomial product basis `[P][Q]`, its Gram weights are `2` on squares `[P]²` and `1` on off-diagonal products `[P][Q]` (`P<Q`), up to an overall scale. This is also forced by skewness of the infinitesimal action: with unweighted weights the derivation `dD` fails to be skew (e.g. `⟨dD J01([01][12]), [12]²⟩` vs `⟨[01][12], dD J01([12]²)⟩` differ by a factor 2). We use the weighted metric throughout; in the certified orthogonal integer basis of `V19` it is diagonal with values `(16,16,16,8,8,8,8,8,8,2,6,8,24,2,2,2,2,2,2)`.

For a contact `K:Λ²→End(V19)` and a fixed basis `X_0,…,X_5` of `Λ²` (`X_p=J_{ab}` for the six coordinate planes), a contact is: `B4`-equivariant if `K(bXb^{-1})=D(b)K(X)D(b)^{-1}`; metric-skew if `K(X)^*=-K(X)` for all `X`; and a Lie contact if `K([X,Y])=[K(X),K(Y)]` for all `X,Y∈so(4)`.

---

## 3. Theorem 1: exact contact dimensions and certified bases (`PROVED`)

**Theorem 1.** Let `B4` act on `V19⊂Sym²(Λ²R⁴)` and let `S` be the space of `B4`-equivariant metric-skew contacts `K:Λ²→End(V19)`.
1. `dim Hom_{B4}(Λ²,End V19)=10`.
2. `dim Hom_{B4}(Λ²,End V19)=4⊕6`, where the first summand consists of symmetric-adjoint and the second of metric-skew contacts.
3. `dD∈S`; in the certified basis of `S` its coordinate vector is `(-2,1,-2,0,1,1)`.

**Proof/verification.** The character of `V19` is computed both from the `B4` formulas and independently from the restricted representation matrices: `⟨χ_V19,χ_V19⟩=5` (five pairwise inequivalent `B4` irreducibles). Exact integer character inner products give `⟨χ_{Λ²},χ_{V19}²⟩=10`, and with `χ_{so(V19)}(g)=(χ_V19(g)²−χ_V19(g²))/2` and `χ_{Sym² V19}(g)=(χ_V19(g)²+χ_V19(g²))/2`, exact averages give `dim Hom_{B4}(Λ²,so(V19))=6` and `dim Hom_{B4}(Λ²,Sym² V19)=4`. (`checks.py` PASS lines: `dim Hom_B4(Lambda2,End V19)=10`, `dim Hom_B4(Lambda2,so(V19))=6`, `dim Hom_B4(Lambda2,Sym^2 V19)=4`.)

The certificate `contact_certificate.json` contains 10 explicit rational contact matrices (`all10`) and 6 explicit rational skew contacts (`skew6`). `checks.py` certifies independently:
- the 10 contacts are linearly independent (exact rank 10) and each is `B4`-equivariant, verified on three generators whose closure is all 384 elements; hence they span the full 10-dimensional space;
- the 6 skew contacts satisfy the metric-skew equations `M^T G + G M=0` exactly (`G=diag(16,16,16,8,8,8,8,8,8,2,6,8,24,2,2,2,2,2,2)` in the integer basis), are linearly independent, and span a 6-dimensional subspace; since `dim Hom_{B4}(Λ²,so(V19))=6`, they are a basis of `S`;
- the canonical derivative contact `dD`, constructed independently as the derivation of `Sym²(Λ²R⁴)` induced by `ad` on `Λ²`, is a linear combination of the certified skew basis with exact coordinates `(-2,1,-2,0,1,1)` and difference `0` on all 2166 matrix entries.

**Correction to the inherited count.** The prior `7`-dimensional noncanonical count `10−3=7` is an arithmetic codimension of the 3-dimensional commutant orbit inside the 10-dimensional contact space. It is not the dimension of skew-adjoint/unitary contacts; the exact `O(4)`-metric skew subspace has dimension `6`, with `4` symmetric complements. The inherited numbers `10` and the block decomposition `3+5+1+1` are independently confirmed.

---

## 4. Theorem 2: complete classification of Lie contacts in the skew space (`PROVED`)

Write coordinates in the certified `S` basis as `a=(a0,a1,a2,a3,a4,a5)`; the coordinates split by block support: `(a0,a1)` are the `End(A)` skew parameters, `(a2,a4,a5)` the `End(W)` skew parameters, and `a3` the cross `A↔W` skew parameter.

**Theorem 2.** For `K(a)=Σ_{l=0}^5 a_l K_l∈S`, the Lie defect `D(a)(X,Y)=K(a)([X,Y])−[K(a)(X),K(a)(Y)]` vanishes for all `X,Y` if and only if
```
a3 = 0,
a0(1−a1)=0,      a1(1−a1)=0,      a0²−4a1²=0,
a2(1−a4)=0,      a5(1−a4)=0,      a4+a4²−2a5²=0,
a2²−4a5²=0.
```
Equivalently, the real solution set is the Cartesian product `(a0,a1)∈{(0,0),(2,1),(−2,1)}` and `(a2,a4,a5)∈{(0,0,0),(0,−1,0),(2,1,1),(2,1,−1),(−2,1,1),(−2,1,−1)}`, with `a3=0`. There are exactly `3×6=18` solutions including `0`; all 18 satisfy the exact matrix Lie defect, and no nonzero continuous family exists.

**Proof/verification.** Every entry of `D(a)(X_p,X_q)` is a polynomial of total degree at most 2 with zero constant term in the six variables: a linear part from `K(a)([X,Y])` and a quadratic part from `[K(a)(X),K(a)(Y)]`. `checks.py` evaluates the exact sparse rational defect at `e_l`, `2e_l` and `e_i+e_j`, extracts the exact coefficients of the 6 linear and 21 quadratic monomials, and row-reduces the resulting system over `Q`. The exact row space has dimension 14 and equals the span of the eight displayed equations together with the six redundant consequences `a3²=0` and `a3 a_j=0` (`j=0,1,2,4,5`) of `a3=0` (PASS line: `exact quadratic Lie-defect ideal is spanned by 14 canonical equations`). Solving the eight equations over `R`: the second equation gives `a1∈{0,1}`; if `a1=0` then `a0=0`, and if `a1=1` then first/fourth give `a0=±2`. Independently, `a5(1−a4)=0`: if `a5=0` then `a4+a4²=0` gives `a4∈{0,−1}` and `a2=0`; if `a4=1` then `a4+a4²−2a5²=0` gives `a5=±1` and `a2²=4a5²` gives `a2=±2`. This yields the displayed 3 and 6 choices and 18 points. Direct exact sparse evaluation verifies defect `0` at all 18 (`checks.py` PASS line: `all 18 classified solutions satisfy exact Lie defect=0`). The canonical `dD` is the solution `a=(−2,1,−2,0,1,1)` (A choice `(−2,1)`, W choice `(−2,1,1)`).

---

## 5. Theorem 3: a full-block noncanonical Lie contact (`PROVED`)

**Theorem 3.** The contact `K*` with coordinates `(2,1,0,0,−1,0)` in the certified `S` basis is `B4`-equivariant, metric-skew, satisfies the Lie algebra identity exactly, acts nontrivially on both `A` and `W`, and is not conjugate to `dD` by any element of the `B4`-commutant.

**Proof/verification.** `K*` is one of the 18 solutions of Theorem 2 (`(a0,a1)=(2,1)`, `(a2,a4,a5)=(0,−1,0)`, `a3=0`), so all equivariance, skewness and Lie identities are certified there. Its `A` and `W` blocks are both nonzero in the block-support splitting of the certified skew basis, so it is a full-block action rather than a partial/trivial action. For any `G∈GL(V19)` commuting with `D(B4)`, conjugation preserves the trace invariant
`I(K)=Σ_{p=0}^5 tr(K(X_p)²)`.
Exact sparse evaluation gives `I(dD)=-192` and `I(K*)=-96`; hence no such `G` can conjugate `dD` to `K*`. (`checks.py` PASS line: `explicit noncanonical full-block Lie contact (2,1,0,0,-1,0) not conjugate to dD by GL commutant (trace invariant differs)`.)

**Consequence for the frame-E1 gate.** The algebraic conditions available before the dynamical twisted identity - `B4`-equivariance, an `O(4)`-invariant metric, skew-adjointness and even the infinitesimal `SO(4)` Lie identity - leave at least two distinct `B4`-commutant orbits of full-block actions. Therefore they cannot by themselves select the canonical derivative contact `dD`. Smith's `s08:frame-cov` uses the twisted one-frame identity essentially; any frame-`E1` proof must retain that dynamical input (or an equivalent group-matching/Ward-on-frame-list hypothesis) and cannot replace it by symmetry plus unitarity alone.

---

## 6. Relationship to inherited claims and errata

- The inherited `dim Hom_{B4}(Λ²,End V19)=10` and block dimensions `3+5+1+1` are confirmed by independent exact character computation and explicit rational bases.
- The inherited phrase "7-dimensional noncanonical contact gap" is valid only as the codimension `10−3` of the commutant orbit in the full contact space. The metric-skew (unitary) contact space has dimension `6` (`4` symmetric + `6` skew = `10`); it is not a 7-dimensional subspace. No prior claim of a 7-dimensional skew/unitary contact family is used.
- The canonical `dD` is correctly in the skew space only after using the `O(4)`-invariant metric weights `(2,1)` on `Sym²` products; the unweighted coordinate dot product in the product basis does not make `dD` skew. The certified basis, skew equations and Lie equations all use the correct weighted metric.
- The frame `E1` conditional chain of Smith (`(I2)+H` gives scalar `E1` and scalar reconstruction; full frame covariance needs extra two-frame, frame-Ward and annulus inputs) is unchanged; this report only sharpens the finite algebraic contact gate.

---

## 7. Checks, reproducibility and files

Run from this directory:
```
python3 checks.py > checks.log
```
Result: `TOTAL PASS=25 FAIL=0 time=6.9s` (pure Python 3 standard library; deterministic; no external packages, no network, no writes outside this directory).

The 25 PASS checks certify:
1. `B4` order 384, `Λ²` irreducible, integer orthogonal basis of `V19`, orthogonality to `F0`, diagonal `O(4)` metric, sample orthogonality of `D_V` and trace-character identity.
2. `End_B4(V19)` dimension `5`; exact character dimensions `10`, `6`, `4`; certificate sizes 10 and 6.
3. Rank 10 of `all10`; three generators generate `B4`; all 10 equivariant on generators; all 6 metric-skew; rank 6 of `skew6`; `dD` coordinates `(-2,1,-2,0,1,1)` with zero difference.
4. Exact Lie defect of `dD` zero; exact ideal row space of dimension 14 equal to canonical equations; exactly 18 solutions; all 18 exact Lie solutions; trace-invariant separation of `K*` from `dD`.

Files: `REPORT.md` (this report), `CLAIM.md` (claim/ledger contract), `checks.py` (verifier), `checks.log` (logged output), `contact_certificate.json` (explicit rational bases `all10`, `skew6`).

---

## 8. Scope, labels and OPEN items

**Final labels.** `PROVED`: Theorems 1-3 and all exact character/rational/quadratic computations above. `PROVED-CONDITIONAL` (inherited, cited): Smith's `thm:ward`, `s08:F3`, scalar `E1`/reconstruction conditional on `(I2)+H`, and frame covariance conditional on its extra hypotheses. `OPEN`: actual 4D SU(2) Wilson `(I1)/(I2)`, exact `d_C≤5` subtraction, finite-`κ` density floor, Ward/F3 on the actual Wilson trajectory, frame `E1` (including the dynamical determination of the actual contact `K`), scalar/full Wightman reconstruction, mass gap, Clay problem.

This work does not prove or refute any actual 4D SU(2) Wilson input. It determines the exact finite-dimensional contact algebra and proves that the algebraic/unitarity route to frame covariance has 18 isolated Lie-action alternatives, including full-block noncanonical contacts; the dynamical one-frame/twisted Ward input remains indispensable.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
