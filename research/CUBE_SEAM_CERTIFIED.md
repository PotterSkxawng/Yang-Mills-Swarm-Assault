# report - E4 Certified Computation: Cube-Block Seam Factorization, All-Spin Positivity, and `(CB1)`/KP Rational Certificates

**Slot:** report (Campaign C08, E4 Computation/Certification 4) · **Wave:** report
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All finite/exact statements below are statements about finite spin-network amplitudes or rational arithmetic, **not** proofs about the actual 4D SU(2) Wilson measure; actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and the Clay mass gap remain `OPEN`.

---

## 0. Verdict at a glance

1. **New certified computation / theorem (`PROVED`): exact cube-block seam factorization and all-spin positivity for a lattice-embeddable cyclic family.**
   - For any connected support `A` obtained as the mod-2 boundary symmetric difference of unit 3-cubes on `Z^4` such that no two cubes share a 2-face, every seam link belongs to exactly two cubes (degree 4), and every cube is incident to at most two seam links, the spin-network amplitude with all six faces of cube `i` in representation `a_i/2` (`a_i∈Z≥1`) is
     ```
     Amp_A(a_1,...,a_m) = ∏_{i=1}^m (a_i+1)^{-4} > 0 .
     ```
     Consequently the full activity `I(A;β)=Σ_{a_i≥1} ∏_i t_{a_i}(β)^6 Amp_A(a) = ∏_i [Σ_{a≥1} t_a(β)^6 (a+1)^{-4}] > 0` for every `β>0` (all `t_a=2(a+1)I_{a+1}(β)/I_1(β)>0`).
   - Proof: cutting one cube along a seam edge, the other 11 degree-2 links contract (exact union-find component table) to `8` components of size 3, two of which carry the four seam corners; for two seam edges all `8` components remain separate and size 3 (four seam components). Hence each cut cube is scalar × `J_a` on each endpoint pair of each seam occurrence, with no component mixing distinct seams. Under the Haar integral at a seam link, `J_a⊗J_a` contracted with `D^a(U)⊗D^a(U)` is a scalar constant (`±(a+1)`, Schur) independent of `U`; the four-occurrence seam integral therefore factorizes and multiplies the per-cube scalars.
   - This **proves the all-spin statement** for every two-cube single-seam `(6,6)` complex (all `120` weight-12 Z⁴ seam classes of report are of this form), replacing report's 3-spin-pair check and its `PROOF SKETCH WITH GAPS` tree factorization; and it extends to cyclic geometry.
   - **First cyclic (non-tree) lattice-embeddable certification:** the 4-cube ring (bases `(1,1,0,0),(2,2,0,0),(3,1,0,0),(2,0,0,0)`, span `(0,1,2)`, 24 faces, degree profile `{2:40,4:4}`, pair shares `(1,1,1,1,0,0)`) has exact all-fundamental amplitude
     ```
     Amp = 1/65536 = 2^{-16} = (1/16)^4 ,
     ```
     exactly the product formula; likewise the 3-cube chain gives `1/4096 = (1/16)^3`. No negative lattice-embeddable amplitude was found here; the report abstract `Amp=-1/8` support remains non-lattice. Global sign `I(A)≥0` for **all** lattice-embeddable supports remains `OPEN`.
   - Degree-2 block: the `2×1×1` box boundary (10 faces, 20 degree-2 links) has fundamental `Amp=1/256=2^{-8}>0`; all-degree-2 supports are positive for all spins (`(a+1)^{loops-|L|}`).
2. **Certified `(CB1)` / KP rational audit (`PROVED` exact arithmetic, re-verified).**
   - `X_T=1/8192` does **not** imply `ψ_T≤1/4097`: rank-2 spectrum certificate `2x−x²/(1−x)²−1/4097 = 50311169/1125899856515072 ≈ 4.4685×10^{-8}>0` at `x=1/8192` (`ψ=2.4412572202e-4>1/4097`). `2/8192−1/4097=1/16781312>0`; `(CB1)` requires a rank/multiplicity repair, not the scalar `2x−3x²` bound.
   - Wrapping constant: universal `|D|≤32 C n_0^4 e^{-ca n_0}`; the `17C` form is valid only if `e^{-ca n_0}≤1/16` (put into `n_0^crit`).
   - Literal `(UCA)` counterexample re-certified by rational bound: `256 log(1.01)>256·(199/20000)=1592/625=2.5472>2/137=0.0145985`.
   - Twice-spin 6j exact sign: `{0 2 2; 2 2 2}=-1/3` (negative; `180/363` negatives in labels 1..4 from report/104).
3. **Bridge / status.** These are finite lattice-embeddable spin-network and rational-certificate results. They give no actual 4D SU(2) Wilson estimate: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and the mass gap stay `OPEN`; no a Clay-level result/a breakthrough claim.

---

## 1. Cube-block seam theorem (proof chain)

Let `V_a` be the SU(2) irrep of dimension `d_a=a+1`, with invariant bilinear form `J_a`. On a cube boundary with all six faces labelled `a`, write the corner index at face `f`, corner `k` as `x_{f,k}` (`k mod 4`).

**Lemma 1.1 (cut-cube tensor; `PROVED` by exact component enumeration).** Cut one seam edge `e` of a cube, keeping all other links degree 2. Integrating every degree-2 link gives the unique rank-1 invariant pairing `(1/d_a)J_a` between the two corner variables of that link (δ-form for opposite signs, ε-form for equal signs). The 11 pairings pair all 24 corner variables into `8` chains of size 3 (table `cube_components.py`); exactly two chains contain seam corners, one pairing the two "left" seam corners and one the two "right" seam corners. Thus
```
CutCube_e(x) = c(a) · J_a(left_1,left_2) · J_a(right_1,right_2) ,
```
with `c(a)` independent of the face indices. With two seam edges (each incident to two faces, no shared link), the same enumeration gives again `8` chains of size 3 with four separate seam chains (no chain joins two seam edges); the cut tensor is a product of two independent copies of the above, one per seam edge. (Verified for the three-cube chain and the 4-cube ring.)

**Lemma 1.2 (seam character constancy; `PROVED`).** Let the two occurrences of spin `a` at the seam link have matrices `D^a(U)^{s_1}`, `D^a(U)^{s_2}`. Contracting with `J_a⊗J_a` gives
```
Φ_a(U) := Σ J_a(x_1,x_2)J_a(y_1,y_2) D^a(U)^{s_1}_{x_1 y_1} D^a(U)^{s_2}_{x_2 y_2} = ε_a (a+1) ,
```
independent of `U` (Schur orthogonality: `J_a D^a(U) J_a^{-1}=D^a(U^{-1})^T` turns the sum into `Tr(D^a(U^{-1})D^a(U))=d_a`). Hence at every seam link the Haar integral of the four occurrences factorizes into a product of the two cubes' scalar constants.

**Theorem 1.3 (`PROVED`, finite spin-network).** Take any connected mod-2 boundary support `A` of unit 3-cubes in `Z^4` with no shared 2-face, every seam link in exactly two cubes, and every cube incident to at most two seam links. Then with cube-uniform labels `a_i/2` on all six faces of cube `i`,
```
Amp_A(a_1,...,a_m) = ∏_{i=1}^m (a_i+1)^{-4}.
```
*Proof.* Glue cubes successively along seam links; at each seam the link integral multiplies the scalar cut-tensor coefficients of the two incident cubes and produces no coupling between cube labels, because Lemma 1.2 makes the seam contraction independent of `U`. The one-cube scalar is `Amp_cube(a)=(a+1)^{-4}` (checked exactly for `a=1,2`; earlier working reports); hence induction over the connected graph of cubes yields the product. `∎`

**Corollary 1.4 (`PROVED`).** `I(A;β)>0` for every `β>0` on this class, with
```
I(A;β)=∏_{i=1}^m Σ_{a≥1} t_a(β)^6 (a+1)^{-4} > 0
```
where `t_a(β)=2(a+1)I_{a+1}(β)/I_1(β)>0` is the character activity for twice-spin label `a` (spin `a/2`). In particular all-spin positivity is proved for all two-cube `(6,6)` seams (weight 12), the 3-cube chain, and the 4-cube ring, for all `β>0`.

---

## 2. Exact computations (`checks.py` → `checks.log`, 14 PASS / 0 FAIL)

| Check | Exact result |
|---|---|
| single cube (6 faces, 12 deg-2 links) | `Amp=1/16=2^{-4}` |
| two cubes, one seam link (12 faces, profile `{2:22,4:1}`) | `Amp=1/256=2^{-8}` |
| three-cube chain (18 faces, profile `{2:32,4:2}`) | `Amp=1/4096=2^{-12}` |
| four-cube ring (24 faces, profile `{2:40,4:4}`; cycle `C4`, no chords) | `Amp=1/65536=2^{-16}` |
| `2×1×1` box boundary (10 faces, 20 deg-2 links) | `Amp=1/256=2^{-8}` |
| rank-2 `(CB1)` certificate at `x=1/8192` | `2x−x²/(1−x)²−1/4097 = 50311169/1125899856515072>0` |
| `2/8192−1/4097` | `1/16781312>0` |
| wrapping constants | `16+16=32` universal; `16+1=17` iff `e^{-can}≤1/16` |
| literal `(UCA)` lower bound | `256·(199/20000)=1592/625=2.5472>2/137` |
| twice-spin 6j | `{0 2 2;2 2 2}=-1/3` (sign negative, square `1/9`) |

All amplitudes via the read-only internal exact evaluator `the working archive` (sl2 invariant projectors, `Fraction`) and `the working archive` (`amp_fundamental` exact pairing sum); exact structural checks of cube incidence/degree profiles and union-find components in `the working archive`. No external unlicensed material is used or copied.

---

## 3. Audit of inherited constants and open items

- **Confirmed:** wrapping factor `32` vs `17` (condition `e^{-ca n_0}≤1/16`); rank-2 `X_T=1/8192 ⇒ ψ_T=2.4412572202e-4>1/4097=2.4408103490e-4`; `X≤1/8192 ⇒ ψ<1/4096` only; literal `(UCA)` counterexample `D=16n_0^4 log(1+u)>2/137`; twice-spin 6j sign-indefiniteness (`{0 2 2;2 2 2}=-1/3`).
- **New relative to report:** all-spin proof of cube cut factorization (not just `(1,1),(1,2),(2,1)` evaluations), exact all-spin positivity for the two-cube seam class, and the first cyclic cubic support (4-cube ring) exact amplitude `2^{-16}` with `{2:40,4:4}` profile.
- **Not proved / OPEN:** global `I(A)≥0` for all connected lattice-embeddable supports beyond the cube-assembly class (e.g. general `2^4` torus weight-12 supports, multi-seam non-cube blocks, arbitrary spin networks); all actual 4D SU(2) Wilson inputs `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap. No actual-4D counterexample produced.

**Consumer bridge (C07/C16/C17).** The cube-seam positivity supplies a genuine positive connected-support activity for the listed lattice-embeddable cubic families and is usable as a calibration/counterexample testbed for non-KP polymer positivity (C07) and global sign; it does **not** supply the absolute-value spin-network cumulant bound `(CF)_SN` (which needs absolute values, not signed positivity) nor any terminal landing `(CB0)/(CB1)` or RG input for actual Wilson (C16/C17).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
