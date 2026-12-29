# The frame-list annular condition for Euclidean reconstruction: exact constants, quantitative no-bypass lemma, and an oscillator/finite-dimensional counterexample class

## Summary

Smith's annular condition `(AN)` on lists with one curvature-frame insertion and copies of the scalar field is the input used in the proof of Euclidean covariance of the frame sector. This note gives (1) the exact statement, quantifier order, annulus constants and minimal tempered matrix-element scope of `(AN)`; (2) a quantitative no-bypass lemma showing that a nonzero boundary defect forces the pointwise bound `r⁴ E(r) ≥ |c|/65536` for all `r≥2` and the sharp liminf bound `liminf_{r→∞} r⁴ E(r) ≥ |c|/4096 = |c|/c₀`, so the accepted annulus route cannot reach frame-list covariance without `(AN)` or a stronger spectral-gap input; and (3) an explicit oscillator/Källén-Lehmann counterexample class (including a critical continuum oscillator bath, finite-dimensional transfer models, and a Ward-consistent Gaussian `V₁₉`-block model) whose scalar sector satisfies the scalar E1 inputs while the frame-list annulus estimate fails. The counterexamples are Gaussian/oscillator model-class results, not the actual 4D SU(2) Wilson theory; the actual-Wilson annular-frame input remains open.

## 1. Exact source statement and constants

For `n ≥ 0`, `f ∈ C_c^∞(D_n; V^{⊗n}⊗C)` and a bounded set `𝔅` of smooth `Sym²R⁴⊗C`-valued functions supported in the closed unit ball `B̄_1`, set

`E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)| ∈ [0,∞]`,

where `τ_z g` is placed in the stress-tensor slot `T`. The function `E_{f,𝔅}` is nonincreasing in `R`. Condition `(AN)` holds on lists of length `n` iff

`liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0` for all such `f` and `𝔅`.

Equivalently `∀f ∀𝔅 ∃ r_j(f,𝔅)→∞` with `r_j⁴ E_{f,𝔅}(r_j)→0`. It is not `lim R⁴E=0`, does not supply a uniform sequence in `f,𝔅`, cutoff or volume, and carries no numerical constant beyond the exponent `4` (`AN` abbreviates *annular*, not *anomaly*).

**Tempered scope.** Temperedness of `S_{1+n}` gives, for fixed `f,𝔅`, only polynomial growth `|S_{1+n}(τ_z g⊗f)| ≤ C_{f,𝔅}(1+|z|)^N` for some `N`; it does not give decay in `z`. Thus `E_{f,𝔅}(R)` may be infinite for finite `R`; `(AN)` itself forces finiteness along the sequence `r_j` and hence for all large `R` (monotonicity). Under reflection positivity, translation invariance and the separated-support two-frame bounds `(SD)`, the connected correlator is the Osterwalder-Schrader matrix element

`S_{1+n}(τ_z g⊗f) − S_1(τ_z g)S_n(f) = ⟨[F_f], e^{-tH'}(1−P_Ω)[G_g]⟩`

for `z=(t,0)` and admissible tests, where `H'` is the Hamiltonian of the reconstruction from words with at most one frame insertion. Scalar-sector exponential clustering bounds only the scalar sub-Hilbert space, not frame words `[G_g]`; a spectral gap on `H'` is a sufficient, strictly stronger condition for `(AN)`.

**Annulus constants (from the Ward identity with test `χ^R(y)=ω(y/R)Xy`).** The boundary term is

`c^R := S_{1+n}(h^R⊗f) − S_1(h^R)S_n(f)`, `h^R_{μν}(y) = (∂_μω)(y/R)(Xy)_ν`,

supported in `{R≤|y|≤2R}`. Decomposing `h^R = Σ_k τ_k g^R_k` over `k∈Λ=½Z⁴` with `R−1≤|k|≤2R+1` gives

`|c^R| ≤ N(R) E_{f,𝔅_X}(R−1) ≤ c₀(1+R)⁴ E_{f,𝔅_X}(R−1)`,

with `N(R)=#{k∈Λ: R−1≤|k|≤2R+1}`. Exact verified constants:

- `(8R+5)⁴ ≤ 4096(1+R)⁴` for `R≥1` (difference `6144R³+14976R²+12384R+3471>0`), so `c₀=4096=8⁴` is valid; sharper cover bounds give `N(R)≤128π²(1+R)⁴<1264(1+R)⁴` (`128π²<1264`), so `c₀=1264` (and also `1300/2048` for `N(R)`) are valid cover constants and the no-bypass constant improves to `16·1264=20224`; the elementary cube bound alone requires `4096` and gives `16c₀=65536`;
- direct counts `N(1)=6577`, `N(2)=49624`, `N(3)=188864`; asymptotic `N(R) ~ 120π² R⁴` (`120π² ≈ 1184.3525`);
- cutoff transfer `(r+2)⁴ ≤ 16r⁴` for `r≥2`, exact factorization `16r⁴−(r+2)⁴=(r−2)(15r³+22r²+20r+8)`; `(r+2)⁴ ≤ 81r⁴` for `r≥1`;
- threshold table for `E(R)=C R^{-p}`: `R⁴E=C R^{4-p}` grows for `p<4`, is constant for `p=4` (fails `(AN)`), decays for `p>4`; `E(R)=C(1+R)^{-4}/\log(2+R)` satisfies `(AN)` without any power gain (`c₀(1+R)⁴E(R−1)/C≤595.25` at `R=1000`, then `→0`).

## 2. Quantitative no-bypass lemma and reconstruction structure

At the annulus step the Ward identity, symmetry of `T`, `Tr(tX)=0` and the vacuum subtraction give, for all `R` larger than the support radius of `f`, the exact identity

`c := S_n((K^{(n)}(X) − L_X)f) = c^R`.

**Lemma.** If `c ≠ 0`, then for every `r = R−1 ≥ 2`,

`|c| ≤ c₀(r+2)⁴ E_{f,𝔅_X}(r) ≤ 16 c₀ r⁴ E_{f,𝔅_X}(r) = 65536 r⁴ E_{f,𝔅_X}(r)`,

hence the finite-`r` pointwise bound `r⁴ E_{f,𝔅_X}(r) ≥ |c|/c₀·(r/(r+2))⁴ ≥ |c|/65536` for all `r≥2` (worst at `r=2`). Taking `r→∞` gives the sharp liminf bound

`liminf_{r→∞} r⁴ E_{f,𝔅_X}(r) ≥ |c|/c₀ = |c|/4096 > 0`:

`(AN)` fails quantitatively. Here `65536 = 16c₀` is only the finite-`r` worst-case constant from `(r+2)⁴≤16r⁴`; `1/4096 = 1/c₀` is the sharp asymptotic coefficient. With the sharper cover constant `c₀=1264` these improve to `|c|/1264` (sharp liminf) and `|c|/20224` (pointwise `r≥2`). Conversely, along a sequence with `r_j⁴E(r_j)→0`, `|c|≤c₀(r_j+2)⁴E(r_j)→0`, so `c=0`: `(AN)` implies the twisted rotation identity `S_n((L_X−K^{(n)}(X))f)=0`.

**Reconstruction path.** In the accepted consumer graph the all-field Wightman node has the unique minimal leaf bundle

`{BAL, R47, E, I2, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`

(one bundle, eight singleton cuts; every leaf is load-bearing). Scalar-sector reconstruction bypasses `AN_FRAME` (it needs only the scalar dictionary), but it does not give frame or sharp-time Wightman fields: the reconstruction theorem is stated for the scalar dictionary `D_0` only and explicitly proves neither restriction across spatial coincidences nor individual sharp-time operator fields. No accepted derivation reaches all-field Wightman reconstruction without `AN_FRAME` or an equivalent frame-list decay/gap input.

**`AN` is sufficient but not necessary for raw frame-list SO(4) covariance.** The O(4)-covariant oscillator model M1 below has all correlators depending only on Euclidean distance, so the twisted identity with `K=0` and raw frame-list SO(4) covariance hold, while `(AN)` fails (`lim R⁴E=c/π²>0`). The reason is cancellation: the boundary defect `c^R` is an X-weighted (antisymmetric) contraction over the annulus, which vanishes by rotational covariance even though the unweighted sup `E(R)` decays only as `R^{-4}`. Hence `AN ⇔` raw frame covariance is false. (`E1_FRAME` as a consumer theorem node is the output of the frame-covariance theorem under the Ward identity with contact `K` and `(SD)` hypotheses; the model does not verify that Ward identity with contact `K`, so no consumer-node claim is made.) `AN` is a strong sufficient annular criterion, and a hypothetical bypass would need a genuinely new covariance argument, none being known.

## 3. Counterexample class: oscillator and finite-dimensional models

Take an independent massive free scalar `S` of mass `m>0` as the scalar sector (reflection positive, O(4)- and hypercubic-covariant, translation invariant, tempered, exponential clustering with gap `m`, canonical free stress tensor): the scalar E1 inputs (Euclidean covariance, reflection positivity, temperedness, translation/hypercubic covariance, exponential clustering with gap) hold. The Wilson-RG-specific inputs such as `I2_STRESS`/`E_WILSON` are not represented in this continuum model. For the frame slot take a Gaussian oscillator field with Källén-Lehmann spectral measure `μ` on `[0,∞)`, covariance

`G_μ(r)=∫_0^∞ Δ(r;s) dμ(s)`, `Δ(r;s)=√s K_1(√s r)/(4π²r)` (`Δ(r;0)=1/(4π²r²)`),

embedded with a fixed symmetric tensor polarization so that one-point functions vanish. Positive mixtures of free-scalar covariances are reflection positive, O(4)-covariant, tempered (short distance `G~μ([0,∞))/(4π²r²)`, locally integrable in 4D) and decreasing in `r`. For normalized nonnegative unit-ball bumps `f,g` in a length-1 frame list, `G_μ(R+2) ≤ E(R) ≤ G_μ(R−2)` for `R≥8`.

**M1 (critical oscillator bath), `μ = c·1_{(0,1]}(s) ds`.** Exact closed form:

`G(r) = c/(2π²r⁴) ∫_0^r t²K_1(t)dt = c/(2π²r⁴)(2 − r²K_2(r))`,

using `d[t²K_2(t)]/dt = −t²K_1(t)`. `G>0` is decreasing, and `lim_{r→∞} r⁴G(r)=c/π²`. Certified lower bound: from `K_2(t)=∫_0^∞ e^{-t\cosh u}\cosh(2u)du`, `cosh u≥1+u²/2`, `cosh(2u)≤e^{2u}`,

`K_2(10) ≤ e^{-10+1/5}√(π/5) < e^{-9.8} < 1/8000` (since `√(π/5)<1` and `e^9>8000`).

Hence `∫_0^{10}t²K_1=2−100K_2(10)>159/80`, `G(R)≥c·159/(160π²R⁴)` for `R≥10`, and for normalized bump tests

`liminf_{R→∞} R⁴E(R)/c ≥ 159/(160π²) = 0.100688… > 159/1600 = 0.099375`,

with `limsup R⁴E(R)/c ≤ 1/π²` and, from the exact asymptotic, `lim_{R→∞} R⁴E(R) = c/π² = 0.101321… c > 0`. Thus `(AN)` fails at the critical exponent `4`, while all scalar E1 inputs hold. The model's correlators are O(4)-covariant by construction, so raw frame-list SO(4) covariance and the twisted identity with `K=0` hold even though `(AN)` fails; this is a model-class covariance statement, not a verification of the frame-covariance theorem's Ward/SD hypotheses.

**M2 (massless single oscillator), `μ=δ_0`.** `G(r)=1/(4π²r²)`; `R⁴E(R) ≥ R⁴/(4π²(R+2)²) → ∞` (at `R=100` the lower bound exceeds `240.29`); `(AN)` fails, with scalar E1 sector unchanged.

**M3 (finite-dimensional transfer models).** On `C³` with `T=diag(1,e^{-m_s},e^{-m_f})`, scalar observable `diag(0,1,0)` (correlator `e^{-m_s t}`, gap `m_s=ln2>0`) and frame observable `diag(0,0,1)` (correlator `e^{-m_f t}`):
- `T=diag(1,1/2,1)` (`m_f=0`): frame correlator `=1`, `t⁴E(t)=t⁴→∞`: fails the annulus estimate; scalar E1 gap `ln2` intact.
- `T_N=diag(1,1/2,1−1/N)`: each finite `N` has frame gap `μ_N=−ln(1−1/N)>0` and satisfies the annulus estimate, but `sup_t t⁴e^{-μ_N t}=(4/(eμ_N))⁴→∞`; exact rational witnesses `400⁴(99/100)^400=4.5953×10⁸>10⁸` (`N=100,t=400`) and `4000⁴(999/1000)^4000=4.6794×10¹²>10¹²` (`N=1000,t=4000`). No uniform finite-dimensional annulus bound.

**M4 (cutoff bath and quantifier swap).** For `μ_ε=c·1_{(ε,1]}ds`, each fixed `ε>0` has exponential frame decay rate `√ε` (from `K_1≤K_{3/2}`), hence satisfies `(AN)`; the diagonal `ε_n=1/n², R_n=n²` satisfies `R_n⁴E_n(R_n) ≤ 3.092×10⁻⁶ c < 1/20` at `n=20`; yet the limit `ε→0` has `lim_R R⁴E=c/π²>0`. Limits in cutoff and distance do not commute: no uniform-in-cutoff `(AN)` follows from finite-cutoff exponential decay.

**Sharp threshold.** For `ρ(s)=c s^α 1_{(0,1]}` (`α>−1`), `G_α(r)~C_α r^{-4-2α}` with `C_α=2^{2α}Γ(2+α)Γ(1+α)/π²` (`C_0=1/π²`, `C_{1/2}=3/(4π)`, `C_1=8/π²`, `C_2=192/π²`): `α=0` fails `(AN)`, every `α>0` passes, and log-vanishing densities pass with `R⁴E~c/(π²2^p(\log R)^p)→0`. The exponent `4` is sharp.

## 4. Hostile replication: Ward-consistent model and ghost transverse-traceless no-go

**Ward-consistent Gaussian `V₁₉`-model (from an independent sibling lane, replicated here).** Take the independent massive free scalar `S` (mass `m>0`) and a centered traceless symmetric Gaussian tensor field `h_{μν}` in `Sym²₀R⁴=A⊂V₁₉` with covariance `⟨h_{μν}(x)h_{ρσ}(0)⟩ = P^tl_{μν,ρσ}/(4π²|x|²)`, where `P^tl_{μν,ρσ}=½(δ_{μρ}δ_{νσ}+δ_{μσ}δ_{νρ})−¼δ_{μν}δ_{ρσ}` is the rank-9 orthogonal projector onto symmetric traceless matrices. Let `T_{μν}=G_{μν}(h)` be the linearized Einstein tensor (two derivatives of `h`), and take the Ward contact `K=Q=0`. Independent exact-rational replication verifies: (i) `P^tl` is an orthogonal rank-9 projector, so the covariance is a positive mixture of nine massless free scalar modes and is reflection positive, tempered, O(4)-covariant, Gaussian; (ii) the Einstein symbol is self-adjoint and transverse `k^μG_{μν}=0`; the mixed symbol `C(k)=G(k)P^tl/k²` (bounded of degree 0 near `k=0`) is distributionally transverse, `∂_μC=0` including contacts; (iii) at the rational unit direction `e=(3/5,4/5,0,0)`, the contraction of `C` with off-diagonal traceless tests is `v=4`, giving `v/(4π²)=1/π²∈(0.10132,0.10133)`, so `liminf_{R→∞}R⁴E(R)≥1/π²>0.101`: `(AN)` fails at `r^{-4}`; (iv) the Ward identity holds on separated one-frame-plus-scalars lists with `K=Q=0`: the left side vanishes by distributional conservation, and the orbital right side is a correlator with one centered `h` insertion and scalar copies, which vanishes by Gaussian independence. Caveats: `T=G(h)` is a differential object of scaling dimension 3, not a same-point algebraic dimension-4 frame combination as in the Wilson stress-tensor structure, and single-`h` plus scalar correlators vanish; it is a model-class strengthening (Ward identity verified) and not actual Wilson theory.

**Ghost transverse-traceless no-go (replicated).** For a conserved transverse-traceless Gaussian propagator `Π^{TT}(p)/(p²+s)`, the `0000` time-domain Laplace measure at `k=s=1` has residues `A=−1/6`, `B=1/6`, `C=1/(3√2)`. For the test `f(τ)=(1−9τ/10)` the reflection-positivity form is `M=(281√2−428)/2400∈(−0.0127526,−0.0127524)<0`, so that ghost transverse-traceless critical family is not reflection positive. This is consistent with the Ward-consistent model above, whose covariance uses the constant positive projector `P^tl/k²` rather than the momentum-dependent ghost projector, and whose failing correlator is `T-h` (`r^{-4}`) while `T-T` decays as `r^{-6}`.

**Conditional cutoff-transfer implication.** A sibling argument derives `(AN)` (exponentially on the `C_c^∞(E_n\Δ_n)` domain) from the whole-transfer-matrix gap supplied by the open finite-box seed hypothesis plus the open frame-list source-condition input and lattice norm bounds, without constructing a frame dictionary; its exact constants (`log(3425/3416)` bracket, `sup_{R≥0}R⁴e^{-mR/2}=(8/(em))⁴`, thermal margin `>10²⁰`) are replicated. It is a conditional implication of annular decay from existing (open) seed/source inputs, not an unconditional bypass to all-field Wightman reconstruction; the actual-Wilson leaf remains open.

## 5. Verdict and scope

- **Kill-test arm B (counterexample model):** satisfied at model-class scope. The Gaussian Källén-Lehmann/oscillator class with spectral measure charging `s=0` (density `ρ~c` at threshold or atom `δ_0`), the finite-dimensional zero-mode transfer model, and the Ward-consistent Gaussian `V₁₉`-block model all satisfy the scalar E1 inputs and fail the annulus-frame estimate. Counterexample class recorded.
- **Kill-test arm A (bypass to all-field Wightman reconstruction without `AN`):** not met unconditionally. The accepted path has a unique minimal leaf bundle with `AN_FRAME` load-bearing; scalar reconstruction bypasses it but does not cover frame/sharp-time fields; the quantitative lemma (`r⁴E(r)≥|c|·(r/(r+2))⁴/c₀ ≥ |c|/65536` for `r≥2`, sharp liminf `liminf r⁴E≥|c|/4096`) shows the boundary defect is killed only by `(AN)` or a stronger `FRAME-GAP` input. A conditional cutoff-transfer implication of `(AN)` from open seed/source inputs is noted in §4; it is not an unconditional bypass. Exact failing lemma: the uniform frame-list annular majorant `L_AN-frame`, or the stronger `L_FRAME-GAP` (spectral gap on the at-most-one-frame reconstruction under `(SD)`).
- **Scope:** the oscillator/finite-dimensional models and the Ward-consistent Gaussian model are model-class constructions; the oscillator class does not verify the renormalized frame Ward identity `(W_{K,Q})` with contact `K`, the Ward-consistent model has a differential scaling-dimension-3 `T` rather than the dimension-4 algebraic frame combination, none verifies the literal cutoff-uniform `(SD)` bound for Wilson fields, and none is actual 4D SU(2) Wilson theory. The actual 4D SU(2) Wilson annular-frame leaf remains open; no actual-Wilson theorem or counterexample is claimed.

## 6. Verification

A deterministic pure-Python standard-library certificate (`checks.py`, exact `fractions`/integer arithmetic, no network) reproduces the source anchors, frozen ledger hash, consumer-graph bundle/cut audit, all annulus and transfer identities, exact shell counts, exact π/e/square-root brackets, the `K_2(10)<1/8000` and `159/1600` bound chain, the oscillator/finite-dimensional witnesses, the hostile replication of the Ward-consistent Gaussian model and ghost transverse-traceless no-go, and corruption controls: `SUMMARY PASS=104 FAIL=0 TOTAL=104`. Exact constants: `c₀=4096` (cube bound; sharper valid cover constant `1264` via `128π²<1264`, giving sharp liminf `|c|/1264` and pointwise `r≥2` bound `|c|/20224`), pointwise `r≥2` no-bypass constant `16c₀=65536`, sharp liminf constant `c₀=4096`, `N(1,2,3)=6577,49624,188864`, `159/(160π²)=0.100688… > 0.099375`, `lim R⁴E=c/π²`, `K_2(10)<1/8000`, `400⁴(99/100)^400=4.5953×10⁸`, `4000⁴(999/1000)^4000=4.6794×10¹²`, `1/π²∈(0.10132,0.10133)`, ghost form `M=(281√2−428)/2400≈−0.0127525<0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
