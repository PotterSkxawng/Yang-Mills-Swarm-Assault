# Frame-contact normalization in C14-L4: exact orbit branches and the sharp codimension for scalar-to-frame Ward covariance

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (exact finite `B4` representation computation): for `F=Sym^2(Lambda^2 R^4)=F0 (+) A (+) W`, `V19=A (+) W`, the contact space `C=Hom_{B4}(Lambda^2,End V19)` has dimension `10` with block dimensions `3+5+1+1` (`End A`, `End W`, `A->W`, `W->A`); `End_{B4}(A)=2`, `End_{B4}(W)=3`, `Hom_{B4}(A,W)=0`, `End_{B4}(V19)=5`. The commutant orbit of the canonical derivative contact `dD` has dimension `3` (centralizer dimensions one on `A` and one on `W`), hence the unnormalized `N=0` covariance locus has codimension `7` in `C`.
  2. `PROVED` (exact branch dimension theorem): the Smith orbit-representation branches have dimensions `dim C(N=0)=3`, `dim C(N=A)=6`, `dim C(N=W)=7`, `dim C(N=V19)=10`. For the frame-E1 theorem `thm:euclidean(iii)`, nonzero stress correlation excludes `N=A,V19`, so only `N in {0,W}` are allowed. The `N=0` orbit lies inside the `N=W` family, so the normalized-frame covariance locus has dimension `7` and **codimension `3`**, not `7`. In coordinates it is: (a) one linear condition `K_{W->A}=0`, and (b) two conditions saying `K_{AA}` lies in the one-dimensional `B4`-commutant orbit of `dD_A` in the 3-dimensional space `Hom_{B4}(Lambda^2,End A)`.
  3. `PROVED` (exact scalar-blindness): `Hom_{B4}(Lambda^2,End 1)=0`; the scalar-sector Ward/F3 identity only sees the trivial index module and therefore imposes none of the 10 frame-contact conditions. In particular `K=0` is not covariantizable even after normalization (`K=0` is not in the `N=0` or `N=W` families), yet scalar F3 cannot exclude it.
  4. `PROVED-CONDITIONAL` / scope clarification: Ward/F3 from `(I2)` and scalar Wightman reconstruction on `D_0` from `(I2)+H` are unchanged. Frame `E1` still needs the dynamical inputs `(SD)` (two-frame lists), the Ward identity on frame lists, and `(AN)`; after Smith's normalized-frame construction the contact part is a codim-3 condition, not a 7-condition gap. All actual 4D SU(2) Wilson inputs remain `OPEN`.
- **Scope:** exact finite `B4` representation theory and source-locked conditional reading of Smith TeX (`thm:frame-cov`, `thm:euclidean(iii)`, `s08:def-ward`, `s08:eq-twisted`, `s08:spin-form`). No actual-Wilson theorem, no construction of a full actual-Wilson frame field, no mass-gap or Clay claim.
- **Constants:** `dim C=10`, blocks `(3,5,1,1)`, `dim End_{B4}(V19)=5`, centralizers `(1,1)`, orbit `3`; branch table `(N=0:3, N=A:6, N=7, N=V19:10)`; codim `7` for unnormalized `N=0`, codim `3` for normalized `N in {0,W}`.
- **Files:** `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log` (`TOTAL PASS=66 FAIL=0`, pure Python 3 stdlib, deterministic, no file reads).
- **One-line public summary:** Exact `B4` contact-space branch dimensions show that Smith's normalized-frame covariance needs only three contact conditions (not seven), while scalar Ward/F3 is blind to all ten frame-contact parameters, isolating the frame-E1 contact lemma.
- **Opening exploited:** earlier report exact contact-space count `dim Hom_{B4}(Lambda^2,End V19)=10=3+5+1+1`, orbit dimension 3, asserted 7-dimensional noncanonical gap; earlier report minimal cut sets and source verdict; Smith `thm:frame-cov` normalized-frame branch `N in {0,W}`; report C14 ledger row `C14-L4` and earlier report/278 scope locks.
- **Ledger item moved:** `C14-L4` (frame-E1 contact gate). The entry `frame E1 7-dim contact gap` is refined: `7` is the codimension only for unnormalized `N=0` covariance; for the normalized frame actually used in Smith `thm:euclidean(iii)` the sharp allowed family has dimension `7` and codimension `3`. The minimal missing frame contact lemma is the codim-3 normalization condition, in addition to the already named `(SD)`, frame Ward, and `(AN)` inputs.

---

## 1. Opening exploited -> result -> ledger status change

earlier report computed the `B4`-equivariant contact space `C=Hom_{B4}(Lambda^2,End V19)` of dimension `10` and the conjugacy orbit of `dD` of dimension `3`, and concluded a "7-dimensional noncanonical contact gap" and "7 independent additional conditions" for frame covariance. earlier report correctly isolated `N=0`/`N=W` in its cut sets but repeated the 7-dimensional wording for the frame gate. report C14 ledger row `C14-L4` carries "frame E1 7-dim contact gap OPEN". The opening is that Smith's `thm:frame-cov` does **not** require `N=0`: it allows `N=W` (and `G_hat=1` on `W`), normalizing the frame on `A` only. The dimension of the `N=W` allowed family was not computed in the seed reports.

Result: exact pure-stdlib recomputation of the `B4` action on `F=Sym^2(Lambda^2 R^4)` and `V19=A(+)W`, the 10-dimensional contact space, the 5-dimensional commutant, the 3-dimensional `dD` orbit, and all four branches of Smith's orbit representation. The `N=W` branch has dimension `7`; it contains the `N=0` orbit; for the frame-E1 theorem only `N in {0,W}` are compatible with nonzero stress correlation. Therefore:

- unnormalized `J` covariance (`N=0`): codim `7` (orbit dim `3`);
- normalized `hat J` covariance (`N=0` or `N=W`): codim `3` (allowed family dim `7`);
- `N=A` family dim `6` (excluded by nonzero stress correlation), `N=V19` dim `10` (excluded).

Ledger change: `C14-L4` contact gate sharpened from "7-dim gap" to "7-dim allowed contact family / codim 3 for the normalized frame; 7 conditions only for unnormalized `N=0`", with the exact block/centralizer computation certified. Actual-Wilson status remains `OPEN`.

## 2. Exact representation and branch theorem

Let `Lambda^2=Lambda^2 R^4` (dim 6), `F=Sym^2(Lambda^2)` (dim 21), `F0=span{s,omega}` (dim 2), `A=iota(Sym^2_0 R^4)` (dim 9), `W=(F0 (+) A)^perp` (dim 10), and `V19=A (+) W`. Let `C=Hom_{B4}(Lambda^2,End V19)`.

**Theorem 1 (`PROVED`, exact finite algebra).**
1. `dim C=10`, with block decomposition
   `C = Hom_{B4}(Lambda^2,End A) (+) Hom_{B4}(Lambda^2,End W) (+) Hom_{B4}(Lambda^2,Hom(A,W)) (+) Hom_{B4}(Lambda^2,Hom(W,A))`,
   of dimensions `3 (+) 5 (+) 1 (+) 1`.
2. `dim End_{B4}(A)=2`, `dim End_{B4}(W)=3`, `Hom_{B4}(A,W)=0`, `dim End_{B4}(V19)=5`.
3. `dD(X)` is a nonzero `B4`-equivariant contact, kills `F0` and preserves `V19`. Its commutant orbit `{G dD G^{-1}}` in `C` has dimension `3`: the stable centralizer in `End_{B4}(V19)` is one-dimensional on `A` (scalar on the `3 (+) 6'` B4 module) and one-dimensional on `W` (scalar on `2 (+) 6'' (+) 2`). Equivalently, the orbit has dimension `1` on the `3`-dimensional `End A` block and `2` on the `5`-dimensional `End W` block.
4. **Branch dimensions:** with `N subset V19` the Smith orbit-representation subspace:
   `dim C_{N=0}=3`, `dim C_{N=A}=6`, `dim C_{N=W}=7`, `dim C_{N=V19}=10`.
5. **Sharp normalization theorem:** The `N=W` family is characterized by `K(W) subset W` (the one-dimensional block `Hom_{B4}(Lambda^2,Hom(W,A))` vanishes, one linear condition) and by `K_{AA}` lying in the one-dimensional commutant orbit of `dD_A` inside the three-dimensional space `Hom_{B4}(Lambda^2,End A)` (two further conditions). It contains the `N=0` orbit. Hence the normalized-frame covariance locus has dimension `7`, codimension `3`; the unnormalized `N=0` locus has dimension `3`, codimension `7`.
6. **Scalar blindness:** `Hom_{B4}(Lambda^2,End 1)=0`. Scalar-sector Ward/F3 (`s08:F3`) acts on the trivial scalar index module, so it never tests `K|_{V19}` and constrains none of the 10 coordinates. `K=0` satisfies scalar F3 but lies in neither the `N=0` orbit nor the `N=W` family.

**Proof/verification.** `checks.py` constructs `B4` explicitly as all 384 signed permutation matrices, builds the induced signed-permutation action on `Lambda^2` and on the 21 basis vectors `[P][Q]` of `F`, constructs `A` from the exact `iota` map, and computes `B4` invariants by exact orbit sums. It obtains bases of dimensions `7=dim End_{B4}(F)` and `10=dim Hom_{B4}(Lambda^2,End F)`, verifies equivariance and that every contact kills `F0` and preserves `V19`. Exact character inner products over all 384 elements give block dimensions `(3,5,1,1)`, `End_{B4}(V19)=5`, and `End_{B4}(A)=2`, `End_{B4}(W)=3`. Exact rank computations give block ranks `(3,5,1,1)`, the commutant dimension `5`, `dD` in the span, centralizer dimension `2`, and orbit dimension `3`; the `A` and `W` centralizers are computed separately as `1` and `1`. The branch formula uses the standard orbit decomposition `V19 = N (+) V19/N`, `N in {0,A,W,V19}` (Smith `thm:frame-cov`/`s08:rigidity`), and the exact block dimensions. ∎

**Erratum/refinement E-268-1.** earlier report's sentence "frame covariance requires 7 independent additional conditions" is correct only if one insists on `N=0` (unnormalized frame `J`). Smith's `thm:frame-cov` normalizes `J` to `hat J=J(G_hat ·)` and permits `N=W`; the normalized-frame covariance locus has codimension `3`, not `7`. report C14 ledger wording "frame E1 7-dim contact gap" should be read as "7-dimensional allowed `N=W` family (codim 3)" unless unnormalized covariance is being demanded. The seed count `dim C=10=3+5+1+1`, orbit `3`, and unnormalized codim `7` are confirmed.

## 3. Consequence for the C14-L4 chain

- **Ward/F3 from `(I2)`** and **scalar Wightman reconstruction on `D_0` from `(I2)+H`** are unchanged: their cut sets are the earlier report ones (`{I2}` for F3; `{E,I2}` for scalar E1/reconstruction). No new scalar-sector input is created by this report.
- **Frame E1 (`thm:euclidean(iii)`)** carries the extra dynamical hypotheses `(SD)` on two-frame lists, the Ward identity on one-frame-plus-scalars lists, and `(AN)`. The contact parameter must additionally satisfy the normalized-frame condition. In the `N=W` branch, `G_hat=1` on `W` and rescales the `A` components (`3` and `6'` B4 irreps) by one relative parameter; the `W`-side contact remains a free six-dimensional block, so frame covariance is not equivalent to uniqueness of the contact.
- **Minimal missing frame contact lemma (isolated):** the actual Wilson frame contact `K_1` satisfies `K_1(W) subset W` and `K_{1,AA} in G_A dD_A G_A^{-1}` (codim 3), together with `(SD)`, frame-list Ward identity, and `(AN)`. This is a genuine dynamical input; it is invisible to scalar F3 and cannot be obtained from `B4` symmetry alone. The unnormalized `N=0` strengthening would require the full `K=G dD G^{-1}` orbit (codim 7) and is strictly stronger than what `thm:frame-cov` needs.
- **Actual-Wilson scope:** `(I1)`, exact coincident subtraction, `(I2)`, `E`/Hyp. 10.16, seed `D_N<=2/137`, actual Wilson Ward/F3, scalar/frame `E1`, scalar Wightman reconstruction, and the mass gap all remain `OPEN`. This report is finite representation theory plus a source-locked conditional refinement; it does not prove any actual 4D SU(2) Wilson hypothesis.

## 4. Reproducibility

Run `python3 the working archive report/checks.py` (pure Python 3 stdlib, deterministic, no file reads). Output is `TOTAL PASS=66 FAIL=0` in `the working archive report/checks.log`. Coverage includes: 384-element B4 orbit computation of `End(F)` and `Hom_{B4}(Lambda^2,End F)`; exact character inner products for all block/Hom dimensions; verification that contacts kill `F0` and preserve `V19`; explicit `dD` equivariance, `F0`-vanishing and membership in the contact basis; commutant basis and centralizer/orbit dimensions; A/W block ranks; branch dimensions and codim calculations; scalar contact vanishing; and a concrete commutant-conjugated `dD` preserving `W`.

**Final labels.** `PROVED` finite: Theorem 1 items 1-6 and the branch/codimension table. `PROVED-CONDITIONAL`: source-locked frame-E1 consequence on the named Smith hypotheses (`thm:frame-cov`, `thm:euclidean(iii)`) and the earlier report `(I2)+H` scalar chain. `OPEN`: all actual 4D SU(2) Wilson inputs, frame E1, scalar reconstruction on actual Wilson data, and the mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
