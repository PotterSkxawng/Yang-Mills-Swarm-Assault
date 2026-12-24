# Exact No-Go for Positive Local FK/Loop-Gas Representations of the 4D SU(2) Wilson Seam Tensor, and a Multi-Seam Amplitude Erratum

**Scope:** Exact results for the finite-volume 4D hypercubic SU(2) Wilson lattice gauge theory character/spin-network expansion. **Actual 4D SU(2) Wilson existence, continuum limit, mass gap, and the Clay problem remain OPEN.** The no-go below concerns a precisely stated local pairing/FK/loop-gas class, not arbitrary local invariant tensors, nonlocal positive resummations, or the mass gap.

## 1. Local positive FK / loop-gas no-go

Let `Lambda` be a finite 4D hypercubic torus with side lengths `>=2`. With normalized Haar measure on SU(2), characters `chi_j` of dimension `d_j=2j+1`, and single-plaquette weight `exp(x chi_{1/2}(U))`, the exact character expansion is
\[
e^{x\chi_{1/2}(U)}=\sum_{j}c_j(x)\chi_j(U),\qquad c_j(x)=\frac{(2j+1)I_{2j+1}(2x)}{x}>0\quad(x>0),
\]
because every term of the Bessel series is positive. Expanding the actual 4D Wilson partition function on `Lambda` and integrating a primitive link variable produces, from four incident fundamental faces, the exact 4-fundamental seam tensor
\[
T^{efgh}_{abcd}=\int_{SU(2)} U_{ab}U_{cd}(U^{-1})_{ef}(U^{-1})_{gh}\,dU .
\]
With `(U^{-1})_{ef}=\overline{U_{fe}}`, the exact index pairing pairs `(a,c)` with `(f,h)` and `(b,d)` with `(e,g)`. In the orthogonal spin-channel basis `T=P_0\otimes P_0+\frac13 P_1\otimes P_1`; in the four `delta/epsilon` pairing structures its coefficients are
\[
\left(+\tfrac13,\ +\tfrac13,\ -\tfrac16,\ -\tfrac16\right),
\]
with two strictly negative entries. Equivalently, for `J=[[0,1],[-1,0]]` the 2-strand loop weight is `tr(J^2)=-2`, and the exact recoupling symbol is `{1/2 1/2 1; 1/2 3/2 1}=-1/3` (square `1/9`), with positive control `{1/2 1/2 1; 1/2 1/2 1}=+1/6`.

**Theorem (`PROVED`, local class, actual finite-volume 4D SU(2) Wilson, every `x>0`).** The actual Wilson seam link tensor is not representable as a nonnegative local `delta/epsilon`-pairing sum with positive fugacity, nor by a positive local fundamental loop-gas or Fortuin-Kasteleyn random-cluster pairing weight.

*Proof.* The exact seam tensor was computed by two independent exact methods (quaternion `S^3` monomial integration and exact sl2 invariant-projector contraction); they agree on all `36` nonzero entries, whose denominators are `{3,6}`. Its pairing-basis coefficients contain `-1/6`, the closed 2-strand loop weight is `-2`, and the recoupling coefficient is `-1/3`. Every character coefficient `c_j(x)` is strictly positive for `x>0`, so multiplying by `c_j(x)` cannot remove a negative local pairing coefficient or negative loop weight. Hence no nonnegative local pairing-fugacity/FK loop gas equals the Wilson seam tensor at any `x>0`. `QED`

**Scope.** The spin-channel decomposition `(P_0\otimes P_0+(1/3)P_1\otimes P_1)` is positive and is not excluded; signed loop gases and nonlocal positive connected-support resummations are not excluded. No existence or mass-gap inference is made.

## 2. Multi-seam exact amplitudes and correction of a prior pairing formula

For a finite mod-2 closed plaquette set `A` with all faces in the fundamental spin and `B_exact := 2^{|A|}\operatorname{Amp}_A`, exact amplitudes were computed by exact sl2-projector contraction and independently confirmed by exact quaternion integration.

**Erratum witness (18-plaquette 3-cube cycle).** Take three unit 3-cubes in a 3D hyperplane slice of `Z^4`:
`C_0=[0,1]^3`, `C_1=[0,1]x[1,2]x[1,2]`, `C_2=[1,2]x[0,1]x[1,2]`.
They touch pairwise along three distinct edges; the mod-2 boundary has `18` square plaquettes, `30` degree-2 links and `3` degree-4 seam links. Two independent exact evaluators give `Amp=1/4096` (`B_exact=64`); a previously used pairing-loop formula gives `B_exact=1856/27` (`Amp=29/110592`), which is wrong by `128/27` in `B`. The discrepancy appears on multi-seam supports; smaller single-seam checks agree.

**Corrected Z^4 meeting-seam table (exact recomputation from all `<=4`-cube fillings):**

| plaquettes `n` | category | classes | exact `Amp` per class | exact sum `B_exact` | previously reported sum `B_exact` |
|---:|---|---:|---:|---:|---:|
| 12 | seam isolated `(6,6)` | 120 | `1/256` each | `1920` | `1920` (agrees) |
| 16 | meeting seams `(6,10)`, 2 seams | 192 | `1/4096` each | `3072` | row total `44800/9` |
| 16 | meeting seams `(1,5,5,5)`, 4 seams | 24 | `1/2048` each | `768` | row total `44800/9` |
| 16 | meeting seams total | 216 | - | `3840` | `44800/9 = 4977.78...` |

All `336` exact amplitudes are strictly positive (`0` negative). The true weight-16 meeting-seam sum `3840` is strictly smaller than the previously reported `44800/9`; marked-activity upper bounds using the inflated reported `B_exact` for meeting seams are conservative for that exact-activity term. Only `B_exact` was corrected here; positive sheet-pairing weights and other rows were not independently revalidated.

**Small exact anchors:** single 3-cube boundary `Amp=1/16`; two 3-cubes sharing one edge `Amp=1/256`; three-cube cycle `Amp=1/4096`; exploratory mixed-spin block assignment `(1,1,2)` on the three-cube cycle gives `Amp=1/20736>0`. No negative lattice-embeddable fundamental amplitude was found through this frontier; weight `>=18`, mixed-spin sectors, and the global positive connected-support spin-network gas remain `OPEN`.

## 3. Checks

All assertions use pure Python 3 standard library exact `Fraction` arithmetic. The exact local link tensors, 6j signs, loop trace, character positivity, cube/edge/cycle amplitudes, erratum witness, and corrected aggregate arithmetic are checked in `checks.py` (14 PASS / 0 FAIL). The Z^4 enumeration selects `336` seam supports and records exact amplitudes with zero negative signs. No floating-point decision is used in any assertion. Actual 4D SU(2) Wilson existence, mass gap, and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
