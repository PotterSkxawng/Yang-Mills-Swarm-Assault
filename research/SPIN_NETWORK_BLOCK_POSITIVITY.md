# report (C08 P2) - Block-factorization positivity for all odd-degree spin networks through weight 10 and exact block-collapsed evaluator

**Role:** C08 Proof/Breach 2 (independent second method). **Workdir:** `the working archive`.
**Labels (strict):** `PROVED` (finite exact class formulas / exact anchors), `PROVED-CONDITIONAL`/`PROOF SKETCH WITH GAPS` where indicated, `NUMERICAL` only for float-evaluator cross-checks, `OPEN` for actual Wilson and all-weight global sign. No toy/class result is an actual 4D SU(2) Wilson theorem.

---

## 0. Result card

1. **`PROVED` - New all-spin positivity theorem for every odd-degree connected support of weight ≤10 on the 2⁴ torus (1824 supports: 576 at weight 9, 1248 at weight 10).**
   The five odd trivalent families `(1,3,5)`, `(1,8)`, `(1,1,4,4)`, `(2,2,6)`, `(2,4,4)` have, for **all** twice-spin labels `t_b = 2j_b ∈ Z_{≥0}` on their blocks,
   \[
   \operatorname{Amp}_A(t)=\begin{cases}\displaystyle\prod_b (t_b+1)^{-e_b}, & \text{if every trivalent link triple is admissible (triangle + even parity)},\\[4pt] 0,&\text{otherwise},\end{cases}
   \]
   with exponent vectors (blocks ordered by increasing block size, then lexicographic support):
   \[
   \begin{array}{c|c|c|c}
   \text{family}&\text{block sizes}&\text{internal-link counts }I_b& e_b\\ \hline
   (1,3,5)&(1,3,5)&(0,4,8)&(0,4,4)\\
   (1,8)&(1,8)&(0,14)&(0,8)\\
   (1,1,4,4)&(1,1,4,4)&(0,0,4,4)&(0,0,4,4)\\
   (2,2,6)&(2,2,6)&(2,2,10)&(2,2,6)\\
   (2,4,4)&(2,4,4)&(2,6,6)&(2,4,4).
   \end{array}
   \]
   Admissibility: `(1,3,5)`: `tri(t0,t1,t2)`; `(1,8)`: `tri(t0,t1,t1)`; `(1,1,4,4)`: `tri(t0,t2,t3)&tri(t1,t2,t3)`; `(2,2,6)`: `tri(t0,t1,t2)`; `(2,4,4)`: `tri(t0,t1,t1)&tri(t0,t2,t2)`, where `tri(a,b,c)` is even-sum + SU(2) triangle. Since all `e_b ≥ 0` and `t_b+1>0`, every spin amplitude is `≥0` and is strictly positive on admissible labels, hence `I_β(A) = Σ_t (∏ t_j(beta)) Amp_A(t) > 0` for all `β>0`. ∎
   This closes the all-spin positivity status of all 4888 connected closed supports of weight ≤10 on the 2⁴ torus when combined with the already proved even-degree/weight≤10 all-spin families (planes, cubes, embedded surfaces, S₈ seams, weight-10 `(4,6)` and `(10,)`; earlier working reports).

2. **`PROVED` structural mechanism and exact scope boundary.** All five families are *block-factorizable with non-interacting trivalent links*: degree-2 internal links freeze a uniform spin `j_b` per block and contract to `δ`/`J` pairings (factor `1/d_b`, `d_b=t_b+1`); each trivalent high link carries a unique invariant with amplitude product of two Racah 3j symbols, and 3j orthogonality `Σ_{m1m2m3}(3j)^2=1` (checked exactly in `checks.py` §D) eliminates all recoupling sums. Internal closed index loops supply the net loop dimensions `d_b^{I_b-e_b}`. Thus the sign-indefinite 6j symbols of nonabelian recoupling (e.g. `{1/2 1/2 1;1/2 3/2 1}=-1/3`, `180/363` negative nonzero entries for twice-spins 1..4) do **not** enter these families. A negative amplitude requires a support where trivalent links interact in a non-orthogonal (multi-seam / higher-valence) network, e.g. the heuristic weight-≥16 class; abstract F=2 negative supports (`-1/2`, `-1/3`, report) remain non-lattice-embeddable.

3. **`PROVED`/`NUMERICAL` - Independent block-collapsed evaluator.** `code/fasteval.py` implements a pure-stdlib floating evaluator for degree-2/degree-3 supports: exact `δ`/`J` internal-link elimination with signed weighted union-find, a Racah 3j tensor at each trivalent link (mixed signs via `D(U^{-1})_{mn}=(-1)^{m-n}D(U)_{-n,-m}`), unary loop phases, and min-fill variable elimination. It agrees with the corrected exact Fraction `sn_v3` evaluator on all 7 exact anchors (including `135 (2,1,1)=1/256`, `1144 (2,2,1,1)=1/256`, `226 (2,1,1)=1/2304`, `244 (2,1,1)=1/2304`, `18 (2,1)=1/256`) and with the formula on a 171-case grid `t_b∈{1,2,3}` across all five families with 0 mismatches and 0 negatives (`checks.py` §A-C; `logs/checks.log`).

4. **Boundary / red-team audit.**
   - *Not proved:* global sign `I(A)≥0` for all lattice-embeddable connected supports/all spins (weight ≥11, or weight-16+ multi-seam networks) remains `OPEN`; no negative lattice-embeddable amplitude was found.
   - *Not implied:* spin-network global positivity does **not** imply the absolute-value connected-cumulant `(CF)_SN` KP bound used in constructive RG; report's Z₇ counterexample certifies `(UCA*) ⇏ (CF)_SN` even for unweighted character cumulants, and sign positivity is only a termwise-positivity condition on one support expansion, not a norm bound. Both `(CF)_SN` and actual terminal landing `(CB0)/(CB1)` remain `OPEN`.
   - *Float-evaluator caveat:* `fasteval.py` is floating-point (`~1e-9` tolerance); the theorem rests on the exact block/3j factorization (formula) and exact `sn_v3` anchors, not on floating-point extrapolation. Grid checks (`t≤3`) are corroboration, not the proof of the all-`t` formula; the all-`t` proof uses 3j orthogonality and the listed loop exponents.
   - *Convention note:* report's `(1,3,5)` formula `F(n1,n2,n3)=1/[(n1+1)^4(n3+1)^4]` uses block order `(n1,n2,n3)=(t_{size3},t_{size1},t_{size5})`; in our size-sorted order this is `e=(0,4,4)`. No discrepancy, only convention.

5. **Consumer bridges (C08/C07/C16/C17).** Removes the sign obstruction for the entire weight-≤10 trivalent class; feeds the `(CF)_SN` preconditions only as a *necessary termwise sign* check (no arrow to `(CF)_SN`/`(UCA*)`/`(CB0)`/`(CB1)`); validates the exact cumulant/norm separation card of report; leaves C07 strong-coupling frontier and C16/C17 existence inputs unchanged (`OPEN`).

## 1. Reproduction

```sh
cd the working archive
python3 checks.py > ../logs/checks.log   # SUMMARY: PASS=17 FAIL=0
```
`checks.py` uses only the Python 3 stdlib plus the internal exact evaluator `the working archive` (corrected orientation-aware Fraction evaluator; credit earlier working reports) for the seven exact anchors; all formula/grid checks use local `fasteval.py`.

## 2. Credits and limits

Internal read-only inputs: report (corrected `sn_v3`, block census, global sign characterization), report (weight-8/10 amplitudes, 6j conventions, global sign `OPEN`), report (report ledger), report (`TERMINAL_LANDING`), report (norm separation/DAG), earlier working reports/060/062/064 (repaired `(CF)_SN` target). No shared files or `the public repository` edited; no external 4D Wilson input used. **Limits:** finite 2⁴-torus weight-≤10 spin-network positivity and exact block formulas only; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap and Clay remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
