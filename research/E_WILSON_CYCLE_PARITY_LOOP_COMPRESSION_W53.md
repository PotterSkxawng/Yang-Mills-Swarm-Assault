# Wilson-specific transfer-defect reductions: one-site loop compression, class-extremum sharpening, and withdrawal of general-torus parity claims

## Summary

For the four-dimensional SU(2) Wilson transfer operator `T_D = D^{1/2} K D^{1/2}` on a finite spatial torus, the rescaled trace defect `X_T = log(Tr T_D^T / lambda_max(T_D)^T)` satisfies the exact equivalence `X_T <= 1/8192  <=>  theta_T <= e^{1/8192}-1  <=>  q_T - log M_eff >= log(1/(e^{1/8192}-1))`, with `q_T = -T log(lambda_1/lambda_0)`. On every fixed finite box, `X_T -> 0` as `T -> infinity`; hence no fixed-box uniform-in-`T` lower bound `X_T > c` exists.

On the one-site spatial torus (three links, three plaquettes which are commutators), the three link centre-sign flips commute with the actual Wilson weight `K` and with the single-link transfer operator. The three one-link character states lie in distinct nonzero parity sectors orthogonal to the positive top eigenfunction, and give the Wilson-specific lower bound
`X_T >= log(1 + sum_j (R_0 r_1 G_j)^T)`,
where `R_0 = d_0 Z_3 / lambda_0` is the vacuum-overlap ratio and `G_j` is a three-dimensional Wilson Gibbs expectation of `|chi_1(U_j)|^2`. At coupling `beta=1` this recovers the certified fixed-slice bounds `X_T > c` for `T=3..7`.

**Correction/withdrawal.** General-torus (`L>=2`) link-parity block decomposition, loop-compression bounds, and the associated moving-principal-box obstruction asserted in an earlier version are withdrawn. For `L>=2`, a link variable occurs once in each of four distinct plaquettes and its inverse is a different link, so flipping one link negates those four plaquette holonomies and does not preserve `K`; hence the link-flip symmetry fails for `L>=2`. In addition, a lower bound on `X_T` whose right side is `< c` does not imply `X_T < c`; it only means the lower-bound method cannot certify `X_T > c`. Graph cycle-space dimensions and cycle counts are retained only as graph combinatorics, not as Wilson parity sectors.

The class-only tuned-box route is dead in the relevant scope at `T>=2`: the exact class extremum `K_* = mI + (M-m)P_0` gives a class infimum below `c` at `beta=1, L=1, T=2` (exact gauge-invariant exponent about `0.0100609` times `delta`; the older `0.14033` value is a superseded multiplicity overcount), while `K=mI` gives `X_T>c` at `T=2,3` (`Q_2=0.19401014`, `Q_3=0.04273800`). The one-sided defect seed `D_N(h;ell_0) <= 2/137` remains open.

## Scope and labels

- Exact operator algebra, SU(2) character identities, one-site loop-compression theorem, class-extremum constants, and exact rational/interval certifications: proved.
- One-site loop-compression bound: proved only for the one-site spatial torus; no `L>=2` or moving-principal-box claim is made.
- General-torus parity decomposition, general loop-compression, and the moving-principal-box lower-bound obstruction: withdrawn.
- No continuum, mass-gap, or Clay claim is made.

## Checks

A deterministic pure-standard-library checker certifies all constants, the one-site loop-compression recovery, the `L>=2` link-plaquette occurrence counterexample, graph-only cycle combinatorics, and the lower-bound direction counterexample. All comparisons use exact rational / outward-rounded dyadic interval arithmetic; summary `PASS=... FAIL=0` (see the corrected check log).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
