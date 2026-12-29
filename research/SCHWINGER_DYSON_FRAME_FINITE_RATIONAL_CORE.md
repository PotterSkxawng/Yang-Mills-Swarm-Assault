# Finite rational core and exact certificate for the Schwinger-Dyson frame leaf

## Summary

A self-contained Lean 4 kernel-checked rational core and an independent exact Python certificate formalize the strongest finite/rational statements surrounding the two-frame Schwinger-Dyson source condition used in the Euclidean-covariance frame argument for 4D SU(2) Wilson theory. The analytic source condition itself and actual 4D SU(2) Wilson existence, mass gap and continuum limit remain open.

## Results

1. **Single-plaquette SU(2) truncated IBP pencil (exact rational).** For the 0D single-plaquette model at coupling `x=1`, truncation degree `N=4`, the affine moment pencil is
   `m0..m6 = 1, s, 4-3s, -12+16s, 76-84s, -456+532s, 3304-3804s`.
   All five IBP identities `4k m_{k-1}-(k+3)m_{k+1}+4m_k-m_{k+2}=0` (`k=0..4`) vanish identically; the moment-matrix determinants factor exactly as
   `det H3 = 36(-s^4+342s^3+648s^2-1944s+976)`, `det L2 = 2160(13s^3+23s^2-62s+28)`.
   At `s0=4331/5000`, all leading principal minors (Lean) and all 15+7 principal minors (Python exact) are strictly positive; the root brackets
   `alpha in (866001/10^6, 866002/10^6)`, `beta in (866387/10^6, 866388/10^6)` are certified by exact sign changes and Sturm counts (3 and 4 real roots total); the winding-6 loop is `report=2882-3327s` with `report in [-118219/250000, 814673/1000000]`; the Gibbs value `2I2(2)/I1(2)` lies strictly inside `(alpha,beta)` by a rational Bessel-series bracket.
2. **Exact SL2 trace identities.** The Fricke linear relation `tr(ABA^-1B^-1)+tr(ABAB^-1)-tr(A^2)-tr(I)=0` and the Cayley-Hamilton trace identity `tr(A)tr(B)=tr(AB)+tr(A^-1B)` are verified as symbolic polynomial identities for generic SL2 matrices; exact SL2(Z) samples are kernel-checked in Lean; the leading-β coefficient identity `3/8=(3/4)(1/2)=(1/8)·3` is exact.
3. **4D Z2 open-box finite-group testbed (exact integers).** On the 2×2×2×2 open box (`V=16,E=32,P=24,F=17`, every edge in 3 plaquettes), exact integer weights have partition `Z=769554812890625`, `4Z=3078219251562500`, and the exact Walsh transform gives the full cycle-length distribution over 131072 cycles (`D10` has 4613 loops). All `32·4613=147616` retained 4D Schwinger-Dyson/IBP rows hold exactly; a length-16 loop `z*` lies outside the entire row support (minimum cycle distance 12 over the 153 row-support directions). The explicit positive perturbation `4W'=4W±1` (minimum 5; Lean proves `3≤4W±1` for all `W≥1`) has the same partition sum, preserves all 4613 `D10` moments and all 147,616 retained SD rows, and changes the loop expectation by exactly `32768/769554812890625`. The truncated system has `33·4613=152229>131072` rows yet remains non-identifiable.
4. **Consumer-DAG leaf position.** In the statement-locked eleven-leaf existence bundle `{B5_READING,B6_READING,SMITH_4_5,SMITH_5_11,R47,E_HYP,I2_STRESS,SD_FRAME,WARD_FRAME,AN_FRAME,SHARP_TIME}`, a Lean check verifies all eleven single-leaf deletions fail to derive the Clay target while the full bundle derives it (hence a unique minimal bundle by monotonicity); the frame leaf is a singleton cut for frame covariance, all-field Wightman reconstruction, existence and the Clay target, and the other ten leaves derive none of them. The earlier coarse eight-leaf bundle is superseded.

## Machine-checked audit

- Lean 4.37.0-rc2 core only (no Mathlib, no imports), zero errors/warnings, no `sorry`/`admit`/custom axiom. Of 34 audited theorems, 19 are axiom-free and 15 depend only on subsets of `{propext, Classical.choice, Quot.sound}`; zero `sorryAx`.
- Independent pure-stdlib Python exact certificate: 37/37 checks pass; independent replays of the three seed certificates pass 42/42, 59/59 and 31/31.

## Scope

All claims are exact finite/rational statements, finite-group/finite-volume identities, or finite consumer-graph logic. The analytic two-frame source condition (`(SD)`), actual 4D SU(2) Wilson existence, mass gap, continuum limit and Clay remain open. The 4D finite testbed is abelian Z2 on an open box with 3 plaquettes per link, not actual SU(2) Wilson on the periodic 4-torus; the single-plaquette pencil is a 0D model.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
