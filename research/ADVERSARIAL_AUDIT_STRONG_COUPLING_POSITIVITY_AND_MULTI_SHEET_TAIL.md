# Adversarial audit of strong-coupling positivity and weighted multi-sheet tail claims

## Integrator card

- **Exact claims / labels:**
  1. **`COUNTEREXAMPLE`/`ERRATUM` (C09-L1, exact finite enumeration).** The claim that the inherited connected-support count `6*5^{n-1}` is "valid but non-sharp" is false: the exact number of connected plaquette supports of size `n=2` through a fixed link in `Z^4` is **105**, versus `6*5=30` and `3*5=15`; already at `n=2` both exponential support counts fail (`C(6,2)+6*15=15+90=105`). The same-line factor-2 "improvement" `B_deg2 <= 7.694060530708e-6` (from `3*5^{F-1}`) is therefore not an admissible repair of the degree-2 all-order tail derivation. Its supporting Lemma 1 counts closed surface maps with faces allowed to repeat, not all connected plaquette supports; no injection/class-separation from maps to arbitrary supports is proved. C09-L1 degree-2 sector remains `PROOF SKETCH WITH GAPS`; the numeric value `B_deg2 = 1.538812106141575e-5` is arithmetically reproduced but the all-order support bound is OPEN.
  2. **`ERRATUM` (C09-L4 scope/source fidelity; conclusion survives in stated class).** The positive local loop-gas/FK obstruction is valid only for the fixed 4-fundamental (spin-1/2) seam tensor in the nonnegative `delta/epsilon`-structure (positive-loop-fugacity) class. The exact polarization/pairing-basis coefficients are `(1/3,1/3,-1/6,-1/6)` with 8 entries `-1/6`, but the same tensor has the positive spin-channel decomposition `P0 x P0 + (1/3) P1 x P1`, coefficients `(1,1/3)`; inherited analysis also records raw Weingarten slot-pairing weights all `+1/6` with signed loop closure `2(-1)^{q/2}` (q=2 gives `-2`). Statements that the obstruction kills "positive local loop-gas/FK representations of Wilson at any beta>0" without the fixed spin-1/2/nonnegative-delta-pairing qualifier are overbroad: the full spin-summed beta-dependent Wilson seam tensor is not a scalar multiple of the 4-fundamental tensor `T`. The exact tensor/6j/TL arithmetic (`T`, 8 negative entries, `{-1/3}`, `180/363` negative 6j, traces `-2,+2`) is confirmed.
  3. **`CONFIRMED` (C09-L1/L3 exact seam algebra and cap arithmetic).** Independent exact re-derivation confirms `L(kvec)=2^m/(m+1)! * nadm(kvec)` with `2m=sum k_i`, all-twos values `r=2..6: 4/3, 8/3, 8, 1088/45, 4832/63`, `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(1,2,3)=2`, `L(1,1,4)=0`, degree-3 closed form, and the normalized-factorization obstruction polynomial `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6` all positive; `R(1)^2=3`. The 4,056-cap aggregate `11491264/27` and weights `260/27` vs `3` are confirmed; profile labels must be base profile `((2,32),)` and full link-degree profile `((2,28),(3,4))` (the C09-L4 card swaps them; previous erratum confirmed).
  4. **`OPEN` (scope).** No actual 4D SU(2) Wilson weak-coupling, mass gap, crossover, continuum or Clay claim is proved or promoted. The conditional fixed-coupling bridge and the weighted all-order seam/mixed-k tail remain OPEN.
- **Scope:** fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, local seam-tensor algebra, and proof/constant audit. Positive-loop-gas obstructions are local fixed-channel statements, not global actual-Wilson no-gos.
- **Constants:** exact n=2 supports `105` vs `30` (`6*5`) and `15` (`3*5`); link values as above; `P(1+u)` coefficients; `T` histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`; `6j=-1/3` (`square 1/9`, positive control `+1/6`), `363` nonzero / `180` negative in twice-spin `1..4`; TL traces `tr(J^2)=-2`, `tr(J^4)=+2`; cap aggregate `11491264/27`; `B_deg2` formula value `1.538812106141575e-5`.
- **Files:** `REPORT.md`, `audit.py`, `audit.log` (internal line-lock table retained separately in the working archive).
- **One-line public summary:** An adversarial audit refutes a claimed factor-2 repair of the degree-2 multi-sheet support bound (exact 105 supports versus 15/30 at two plaquettes), confirms the seam-link and cap arithmetic, and restricts the local positive loop-gas/FK obstruction to the fixed 4-fundamental spin-1/2 nonnegative delta/epsilon class.
- **Opening exploited:** the C09-L1 seed degree-2 weighted-tail claim `6*5^{n-1}`, the claimed factor-2 `3*5^{F-1}` repair via closed-surface-map counting, the C09-L4 seam-tensor/positive-loop-gas claim, and the C09-L1/C09-L3 seam-link algebra and cap census.
- **Ledger item moved:** **C09-L1** - rejects the `3*5^{F-1}`/factor-2 `B_deg2<=7.694e-6` repair and confirms the degree-2 tail stays `PROOF SKETCH WITH GAPS`; confirms seam-link/cap arithmetic (`PROVED` exact) while the weighted all-order tail remains `OPEN`. **C09-L4** - issues a scope/source-fidelity erratum on the positive local loop-gas/FK claim (fixed 4-fundamental spin-1/2 nonnegative delta/epsilon class only; spin-channel positivity and signed-loop matching survive), confirming the exact tensor/6j/TL obstruction inside that class.

---

## 1. C09-L1: the `3*5^{F-1}` repair is not a support count (`COUNTEREXAMPLE`)

A prior C09-L1 report states that the inherited `6*5^{n-1}` connected-support count is "a valid but non-sharp bound" and replaces it by `3*5^{F-1}` via Lemma 1 (closed surface maps) to claim a strict factor-2 improvement `B_deg2(0.539) <= 7.694060530708e-6` (source lines 39-55; source locks in `SOURCE_LOCKS.md`).

Exact independent enumeration in `audit.py` builds the six plaquettes containing the fixed link `[(0,0,0,0),(0,0,0,1)]`, generates the 20 link-neighbours of each root plaquette, and deduplicates unordered pairs. Result: **105** connected supports through the fixed link. The analytic count is `6*20 - C(6,2) = 120 - 15 = 105` (root-root pairs are counted twice in the 120 ordered choices and corrected once). Thus at `n=2`:

| count | value at `n=2` | verdict |
|---|---:|---|
| exact supports | 105 | - |
| claimed `6*5^{n-1}` | 30 | violated (`105 > 30`) |
| claimed `3*5^{n-1}` | 15 | violated (`105 > 15`) |

Consequences:
- The statement that `6*5^{n-1}` is valid is refuted, as is `3*5^{n-1}` as a bound on general connected plaquette supports.
- Lemma 1's object is a connected closed surface **map** with `F` square faces into `Z^4`, explicitly allowing repeated faces; it is not the class of connected plaquette support sets of arbitrary size. No theorem identifies the two classes or gives an injection from supports to these maps; applying the map count to the degree-2 support sum is therefore unjustified.
- Hence `B_deg2 <= 7.694060530708e-6` is not an admissible repair of the inherited derivation. The earlier downgrade of the degree-2 tail derivation to `PROOF SKETCH WITH GAPS` stands. The numerical value `1.538812106141575e-5` of the inherited formula is not refuted; its all-order domination proof remains missing.

## 2. C09-L4: scope and source-fidelity errata for the local loop-gas obstruction

The exact 4-fundamental seam tensor is

`T = (1/3)A + (1/3)D - (1/6)B - (1/6)C`

in the four `delta/epsilon` structures. `audit.py` checks all `2^8=256` index tuples exactly:

- `T` equals `(1/3)A+(1/3)D-(1/6)B-(1/6)C`; histogram `{-1/6:8, 0:220, 1/6:16, 1/3:12}`.
- `T = P0 x P0 + (1/3) P1 x P1` on all 256 tuples, with `P0` the singlet projector `(1/2) eps eps` and `P1=I-P0`: **positive spin-channel weights `(1,1/3)`**.
- `T` has 8 entries `-1/6`, so it lies outside the entrywise-nonnegative cone of the four local `delta/epsilon` pairings.

Exact 6j and loop facts:
- `{1/2 1/2 1; 1/2 3/2 1} = -1/3` (square `1/9`); positive control `{1/2 1/2 1;1/2 1/2 1}=+1/6`.
- Twice-spin labels `1..4`: `363` nonzero, `180` negative.
- For `J=[[0,1],[-1,0]]`, `tr(J^q)=2(-1)^{q/2}`; `q=2` gives `-2`, `q=4` gives `+2`.

Errata/source fidelity:
1. The obstruction is **basis- and channel-scoped**: it kills nonnegative weights on the four local `delta/epsilon` pairings / positive loop fugacity in the fixed spin-1/2 (4-fundamental) channel. It does not exclude the positive spin-channel decomposition `(1,1/3)`, nor signed-loop gases, nor nonlocal positive representations. Inherited analysis explicitly records that raw Weingarten slot-pairing weights are positive (`1/(n+1)!`, e.g. `+1/6` each of three matchings for `n=2`) while the loop closure carries `2(-1)^{q/2}`, and warns that "at any `beta>0`" is exact only for the fixed spin-1/2 recoupling channel with per-link nonnegative pairing weights, not for the spin-summed beta-dependent Wilson link weight.
2. An unqualified sentence that "the exact seam tensor at any positive coupling is a positive scalar multiple of `T`" is true only for the 4-fundamental/spin-1/2 component (tensor coefficient `t_{1/2}(beta)>0`). The full spin-summed Wilson seam tensor is a sum over spin sectors and is not a scalar multiple of `T`; no no-go for all local recoupling bases or for the full Wilson seam weight follows.
3. The C09-L4 card's profile labels are swapped: the base link profile is `((2,32),)` (32 degree-2 links) and the full link-degree profile of a capped support is `((2,28),(3,4))` (four q-links become degree 3). The weights `260/27` (768+192 caps) and `3` (24 caps), state counts 32, and aggregate `11491264/27` are unaffected (confirmed independently from the cap census JSON).
4. The positive-local loop-gas no-go remains valid in its stated class (`PROVED` finite exact algebra); the surviving vector-valued sheet-polymer bridge remains `PROVED-CONDITIONAL` on the OPEN weighted all-order tail and finite-shell completeness, and actual 4D SU(2) Wilson targets remain `OPEN`.

## 3. C09-L1/L3: seam-link algebra and cap arithmetic survive

`audit.py` independently implements inclusion-exclusion and recursive matching counts (no same-colour pairs) and confirms:
- IE formula equals recursion on 11 test vectors; degree-3 closed form matches recursion for all `1<=a,b,c<=6`.
- `L(1,1)=1`, `L(2,2)=4/3`, `L(3,3)=2`, `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(1,1,1,1,2)=4`, `L(1,1,1,1,1,1)=5`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63`, `L(1,2,3)=2`, `L(1,1,4)=0`; all-twos `r=2..6` values `4/3, 8/3, 8, 1088/45, 4832/63`.
- `R(t)=L(2t,2t,2t)/L(2t,2t)^{3/2}` has `R(1)^2=3`; the polynomial
  `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`
  has all coefficients positive, proving `R(t+1)/R(t)>2` and `R(t)->infinity`; normalized degree-2 factorization is impossible.
- `caps18` aggregate connected weight `11491264/27`; embedded same-profile groups have weights `260/27` (768 cache + 192 completion caps) and `3` (24 anomalous caps), states 32; base/full profiles as in item 2.3.

## 4. Quantifiers, circularity, and reproduction

- **Quantifiers:** the refuted support counts are universal statements over all connected supports through a fixed link and fail at the first nontrivial size `n=2`. The local loop-gas obstruction is stated for the fixed 4-fundamental spin-1/2 channel at each `beta>0`; it is not a universal statement over the spin-summed Wilson tensor or arbitrary recoupling bases.
- **Circularity:** the fixed-coupling conditional bridge takes finite-shell completeness and a valid weighted all-order multi-sheet tail as explicit premises; neither is supplied by the false support count or by the factor-2 `3*5^{F-1}` claim. No downstream target (`E`, mass gap, crossover, continuum) is used as input.
- **Reproduction:** run `python3 audit.py` in this directory (pure Python 3 standard library; exact `int`/`Fraction`; writes `audit.log`). Current result: **SUMMARY: PASS=22 FAIL=0**. All arithmetic is deterministic and offline.
- **Labels final:** `COUNTEREXAMPLE`/`ERRATUM` - `3*5^{n-1}` and `6*5^{n-1}` support counts fail at `n=2` (105 vs 15/30); the factor-2 `B_deg2<=7.694e-6` repair is not admissible; the unqualified all-beta positive loop-gas claim is overbroad. `CONFIRMED`/`PROVED` exact - `T` coefficients/histogram, spin-channel positivity, 8 negative entries, 6j values and `180/363` scan, TL traces, seam link values, degree-3 formula, `R(t)` polynomial, cap aggregate and profile labels. `OPEN` - valid all-order closed-support growth bound, weighted all-order seam/mixed-k multi-sheet tail, finite-shell completeness, crossover, and all actual 4D SU(2) Wilson weak-coupling/mass-gap/Clay targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
