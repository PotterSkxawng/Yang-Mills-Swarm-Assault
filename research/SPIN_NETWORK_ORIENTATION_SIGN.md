# Orientation-sign audit for SU(2) spin-network loop-gas amplitudes and global sign status

**Scope:** exact SU(2) character/spin-network contraction on closed plaquette supports; orientation conventions; weight-8/10 seam amplitudes; exact 6j checks; the global sign test `I_beta(A) >= 0`. Labels: `PROVED`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. This note does not prove any 4D SU(2) Wilson mass-gap or continuum statement; it corrects finite algebraic conventions in the loop-gas route and records what remains open.

## 0. Summary

1. **`PROVED` orientation rule.** In the all-fundamental slot-pairing expansion, an antisymmetric `J = [[0,1],[-1,0]]` edge contributes `-1` when a loop traverses it against its stored orientation. The value of a closed loop with `s` J-edges and `b` backward J-traversals is `(-1)^b tr(J^s) = (-1)^b 2(-1)^{s/2}`, not `2(-1)^{s/2}`. Evaluators that count J-edges without direction can mis-sign amplitudes whenever loops carry an odd number of backward J-traversals.
2. **`PROVED` finite audit.** On the 238 abstract `F=2` seam supports, the directed contraction gives **12 negative amplitudes (`8 x -1/2`, `4 x -1/3`), 16 zeros and 153 changed values** relative to the direction-blind walk; the direction-blind walk reports zero negatives and minimum `+1/3`. On the explicit support `((0,4),(1,6),(2,3,5,7))`, all three matching terms are negative (`-2, -2, -8`) with positive link weights `1/2 * 1/2 * 1/6 = 1/24`, summing to `-1/2`. This refutes any claim that all-fundamental matching terms are termwise positive by a parity argument.
3. **`PROVED` 6j clarification.** Exact Racah evaluation for twice-spins `1..4` gives 363 nonzero 6j symbols, 180 negative, with `-1/3` occurring 16 times and **no value equal to `-1/2`**. For twice-spins `1..6`: 2843 nonzero, 1403 negative, `-1/3` still 16 times, no `-1/2`. In particular `{1/2 1/2 1; 1 1 1/2} = {1/2 1/2 1; 1/2 3/2 1} = -1/3` and `{1/2 1/2 1; 1/2 1/2 1} = +1/6`. The `-1/2` entries in the `F=2` census are closed-network amplitudes, not 6j values.
4. **`PROVED` seam amplitudes.** For the weight-8 torus seam on `2^4`, the exact spin amplitude is
   `Amp_{j,k} = (min(2j,2k)+1) / ((2j+1)^4 (2k+1)^4)`.
   Values: `Amp(1/2,1/2) = 1/128`, `Amp(1,1/2) = Amp(1/2,1) = 1/648`, `Amp(1,1) = 1/2187`. A direction-blind evaluator reports `98/6561` at `(1,1/2)`; the directed evaluator confirms `1/648`, matching the exact block-gluing derivation. The weight-10 `(2,4,4)` leading mixed amplitude is re-verified as `1/2304`.
5. **`OPEN` global sign.** No negative activity `I_beta(A)` has been found on lattice-realizable supports: on the `2^4` torus all 4888 connected supports of weight `<= 10` have nonnegative all-fundamental amplitude (weights 4/6/8 positive: 24/64/864; weight 9 all zero: 576; weight 10 positive/zero: 2112/1248), and previous random/homology checks over 3590 cycles of weight `<= 26` found none. The 12 negative abstract `F=2` supports are not lattice-realizable as simple 4D plaquette supports (they contain a link-block with two corners of the same plaquette). Thus they refute the abstract parity theorem but not lattice positivity. A lattice-realizable negative activity at weight `>= 11`, and the full-spin multi-seam sign, remain `OPEN`.

## 1. Exact checks

- Racah 6j scan (twice-spins `a,b,c,d,e,f in {1,..,L}`): `L=4`: `nz=363, neg=180, count(-1/3)=16, count(-1/2)=0`; `L=6`: `nz=2843, neg=1403, count(-1/3)=16, count(-1/2)=0`.
- Abstract `F=2`, 238 supports: corrected distribution `{-1/2: 8, -1/3: 4, 0: 16, 1/4: 96, 1/2: 16, 1: 88, 4/3: 4, 4: 6}`; direction-blind distribution has no negatives and minimum `1/3`.
- Per-matching terms for `((0,4),(1,6),(2,3,5,7))`: `{-2: 2, -8: 1}`, weights `1/24`, total `-1/2`.
- Weight-8 seam values `1/128, 1/648, 1/648, 1/2187`; directed Chebyshev-contraction run gives `F(1/2,1/2)=1/128` and `F(1,1/2)=1/648`.
- Weight-10 `(2,4,4)` leading `(2,1,1)` amplitude `1/2304`; weight-9/10 families leading `1/256, 1/1296, 1/2304`.

## 2. Local tensor, basis scope, and global gas

- The `2U/2Ubar` link tensor `T` has the positive spin-channel form `T = P0(x)P0 + (1/3) P1(x)P1` and the positive three-strand pairing form `T = (1/6)(P12 + P13 + P14)`. In the four all-delta structures it has coefficients `(1/3, 1/3, -1/6, -1/6)` and 8 entries `-1/6`. Hence "no positive local loop gas" holds only in the stated class (nonnegative weights on all-delta pairings / positive loop fugacity); it is not a basis-free no-go for every local recoupling tensor.
- The genuine sign obstruction is the signed loop closure `tr(J^q) = 2(-1)^{q/2}` (negative for `q = 2 mod 4`) and signed recoupling 6j; the negative 6j entries are basis-change signs, not by themselves negative closed-support activities.
- A positive link-disjoint connected-support gas with activities `w_B >= 0` represents the Wilson support expansion iff `I_beta(B) >= 0` for every link-connected closed support `B` (exact characterization). Even if true, it supplies no Fortuin-Kasteleyn/FKG/local structure and no uniform-in-`L` absolute boundary-layer bound; transfer to coarse push-forward kernels remains `OPEN`.

## 3. Next tests

1. Search lattice-realizable closed supports of weight `11-14` with the directed evaluator, targeting degree-4 link configurations and cube-boundary combinations; the first legacy/directed discrepancy known on `2^4` occurs at weight 14 (support with 14 plaquettes, both values positive: `1/2048` directed vs `43/55296` direction-blind).
2. Evaluate full-spin multi-seam activities at the first sign-capable configurations (e.g. meeting-seam blocks with spin labels such as `(1,5,5,5)` at weight 16) using directed contraction or exact seam block coefficients; combine any negative leading amplitude with positive Bessel weights to certify `I_beta(A) < 0` on an interval, or prove positivity structurally.
3. State the exact scope of spin-channel positivity for seam gluing versus signed loop closures; do not claim actual 4D Wilson `(BL)`/`(X_avg)` or mass-gap progress from this finite algebraic line.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
