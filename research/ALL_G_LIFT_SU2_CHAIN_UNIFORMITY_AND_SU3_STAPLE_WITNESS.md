# Group-Uniformity of the SU(2) Yang-Mills Bootstrap Chain and an Exact SU(3) Obstruction to Verbatim All-Groups Transfer

**Date:** 2026-12-25
**Scope:** compact connected simple gauge groups; all-groups frontier study (not needed for the SU(2) Clay target). No actual four-dimensional Wilson existence, mass-gap, Osterwalder-Schrader, or Clay theorem is proved or refuted; no toy, finite-model, model-class, conditional, or adjacent-dimension result is promoted to an actual-Wilson theorem.

## Summary

We test whether every hypothesis and load-bearing step of the SU(2) Yang-Mills bootstrap chain (v7 Theorem 321, the Corollary 166 finite-torus smoothing route, the v4 ascent core, and the Smith deterministic defect chain) is uniform across all compact connected simple gauge groups, marking steps that use four-dimensional-spacetime combinatorics or fundamental-representation identities.

- **PROVED (exact structural and arithmetic audit).** A 36-step classification splits the chain into a genuinely group-uniform algebraic core (6 steps with group-independent constants; 9 steps valid for all compact simple groups with only the invariants `D, d_G, h∨, ℓρ, κ_G, |Z|`), 4 steps using only dimension-4 combinatorics that remain uniform across all gauge groups, 4 analytic hypotheses stated group-uniformly but open for every group, 3 partial-scope steps, and 10 steps whose proofs use a non-uniform constant or a SU(2)-fundamental/representation identity.
- **COUNTEREXAMPLE (exact, uniform/verbatim-transfer scope).** Take `G = SU(3)` in its defining representation (`D=3`) and the SU(2) scalar six-staple step used by v7 Lemma 158 / Theorems 160-161-164 / Corollary 166. With `ω = e^{iπ/3}` (`ω²−ω+1=0`, `ω⁶=1`) and `U_j = diag(1, ω^j, ω^{−j}) ∈ SU(3)`, `j=0,…,5`, one has `Σ_{j=0}^5 U_j = 6E_{11}` and `(6E_{11})†(6E_{11}) = 36E_{11} ≠ 36 I`. The six-staple sum is rank one and is not a scalar multiple of a unitary; the SU(2)-fundamental quaternion reduction `S=sW` fails, the single-link density is non-central, and the scalar Bessel smoothing proof does not transfer.
- **Independent exact witnesses.** At `G=SU(3)` defining, the SU(2) identity `X² = −I/2` fails for the unit Lie-algebra element `X = diag(i,−i,0)/√2` (`X² = diag(−1/2,−1/2,0)`), and the sharp quarter `Λ_SU(2)(r)=1/2` is replaced by `1/6 ≤ Λ_SU(3)(0) ≤ 1/4`, `liminf_{r→∞} Λ_SU(3)(r) ≥ 1/2`, forcing `C ≥ 2`. The Smith centre-twist bound is identically zero for trivial-centre groups (`G2, F4, E8, SO(3), SO(5)`), and the exterior-route condition fails for SU(3) fundamental since `99/(8π²) > 1.2538 > 1`.
- **PROVED (quantifier/uniformity theorem).** No uniform-in-`G` constant form `∃C∀G` exists for the analytic constants: `β_W,max = (2/29)Dκ_G = N²/29` on `SU(N)` and `2n(n+1)/29` on `Sp(n)` is unbounded, `2D/κ_G` spans `4, 16/3, 14, 208/3, 54, 448/3, 1984` at least-faithful reps and is unbounded over faithful reps, `|Z|` varies, and no uniform-in-`r` one-link contraction exists (`lim_{r→∞} q_G(r)=1`). The valid all-groups schema is pointwise `∀G∀ρ ∃ constants C(G,ρ)`; no group-uniform transfer theorem closing the all-groups lift exists in the audited corpus.
- **OPEN.** The pointwise all-groups actual-Wilson statement remains open for every group including SU(2): the per-group inputs `(BP^G_loc), (H1), (H2), (Gs), (Ws), (Us)` are unproved along the continuum tuning for every group; for `G≠SU(2)` the first failing lemma is the large-`r` general-group one-link smoothing (no Corollary 166 analogue), while the weak/intermediate split inequality `(H2)` is open for every group. The SU(2) Clay target is unaffected.

## 1. The SU(2) chain and its hypotheses

Let `G` be a compact connected simple Lie group, `ρ:G→U(D)` a faithful unitary representation, `β_W = D²β`, `d_G = dim G`, `h∨` the dual Coxeter number, `ℓρ` the Dynkin index (normalized to 1 on the defining representation of SU(N)), `κ_G = h∨/(2ℓρ)`, and `|Z(G)|` the centre order. For SU(2) fundamental: `D=2, β_W=4β, κ_G=1, |Z|=2`; for SU(3) defining: `D=3, β_W=9β, κ_G=3/2, |Z|=3`.

1. **v7 Theorem 321 schema (conditional, all compact simple G).** For every compact simple `G` and faithful `ρ`, `(BP^G_loc)(ϖ,ℓ)` implies (b) torus limits are translation/`B4`-invariant and reflection positive, the transfer gap is at least `16ϖ/(625e²n_k)`, every continuum limit has `σ(H) ⊂ {0} ∪ [m*,∞)` with `m* = 16ϖ/(625e²ℓ)` and `0` simple, and (d) under `(Gs), (Ws), (Us)` the OS reconstruction conclusions hold (Corollary 277 excluded). Quantifier order: `∀G∀ρ [(BP^G_loc)(ϖ,ℓ) ∧ (Gs)_G ∧ (Ws)_G ∧ (Us)_G ⇒ conclusions]`; `(ϖ,ℓ)` may depend on `(G,ρ)`. The paper states that none of these hypotheses is proved along the continuum tuning for any group.
2. **Corollary 102 bootstrap (group-uniform algebra).** `(H1)` coarsest-scale `BP(n0,ϖ0)` plus `(H2)` split inequalities `S(n_j,n_{j−1};C_A,j,C_B,j)` with `C_A,j≤C_A`, `∏ C_B,i≤Γ` imply `BP(n_k,ϖ)` with `ϖ = min(ϖ0,1/C_A)/Γ`.
3. **Corollary 166 (SU(2)-only verification of `(H1)`).** For `k≥12`, `b=2^k`, `0≤β_W≤k+2`, `n≥2`, even `L` with `2n+4 ≤ L ≤ exp(2^k/(17k))`, the straight-path block-variable law of the SU(2) Wilson measure on `Λ_{bL}` satisfies `BP(n,1/2)`. Its proof uses: the scalar six-staple sum `S=sW`; central class density; Bessel multipliers `I_d/I_1` and `q_W=4β_W/(4β_W+1)`; `X²=−I/2`; entrywise posterior covariance bound `K_b²`; column-sum `≤1/3`. It covers finitely many tori at each `k` and is not a hypothesis of Theorem 321; it is one SU(2)-only route to `(H1)`.
4. **v4 ascent route (conditional on `(M°)_G+(W_lim)_G`).** Wilson PSTS positivity for every closed `G⊂U(D)`, purity conversion `1/4097→1/8192`, ascent with `u=32/63`, `θ=127/126`, gap `t0^{-1} log(63/32)`; all constants group-independent.
5. **Smith deterministic defect core.** `D_N = Σ_{i=0}^3 2^{3−i} b_i(n)`, `D_N ≥ 8 log(|Z|³/Σ_{k∈Z³} r_n(k)²)`, `D_N ≤ 2/137 ⇒ δ_{j+1} ≤ (1708/25) δ_j²`, `q ≤ 3416/3425`, gap `ℓ0^{-1} log(3425/3416)`.

## 2. 36-step group-uniformity audit

Tags: **G** = group-uniform with group-independent constants; **I** = group-uniform with only the invariants `D,d_G,h∨,ℓρ,κ_G,|Z|`; **4D** = four-dimensional-spacetime combinatorics, but uniform across all gauge groups; **Open** = group-uniform hypothesis, analytic proof open for every group; **Part** = partial scope; **No** = uses a non-uniform constant or SU(2)-fundamental/representation identity.

| # | Step / hypothesis | Tag | Specialization | Constant / witness |
|---:|---|---|---|---|
| 1 | Wilson PSTS positivity, `Z≥1`, transfer trace (v4 Prop.29/Lemma11) | G | none | all closed `G⊂U(D)`, `β≥0` |
| 2 | Purity/spectral conversion (v4 Lemma30/35) | G | none | `1/4097 ≤ 2x−3x²` at `x=1/8192` |
| 3 | One-cube ascent/continuum core (v4 Thms 11-15) | G | 4D | `1/4097,1/8192,32/63,127/126,log(63/32)` |
| 4 | Block-spin descent factor `(bn/n')⁴` (v7 Thm94/Cor96) | 4D | 4D | spacetime dimension 4 |
| 5 | Upward step/tower/bootstrap (v7 Thm100/101/Cor102) | 4D | 4D | `ϖ=min(ϖ0,1/C_A)/Γ`; `m*=16ϖ/(625e²ℓ)`; `625=5⁴` |
| 6 | Haar-refinement exact split (v7 Thm110) | 4D | 4D | `C_A=1, C_B=(n'/(bn))⁴` |
| 7 | Wilson non-refinement (v7 Prop112) | Part | SU(N)-specific | SU(N) proof; all-G expected |
| 8 | All-G curvature strong coupling (v7 Thm5/v4 Thm2) | I | 4D | `r=D|β|/κ_G<2/29`; `β_W,max=(2/29)Dκ_G`; `29/2` Hessian on `U(D)` |
| 9 | All-G BP `24D|β|<κ_G` / `21D|β|<κ_G` (v7 Cor74(i), v4 Thm6(i)) | I | 4D | `18` partners; `24=6·4` |
| 10 | Top-step `(H2)` Wilson strong coupling, all semisimple `24D|β|<κ_G` (v7 Thm120/Cor121) | I | 4D | `6` plaquettes/link |
| 11 | Weak/intermediate split inequality `(H2)` | Open | 4D | open every G incl. SU(2) |
| 12 | Single-link coefficient/Hessian criteria (v7 Thm125/Lemma126/Cor129) | I | 4D | `κ_G`, `h_e=6D|β|`, `J=D|β|`, 18 partners |
| 13 | Descent necessity / Polyakov necessary conditions (v7 Prop130/131) | G | none | abstract, all compact G |
| 14 | Local-smallness counterexamples (v7 Prop132/133) | Part | SU(N)-specific | Prop132 abstract; Prop133(ii) SU(N) |
| 15 | One-link response generic bounds (v7 Prop323(i)(ii)) | I | none | `1/(2D)≤Λ(0)≤1/√d`; ratio `2D/κ_G` |
| 16 | **Sharp quarter** `Λ_SU(2)(r)=1/2` (v7 Prop323(iii)) | **No** | SU(2)-fundamental | SU(3) defining: `1/6≤Λ(0)≤1/4`, `liminf Λ(r)≥1/2 ⇒ C≥2` |
| 17 | Extended SU(2) strong-coupling/BP ranges (`1/3, 0.348, 0.3626, 2/9, 5/18`) | **No** | SU(2)-fundamental | SU(2)-specific; other G only `r<2/29` |
| 18 | Extended SU(3) strong-coupling/BP ranges (`0.515, 0.52, 0.45`) | **No** | SU(3)-fundamental | SU(3)-only islands |
| 19 | **SU(2) scalar six-staple lemma `S=sW`** (Lemma158/Thm160-164/Cor166) | **No** | SU(2)-fundamental | SU(3): six unitaries sum to `6E_11`, `S†S=36E_11≠36I`, not scalar×unitary |
| 20 | SU(2) derivative identity `X²=−I/2` (Thm160/161) | **No** | SU(2)-fundamental | SU(3): `diag(i,−i,0)/√2` has `X²=diag(−1/2,−1/2,0)` |
| 21 | SU(2) Bessel multipliers `I_d/I_1`, `q_W=4β_W/(4β_W+1)` | **No** | SU(2)-fundamental | SU(3) density non-central; no scalar Bessel multiplier; rank-one `q_G(r)→1` |
| 22 | `(H1)` coarsest BP via Cor166 (finite L only) | Part | SU(2)-fundamental | `k≥12`, `β_W≤k+2`, `L≤e^{2^k/(17k)}`; not all tori; no G≠SU2 analogue |
| 23 | `(H1)` all-tori posterior tail / Prop168 | Open | 4D | open every G; SU(2) conditional |
| 24 | `(BP^G_loc)` formulation and implication (Def83/Thm84/Thm321(a)) | G | none | pointwise per `(G,ρ)` |
| 25 | Thm321(b) torus limits and gap `m*=16ϖ/(625e²ℓ)` | I | 4D | quoted conditional all G; per-G `ϖ,ℓ` |
| 26 | Thm321(d) OS reconstruction under `(Ms),(Gs),(Ws),(Us)` | Open | none | open every G; Cor277 excluded |
| 27 | Small-torus obstruction `(CP)` (Prop324) | **No** | `|Z|`-dependent | holds SU(N); fails Sp(even); unknown several; vacuous trivial centre |
| 28 | Smith deterministic telescoping/purity | 4D | 4D | weights `8,4,2,1`, sum `15`; `2/137=30/2055`; flux defect `45 log|Z|` |
| 29 | Smith centre-twist inequality | **No** | `|Z|`-dependent | `D_N≥8 log(|Z|³/Σr²)`; `|Z|=1 ⇒ 0`; `|Z|=2` order-2 arithmetic |
| 30 | Smith dyadic doubling / one-box reduction | G | none | `2/137, 1708/25, 3416/3425`, gap `ℓ0⁻¹log(3425/3416)` |
| 31 | Exterior route `w_ρ c_G<1` | **No** | SU(3)-fundamental | SU(3) fundamental `99/(8π²)>1`; general G/ρ unknown |
| 32 | All-G quantitative Doeblin smoothing | I | 4D | `q_G(r)≤1−e^{−2Dr}=1−e^{−12β_W}`; small-slope `c<ln2/12` only |
| 33 | Rank-one saturation no uniform-in-`r` contraction | **No** | SU(2)-fundamental | `lim_{r→∞}q_G(r)=1` for every compact simple G and faithful rep |
| 34 | OS inputs `(Ms),(Gs),(Ws),(Us),(Nu),(T1)-(T3)` | Open | none | open every G |
| 35 | Continuum tuning `β_k=O(k)` (Cor166 band `β_W≤k+2`) | I | none | tuning statement group-independent |
| 36 | Ratio `2D/κ_G` and SU(3) value `4` (correcting printed `2`) | I | none | `4` SU(N), `16/3` Sp2, `14` G2, `208/3` F4, `54` E6, `448/3` E7, `1984` E8 |

**Counts:** G 6, I 9, 4D 4, Open 4, Part 3, No 10 (total 36).

**Dimension-4 vs fundamental-representation.** The dimension-4 constants `2(d−1)|_{d=4}=6` plaquettes per link, `18` partner links, `L⁴` torus volume, `4L⁴` link sum, block cube `n⁴`, Smith weights `8,4,2,1` (sum `15=2⁴−1`), flux defect `45=3·15`, and `625/16=(5/2)⁴` are spacetime-dimension specializations, **not** gauge-group specializations. They hold unchanged for every compact simple group. By contrast, the SU(2)-fundamental steps (16-22, 33) use `D=2` pseudo-reality/quaternions, `X²=−I/2`, scalar Bessel multipliers, the `S³` sharp quarter, `|Z|=2`, and spin-`j` scalar identities; these fail at SU(3) defining and/or other groups. Even for the same group SU(2), changing from the fundamental to the adjoint representation (`j=1`) changes `(D,ℓρ,κ_G,|Z|)` to `(3,4,1/4,1)` with `β_W,max=3/58` and `2D/κ_G=24`.

## 3. Exact SU(3) counterexample and independent witnesses

### 3.1 Scalar six-staple lemma fails

For unit quaternions `q_1,…,q_6∈SU(2)`, the sum `S=Σq_i` is a quaternion, so `S†S=N(S)I_2` is scalar and `S=√N(S)W` with `W∈SU(2)`; the one-link density is a translate of a central class density.

At `G=SU(3)` defining, let `ω=e^{iπ/3}` (`ω²−ω+1=0`, `ω³=−1`, `ω⁶=1`) and `U_j=diag(1,ω^j,ω^{−j})∈SU(3)`, `j=0,…,5`. Each `U_j` is unitary with determinant `1`; `Σ_{j=0}^5 ω^j=0`, hence
```
S = Σ_{j=0}^5 U_j = diag(6,0,0) = 6E_11,
S†S = diag(36,0,0) = 36E_11 ≠ 36I_3.
```
The singular values of `S` are `(6,0,0)`; it is rank one and cannot equal `λW` for unitary `W`. Equivalently with a primitive cube root `ζ=e^{2πi/3}` (`ζ²+ζ+1=0`), the same formula `diag(1,ζ^j,ζ^{−j})`, `j=0..5`, gives each phase twice and again sums to `6E_11`, while the alternative six-staple sum `3I+3diag(1,ζ,ζ²)` has `S*S=diag(36,9,9)` (singular values `6,3,3`, rank 3 non-scalar). Both conventions refute `S=sW`; the `6E_11` witness is rank one and the `diag(36,9,9)` witness is non-scalar of rank three.

Consequently the single-link density for SU(3) defining with `S=6E_11` is `p(U) ∝ exp((β_W/3) Re Tr(US)) = exp(2β_W Re U_11)`, which is right-SU(2)-invariant (stabilizer `{diag(1,h): h∈SU(2)}`) and not a translate of a central class density; convolution by it is not diagonalized by scalar Bessel multipliers, and the rank-one limit gives `q_G(r)→1`.

### 3.2 Other exact witnesses

- **`X²=−I/2` fails:** in `su(2)` fundamental, every unit `X` has `X²=−I/2` (the three `iσ_k` each square to `−I`). For `Y=diag(i,−i,0)∈su(3)`, `Tr(Y†Y)=2` and `Y²=diag(−1,−1,0)`, so the unit element `X=Y/√2` has `X²=diag(−1/2,−1/2,0)`, non-scalar.
- **Sharp quarter not uniform:** `Λ_SU(2)(r)=1/2` for all `r≥0`; for SU(3) defining, `1/6≤Λ_SU(3)(0)≤1/4` and `liminf_{r→∞}Λ_SU(3)(r)≥1/2`, so `Λ_SU(3)(r)≤CΛ_SU(3)(0)` requires `C≥2`. The generic ratio `2D/κ_G` is `4, 16/3, 14, 208/3, 54, 448/3, 1984` at least-faithful reps and `(4/3)j(j+1)(2j+1)² = 4,24,80,200,784,2160,…` over SU(2) spin-`j` (unbounded). Sharp quarter is used in strong-coupling bounds but not in Cor. 166's smoothing proof.
- **Centre twist:** `D_N ≥ 8 log(|Z|³/Σ r_n(k)²)` is identically `0` for `|Z|=1` (`G2,F4,E8,SO(3),SO(5)`), worst-case `0` at `|Z|=2` if all `r_n(k)=1`, and positive under `r_n(k)≤c<1`: at `|Z|=2,c=1/2`, `Q≥16/9`; at `|Z|=3`, `Q≥27/14`.
- **Exterior route:** for SU(3) fundamental, `w_ρ c_G = 99/(8π²)`; using `π<355/113`, `99·113² = 1,264,131 > 1,008,200 = 8·355²`, so `99/(8π²) > 1.2538 > 1`.
- **No uniform-in-`r` contraction:** all-group Doeblin minorization gives `q_G(r)≤1−e^{−2Dr}`; in Wilson variables `2Dr=12|β_W|`, so block smoothing along `b=2^k` needs `|β_W|≤c k` with `c<ln2/12 ∈ (0.057,0.058)`. The linear band `β_W≤k+2` fails this criterion (`12(k+2)>k>k ln2`). Rank-one `S=rvv*` concentration gives `lim_{r→∞} q_G(r)=1` for every compact simple `G` and faithful representation.

## 4. Quantifier theorem, shortest chain, and exact failing lemma

**Quantifier theorem (PROVED structural audit).** The group-independent core constants are `{2, 1/4097, 1/8192, 32/63, 63/32, 127/126, 1/2, 2/137, 1708/25, 3416/3425, 9/3425, 625/16, 16/625}`. The group-dependent invariants are `D, d_G, h∨, ℓρ, κ_G, |Z|` plus tuning constants `(ϖ,ℓ,C_A,Γ)`. No uniform-in-`G` constant can replace the analytic constants: `β_W,max = N²/29` (SU(N)) and `2n(n+1)/29` (Sp(n)) are unbounded; `2D/κ_G` is unbounded over faithful reps; `|Z|` varies; `q_G(r)→1`. The valid schema is `∀G∀ρ ∃C(G,ρ)`; no group-uniform transfer theorem closes the all-groups lift.

**Shortest conditional chain (per `(G,ρ)`).** `(H1)_G + (H2)_G` → (Cor. 102, group-uniform algebra) `BP(n_k,ϖ)` → `(BP^G_loc)` → (Thm 321(b)) gap `σ(H)⊂{0}∪[16ϖ/(625e²ℓ),∞)`; plus `(Gs)_G,(Ws)_G,(Us)_G` → OS reconstruction (Thm 321(d)). **Exact failing lemma for `G=SU(3)`:** `(H1)` via the SU(2) Cor. 166 smoothing step - the scalar-staple identity fails exactly at SU(3) defining. The missing general-group lemma is a large-`r` noncentral one-link smoothing estimate (quantitative contraction, density and derivative bounds, super-polynomial decay along linear tuning), plus posterior score-covariance summability. **Common blocker for every group (including SU(2)):** weak/intermediate split `(H2)` and all-tori posterior tail, plus OS inputs. All remain OPEN; no actual-Wilson counterexample is constructed; the SU(2) Clay target is unaffected.

## 5. Group data table

| `G` | `D` | `d_G` | `h∨` | `ℓρ` | `κ_G` | `|Z|` | `β_W,max=(2/29)Dκ_G` | `2D/κ_G` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| SU(2) | 2 | 3 | 2 | 1 | 1 | 2 | 4/29 | 4 |
| SU(3) | 3 | 8 | 3 | 1 | 3/2 | 3 | 9/29 | 4 |
| SU(4) | 4 | 15 | 4 | 1 | 2 | 4 | 16/29 | 4 |
| SU(5) | 5 | 24 | 5 | 1 | 5/2 | 5 | 25/29 | 4 |
| SU(10) | 10 | 99 | 10 | 1 | 5 | 10 | 100/29 | 4 |
| SO(3) | 3 | 3 | 2 | 4 | 1/4 | 1 | 3/58 | 24 |
| SO(5) | 5 | 10 | 3 | 2 | 3/4 | 1 | 15/58 | 40/3 |
| SO(10) | 10 | 45 | 8 | 2 | 2 | 2 | 40/29 | 10 |
| Sp(2) | 4 | 10 | 3 | 1 | 3/2 | 2 | 12/29 | 16/3 |
| Sp(3) | 6 | 21 | 4 | 1 | 2 | 2 | 24/29 | 6 |
| G2 | 7 | 14 | 4 | 2 | 1 | 1 | 14/29 | 14 |
| F4 | 26 | 52 | 9 | 6 | 3/4 | 1 | 39/29 | 208/3 |
| E6 | 27 | 78 | 12 | 6 | 1 | 3 | 54/29 | 54 |
| E7 | 56 | 133 | 18 | 12 | 3/4 | 2 | 84/29 | 448/3 |
| E8 | 248 | 248 | 30 | 60 | 1/4 | 1 | 124/29 | 1984 |

`κ_G=h∨/(2ℓρ)`, `β_W,max=D h∨/(29ℓρ)=(2/29)Dκ_G`; invariant `r=β_W/(Dκ_G)` has threshold `2/29` for every row. `β_W` radii are unbounded along SU(N) and Sp(n); `2D/κ_G` is bounded at 1984 on least-faithful rows but unbounded over arbitrary faithful reps. E8 adjoint gives `C_G≥√d_G/2=√62`, with `7.874<√62<7.875`.

## 6. Verification and limitations

- All exact claims are checked in pure-standard-library integer/rational/cyclotomic (`Q(ω)`, `Q(ζ)`, Gaussian rational) arithmetic, deterministic, with corruption controls (wrong conjugate sign breaks `6E_11`; corrupted tags/dimension checks detected; exact `ln2` and `c*` rational brackets). A 135-assertion audit checker passed 0 failures, and an independent reconciliation checker again verified the constants `B_W=6β_W`, `q_W=4β_W/(4β_W+1)=2B_W/(2B_W+3)`, `η_b=48(1+6β_W)^2 q_W^{b−2}`, `η=48(1+B)^2 q^{m−2}`, the `k=12` values `N_12=57`, `B_12=84`, `M_12=4096/204`, `q_W(14)=56/57`, and both root conventions.
- Quoted long analytic lemmas (v7 Lemma 158/Theorems 160-164/Cor. 166/Prop. 323/324/Thm 321, v4 Prop. 29/Lemma 30-35/Theorems 11-15/43, Smith Prop. 4.36/Cor. 4.41 and deterministic chain) are used at their source scope and not upgraded; all exact witnesses and arithmetic in this report are independently re-proved. No actual four-dimensional Wilson existence, mass-gap, Osterwalder-Schrader, or Clay statement is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
