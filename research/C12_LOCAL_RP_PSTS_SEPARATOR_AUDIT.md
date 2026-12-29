# Hostile audit of local reflection-positive/PSTS separators and the tuned-box gap

## Summary

This report audits the consumer bridge and the leading separator claims for the tuned-box criterion `(B_tun)` at threshold `c = 1/8192`. It establishes: (i) an independent exact recomputation of the consumer proof graph showing that the new model-class results move no actual-Wilson leaf, bundle or cut; (ii) a corrected sharp phase-boundary theorem for the local product-Markov separator; (iii) line-locked repairs of three domain, arithmetic and boundary defects in the seed analysis; (iv) independent exact-rational certification of the two-sided operator-class extremum and its `β=1` constants; and (v) a hostile audit of two complementary model-class separators - a four-field PSTS line-factor model and an anisotropic Gaussian spatial-coupling model - with the exact scope limits that every consumer card must carry.

All statements are exact finite-graph logic, exact rational/interval arithmetic, or model-class transfer-matrix analysis. Nothing here proves or refutes actual four-dimensional `SU(2)` Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, the mass gap, `(H2)`, `BP_loc` or any Clay-level target; all remain open.

## 1. Corrected sharp phase boundary for the local product-Markov family

For the local reflection-positive family with transfer operator `T(r_N)^{⊗(2T)^3}` on the principal torus, `T(r)=rI_q+(1-r)J_q/q`, `r_N=1-γ_N/N`, `0<γ_N<N`, the trace defect is
`X_{N,T} = (2T)^3 log(1+(q-1) r_N^T)`.

**Erratum.** The seed claim `(B_tun) ⇔ γ_N → ∞` is false. The displayed witness `T0 = ceil((log((q-1)/δ)+4 log N)/γ_N)` drops the factor `1/N` in `γ_N T0/N`. At `q=2, N=10^6, γ_N=14`, it gives `T0=5` with `θ=(1-14/10^6)^5=0.999930... > δ = e^c-1`, hence `X_{N,5} ≈ 693 ≫ c`, while the claimed upper bound is `N^3 e^{-70} ≈ 3.975e-13 < δ`. The `T0=3` branch also fails there.

**Theorem (corrected, model class).** `(B_tun) ⇔ liminf_{N→∞} γ_N/log N > 0`.

- Sufficiency: if `liminf γ_N/log N = L > 0`, pick `a∈(0,L)` and `t0>4/a`. For large `N`, `γ_N >= a log N`; with `T0=floor(N t0)`, `X_{N,T0} <= (2Nt0)^3(q-1) exp(-γ_N T0/N) <= 8t0^3(q-1) N^{3-3.5} → 0 < c`.
- Necessity: if `liminf γ_N/log N = 0`, take a subsequence with `γ_N/log N → 0`. For `T <= N/(2γ_N)`, Bernoulli gives `r_N^T >= 1/2` and `X_{N,T} >= 216 log(3/2) > 72 > c`. For `T > N/(2γ_N)`, `(2T)^3 > (N/γ_N)^3` and `r_N^T >= r_N^{Nt0} >= e^{-2γ_N t0}`; since `γ_N = o(log N)`, `e^{-2γ_N t0} >= N^{-1/2}` eventually, so `X_{N,T} > ((q-1)/2) N^{5/2}/(log N)^3 → ∞`. Hence no witness exists for any `t0>0`.

In particular `γ_N = ceil(sqrt(ln N))` diverges to infinity yet fails `(B_tun)` for every `t0>0`. The bounded-physical-gap failure theorem, the uniform-normalized-gap positive control and the exact trace formula survive.

Further repairs: the PSTS failure witness `(2,2,2,3)/(3,2,2,2)` is outside the PSTS domain `n_μ>=3`; the admissible witness `(3,3,3,4)` vs `(4,3,3,3)` gives `(17/16)^27 ≠ (9/8)^36` (exact integer certificate `9^36 > 17^27`). The `t0=2` chain `8N^3/17 >= 216/17` fails at `N=2` (`64/17`), though the conclusion holds directly at `T=3,4`. For the product-exponential PSTS, the fixed-`t0` liminf criterion requires strict inequality at the threshold; `A_N=A_c±1/N` both have `liminf A_c` but opposite `t0=1` verdicts. Its physical edge gap is `8A_N(T/N)^3`, so the `(B_tun)`-failing regime `liminf A_N=0` has vanishing uniform physical gap and is not a uniform-gap separator.

## 2. Two-sided operator-class extremum

For `T_D=D^{1/2}KD^{1/2}` with `mI<=K<=MI`, `m=e^{-βP}`, `M=e^{βP}`,
`X_T >= log(1+e^{-2βPT} Σ_{i>=1}(d_i/d_0)^T)`, with equality at `K_*=mI+(M-m)P_0`. The extremum and attainment are independently tested on rational spectra. Independent pure-`Fraction` Bessel and `exp/log` interval arithmetic certifies the `β=1,L=1` constants:
`A_1 ≈ 0.21213 > δ`, `A_2/δ < 0.14033 < 0.141`, `A_3/δ < 5.346e-5 < 6e-5`, `Q_1 ∈ (1.136,1.137)`, `e^{-6}Q_1/δ > 23`, `e^{-12}Q_2 ∈ (1.19e-6,1.195e-6)`.

Scope corrections: the `L=1` table is the one-site spatial torus, not the principal geometry `L=2T`; the tuned-box witness requires `T0>=3`, so `T=2` is outside the admissible window; on every principal box (`L=2T>=6`, `T>=3`) the class infimum is `<c` by exactness plus the earlier two-sided no-go theorem. A “ceiling” is a lower-bound certificate `X_T>c` (failure at a box), not `X_T<=c`; a class lower bound below `c` carries no upper-bound information.

## 3. Consumer bridge and exact DAG invariants

Independent hypergraph recomputation confirms the repaired consumer DAG: unique existence bundle of 8 leaves, 8 singleton cuts, unique Clay bundle size 8, all-`G` bundle size 9, and the gap predicate with 7 bundles and 18 minimal cuts. Adding all new model-class results as constructible facts derives no target leaf and changes no bundle or cut. Consumer mapping:

- **Smith `E`**: `(B_tun)` at `c` implies, via convex-elongation ascent, `X(T) <= G(c) <= H(c) < 533e-6 < x_*` for all `T>=T0`, hence at exact same-scale fixed side `D(2T_1) <= Φ_*(533e-6) ≈ 5.3769e-4 < 2/137` with margin `>27.15` (old ascent ratio `5.17079` drops to `1`). Missing actual-Wilson inputs: `(B_tun)` at a pinned tuned box; exact trajectory/fixed-side match; principal spectral convergence if used; the quoted Smith/OS chain; and now Wilson-specific multiplicity/tail control excluding factorized/static-field/flat-band degeneracies.
- **Mass gap**: conditional only, via Wall-I (`gap >= ℓ0^{-1} log(3425/3416)`, `log(3425/3416) ≈ 0.002631195788`) or the Wall-II bundles (`m*imp <= 1/(32e^2ℓ) ≈ 0.004229228/ℓ`). Universal decay gives gap rate `log(1/q) ≈ 2.3812/T0`.
- **`(H2)`/`H1`/`BP_loc`**: no implication exists in either direction with the tuned-box/Smith route; the new class-level results add zero edges to these nodes.

## 4. Audit of two complementary model-class separators

- **Four-field line-factor PSTS model** (four independent `q`-state fields, field `μ` coupled only along axis `μ` by `T(r_N)`): partition function `Z(n)=∏_μ [1+(q-1)r_N^{n_μ}]^{V/n_μ}`, symmetric in all 24 permutations (P1), explicit positive self-adjoint Hilbert-Schmidt transfer operator for P2, reflection positivity, strict positivity, simple Perron eigenvalue, uniform physical gap `-N log r_N`, nearest-neighbour spatial edges in all three spatial directions, and exact principal trace `X_{N,T}=(2T)^3 log(1+(q-1)r_N^T)`; with bounded `γ_N` it fails `(B_tun)` for every `t0>0`. All algebra survives exact verification. Scope caveat: fields 1-3 are static in time; their rank-one transfer kernels cancel from `X`; the dynamical time-evolution sector is spatially ultralocal. It refutes the disjunctive PSTS branch but not a forcing theorem requiring PSTS plus genuine dynamical spatial coupling or single-field interaction.
- **Anisotropic Gaussian spatial-coupling model** (temporal coupling `N^2/2`, spatial coupling `1/2` in all three directions): exact mode trace `X = Σ_k -log(1-e^{-Tω_k})`, `cosh ω_k = 1+q_k/(2N^2)`, `q_k=1+4Σ_i sin^2(k_i/2)`; symmetric strictly positive PSD kernel, unique vacuum, uniform physical gap `Nω_0∈[1/2,1]`; two-case proof gives `X_{N,T}>c` for all `3<=T<=Nt0` at large `N`, for every `t0>0`. It is not a PSTS: `det Q_2(3,3,3,4) ≡ 404466317 ≠ 803832171 ≡ det Q_2(4,3,3,3) (mod 1000000007)`, with spatial swap `(4,3,3,3)↔(3,4,3,3)` equal.

Combined: the disjunctive kill test is met in the abstract local reflection-positive transfer class (PSTS branch by the four-field model, dynamic spatial-coupling branch by the Gaussian model). The conjunctive single-field fully interacting four-dimensional PSTS uniform-gap separator or forcing theorem remains open. Actual `SU(2)` Wilson theory is neither a gauge-theory instance of these models nor decided by them.

## 5. Reproducibility and scope

All decisive checks are pure standard-library exact rational or rational-interval arithmetic with deterministic samples and six corruption controls; the complete checker reports 85 passed checks and zero failures. The audit repairs the seed phase-boundary and boundary/domain/arithmetic defects, confirms the operator-class extremum and its constants, and confirms that the consumer bridge moves no actual-Wilson leaf. Actual four-dimensional `SU(2)` Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, mass gap, `(H2)`, `(H1)`, `BP_loc` and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
