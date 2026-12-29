# Full-class obstruction and sharp-robustness profile for the Wilson defect seed `E`

**Scope.** This note analyses the one-sided fixed-box defect bound `E^+` (Smith's seed `E`) for the four-dimensional SU(2) Wilson lattice theory along the exact-shooting coupling sequence. All exact identities and arithmetic are finite-lattice/transfer-operator statements; counterexamples are in explicit abstract positive-torus or positive-transfer classes; the slope theorem is conditional on the quoted exact-shooting asymptotic of the unrefereed Smith preprint; **no proof or disproof of the actual four-dimensional SU(2) Wilson seed `E^+`, tuned-box criterion, continuum mass gap or Clay problem is claimed; those remain open.**

## 1. Exact target and purity criterion

Fix `G=SU(2)` in the fundamental representation, odd block factor `L>=13`, `h>=h_F>=h_1>=e^{20}`, odd cube side `M_B`, lattice spacing `a_N=L^{-N}`, and exact-shooting bare inverse coupling `β_N(h)` independent of box sides. For an admissible physical side `S in 2M_B N`, let `Z_N(S)` be the periodic four-torus Wilson partition function at spacing `a_N`, side `S`, coupling `β_N(h)`, with normalized Haar measure and no sources. Put

```
D_N(h;S) := 16 log Z_N(S) − log Z_N(2S).
E^+ : there exist admissible l0 in 2M_B N and K>=1 such that D_N(h;l0) <= 2/137 for every N>=K.
```

The quantifiers are fixed admissible `l0` independent of `N`, eventual all-`N` bound (not a subsequence), one-sided (no absolute value). On the four transverse tori `T_i(l0)` (`i` copies of `2l0`, `3−i` copies of `l0`), let `T_i` be the normalized positive transfer matrix, `n=l0/a_N`, `A_i=T_i^n P_{0,i}`, `θ_i(t)=Tr(T_i^t P_{0,i})−1>=0`. The exact purity identity gives

`D_N = sum_{i=0}^3 w_i b_i`, `w=(8,4,2,1)`, `b_i=2 log Tr A_i − log Tr A_i^2 = −log P_i`, `P_i=Tr A_i^2/(Tr A_i)^2 in (0,1]`,

hence `D_N>=0` always, `D_N>0` for `β>0`, and

`D_N <= 2/137  <=>  prod_{i=0}^3 P_i^{w_i} >= e^{-2/137}`.

Per-torus necessary bounds are `P_0>=e^{-1/548}=0.998176846...`, `P_1>=e^{-1/274}=0.996357017...`, `P_2>=e^{-1/137}=0.992727305...`, `P_3>=e^{-2/137}=0.985507502...`; if all four purities are equal, `P>=e^{-2/2055}=0.999027...`. Also `b_i>=f(θ_i):=2log(1+θ_i)−log(1+θ_i^2)` (equality iff the excited spectrum is rank one), `b_i<=2log(1+θ_i)`, and `θ_0<=q_*:=f^{-1}(1/548)=0.000913242517...` is necessary.

**Sign rigidity.** Because `D_N>=0` on actual Wilson (and on any reflection-positive positive-transfer system), `|D_N|<=2/137` is equivalent to `D_N<=2/137` there. The two-sided variant `E^{±}` differs strictly from `E^+` only in abstract positive-partition classes admitting negative defect: the witness `log Z_r≡−1/15` yields `D=-1`, but is not a reflection-positive Wilson/positive-transfer system, since positive transfer operators obey `P_i<=1` and hence `D>=0`.

## 2. Exact limsup boundary

For fixed `l0`, `E^+` implies `limsup_N D_N<=2/137`; conversely `limsup_N D_N<2/137` implies `E^+`. The boundary equality is strictly undecided: both outcomes occur in positive torus systems.

- `D_N=2/137+1/N` on odd `N` and `0` on even `N` gives `D_N>2/137` on every tail, so `E^+` fails, while `limsup_N D_N=2/137`.
- `D_N≡2/137` gives `E^+` at `K=1` with the same `limsup=2/137`.

These sequences are realized by positive torus partition functions `Z_N(S)=g_N exp((S/a_N)^4 c_N)` (`c_N>0` independent of `S`), for which `D_N=15 log g_N` exactly. Hence non-strict closed `limsup<=2/137` cannot replace the eventual-bound form of `E^+`; only the strict margin `limsup<2/137` or `D_N<=2/137` for all large `N` is sufficient.

## 3. Cesàro, density and weighted-average immunity

For `Z_N(S)=g_N exp((S/a_N)^4 c_N)`, `D_N=15 log g_N` exactly. Set `g_N=2` on a set `A` of cutoffs and `g_N=1` outside; then `D_N=15 log2>2/137` on `A`, `0` outside, and `E^+` fails iff `A` is unbounded. If `A` has natural density `δ`, the Cesàro mean is `15 δ log2`. The critical density is

`δ_crit = 2/(2055 log2) = 0.001404...`, with exact bracket `1/1000 < δ_crit < 1/700`.

An unbounded periodic set of density `1/1000` gives Cesàro mean `15 log2/1000=0.010397...<2/137` while `E^+` fails. The set `A={2^m}` has zero logarithmic density and both its Cesàro and logarithmic Cesàro means tend to `0`, with `E^+` failing. For any summable normalized weight sequence (or any weights with vanishing tail mass), an unbounded bad set of arbitrarily small total weight exists: with `g_N=2` for `N>=11`, weight `sum_{N>=11}2^{-N}=1/1024`, the weighted defect is at most `15 log2/1024<2/137` while `E^+` fails. Thus no Cesàro, logarithmic-Cesàro, or summable-weight averaging relaxation implies `E^+`.

## 4. Exact-shooting slope and absorption

Quote Smith's exact-shooting asymptotic `β_N(h)=h+A_L N+R_N`, `A_L=c_G log L`, `c_G=11/(3π^2)=0.371511...`, `R_N=O((1+log(1+N))^{21})=o(N)`. For fixed admissible `l0`, `n_N=l0 L^N` and `β_N(h)−c_G log n_N = h−c_G log l0 + R_N`. Suppose a uniform failure bound holds for some `n_0`, `B>=0`, constant `C`, and `s(n)=o(log n)`:

`n>=n_0, β>= B log n + C + s(n)  =>  D_n(β)>2/137`.

Then:
- `B<c_G`: for every admissible `l0`, `β_N(h)−(B log n_N+C+s(n_N))→+∞`, so `D_N(h;l0)>2/137` eventually for every `l0`; this would refute `E^+`.
- `B>c_G`: for every fixed `l0` the difference tends to `−∞`; the bound never applies eventually and cannot refute `E^+`. In particular all fixed-lattice large-β bounds (`β_0(n)` growing faster than `log n`, e.g. `~n^8 log n`) lie in this class.
- `B=c_G`: `β_N(h)−(c_G log n_N+C+s(n_N)) = h−c_G log l0−C+[R_N−s(n_N)]`. Let `M:=limsup_N(R_N−s(n_N))`. The threshold refutes `E^+` if and only if `M=+∞`: if `M=+∞`, every fixed `l0` has the threshold met along a subsequence; if `M<∞`, choosing admissible `l0` large makes `h−c_G log l0−C+M<0`, so the threshold is never met eventually for that `l0`.

In particular a negative divergent subleading term `s(n)→−∞` is unabsorbable (`M=+∞` even with bounded `R_N`), while positive divergent `s(n)` is harmless; a bounded threshold correction is absorbed by `l0` whenever `limsup R_N<∞`. This sharpens earlier slope statements and resolves the sign/drift clause.

## 5. Sharp saturation of scalar necessary thresholds

Necessary data from `E^+` include purity lower bounds, `θ_i` upper bounds, twist ratios `r_k`, flux weights `Q_n`, and zero-flux/flux gap floors. No collection of such scalar thresholds suffices:

- **Gap + trivial twists + `Q=1`.** On each of the four transverse tori take the neutral rank-two positive transfer spectrum `{1,e^{-7/l0}}`. The zero-flux gap is `7/l0 > log(1/q_*)/l0 ≈6.9985/l0`, all twists are `r_k=1`, `Q=1`, yet `D=15[2log(1+e^{-7})−log(1+e^{-14})]=0.02733...>2/137`.
- **Threshold-tight cubic flux block.** Let `q_*` solve `f(q_*)=1/548`, `q_*=0.000913242517...` (exact bracket `(9132425171e-13,9132425172e-13)`). Put vacuum weight `1` and `M=2` degenerate states of total weight `q_*` in the cubic-singlet flux sector `(1,1,1)` on the all-`L` torus, with zero defect on the other three transverse tori. Then `Q=1+q_*` saturates the flux threshold, `r_k>=(1−q_*)/(1+q_*)=0.998175...>0.99817`, `Δ_0=∞`, `Δ_flux=log(2/q_*)/l0>7.69/l0>log(1/q_*)/l0`, while `D=8[2log(1+q_*)−log(1+q_*^2/2)]>8/548=2/137` by a certified positive excess. The `M=1` block gives exact equality `D=2/137`.

## 6. Defect-kernel invariance

Let `(Tφ)(S)=16φ(S)−φ(2S)` and `φ_N(S)=log Z_N(S)`, so `D_N=(Tφ_N)(S)`. On a dyadic orbit the kernel of `T` is one-dimensional: `φ(2S)=16φ(S)`, i.e. homogeneous degree-four functions `S^4 ψ(log_2 S)` with `ψ` 1-periodic (constant `ψ` is the bulk term `b_N S^4`). Adding any such counterterm leaves `D_N` and `E^+` exactly invariant; generic multiplicative normalizations shift `D_N` by `15 log g_N`.

## 7. Verdict and remaining open input

No full-class actual-Wilson counterexample to `E^+` is available, and no proof is claimed. A genuine refutation would have to show `forall l0 in 2M_B N, forall K, exists N>=K: D_N(h;l0)>2/137` along the exact-shooting trajectory. All known actual-Wilson lower bounds (fixed `(1,1,1)` beta=1 transfer ceiling `X>0.699862=5733c`, fixed-slice `T=1,2` windows, and fixed-box large-β `liminf X>=log2`) concern fixed boxes or the non-refuting `B=∞>c_G` class and do not touch `E^+`. The exact missing lemma is the weak-coupling crossover/first-moment propagation of the strong-coupling rank-one seed to one admissible fixed physical box along the exact-shooting sequence: eventual weighted purity `prod_i P_i(l0,N)^{w_i}>=e^{-2/137}` (equivalently `D_N(h;l0)<=2/137` for all large `N`, or `limsup D_N<2/137`, or the strict continuum/one-cutoff form with `3/274+1/274`).

## 8. Reproduction

A pure-standard-library deterministic Python checker performs 55 exact checks with zero failures, using only rational outward bounds: positive Taylor series for exponentials, atanh series for logarithms, a Machin arctangent series for `π`, and exact integer square-root brackets. The checks cover the constants (`2/137<25/1708` margin `9/233996`, `q=3416/3425`, two independent brackets for `log(3425/3416) in (1/381,1/380)`, purity thresholds), limsup witnesses, density/Cesàro arithmetic (`log2 in (2/3,7/10)`, `δ_crit` bracket, zero-log-density and geometric-weight witnesses), the slope absorption identity and class signs, the `q_*` bracket and threshold-tight `M=2` excess, the gap-`7` neutral witness, the defect-kernel vectors, and explicit corruption controls. No theorem in this note uses floating-point decisions, and no finite, abstract-class or conditional statement is presented as an actual four-dimensional SU(2) Wilson theorem.

**Credit.** The definition of `D_N` and the seed `E` are from A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean* (Zenodo 24094978, CC-BY-4.0, unrefereed preprint). Prior internal reports are credited for the telescoping/purity identity, the abstract `E^+/E^±` witness, the neutral gap-`7` spectrum, the threshold-tight cubic block and the exact-shooting slope context; no external code or unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
