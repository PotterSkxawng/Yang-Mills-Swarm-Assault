# Exact Counterexample and Obstruction Map for the Constructive UV-OS → OS/Wightman → Mass-Gap Chain

**Scope and labels.** `PROVED` = complete elementary argument or exact finite algebra; `COUNTEREXAMPLE` = explicit model-class counterexample to a proposed implication; `OPEN` = unproved. All counterexamples below are model-class (Gaussian generalized free field, abstract lattice/0-dimensional lognormal product measure, finite-state rational 0+1D transfer families, 3-state rational chain). None is a counterexample to actual four-dimensional SU(2) Wilson lattice gauge theory, and no actual-Wilson existence, UV-OS, O4c, OS-reconstruction, mass-gap or Clay theorem is proved or refuted. Actual-Wilson gaps remain `OPEN`.

## 0. Verdict: first false/unproved step in the chain

The accepted constructive route for actual Wilson runs: finite-volume Wilson Gibbs measure and reflection-positive transfer operator (proved finite volume) → RG/existence input `(O4c)/(LOC2*)` + Balaban inputs and UV-transfer reading → UV-OS base state satisfying E0′, E2 (reflection positivity), E3 (symmetry), translations, hypercubic `B_4` covariance and derivatives/contacts → Euclidean O(4) covariance E1 (scalar sector needs the mass-gap seed `E` and increment-birth input `(I2)` through the stress-tensor Ward identity) → clustering E4 at a rate → scalar-sector Wightman reconstruction → mass gap via `E_WILSON` or Wall-II estimates.

1. **First unproved actual-Wilson step (source gap, not a counterexample).** The RG input `(O4c)/(LOC2*)` is unproved from the printed Balaban/Smith statements. The first missing literal-print clause is the history-uniform added-family/old-birth extension `(A)`: printed `(B5)` explicitly states that the added-family extension "is not part of the printed statement." Conditional on the named readings, the implication `(LOC2*) ⇒ (O4c)` is closed with explicit uniform constants (`C_5^{(2)}=(4A_0^2+9A_0^3)S^2+(27A_0^3+48A_0^4)S^4+375A_0^5S^6`, decay `δ_0/2`, finite second moment, torus comparison at every `η<min(κ_0,δ_0/4)`; the endpoint rate is not attained and polynomial degree 24 is sharp in the abstract Gaussian class). Next in line is the unprinted UV-transfer reading of Balaban `(B4)` (Remark 4.7), then the complex-uniform readings `(W),(H),(TL)` and `β_B>0` statement lock. Actual-Wilson unconditional `(O4c)/(LOC2*)` remains `OPEN`.
2. **First false-as-implication OS step (`COUNTEREXAMPLE`, model class).** E1 (O(4) covariance) is not implied by E0′, E2, E3, translations, full `B_4` covariance (all 384 signed coordinate permutations), mass gap, exponential clustering E4 and nontriviality. The Gaussian generalized free field with covariance `C_m(x,y)=exp(-m∑_{i=0}^3|x_i-y_i|)` satisfies all of these and fails E1; at `m=log 2`, the rational rotation `R∈SO(4)` with `cos=3/5, sin=4/5` in coordinates `(0,1)` maps `(5,0,0,0)` to `(3,4,0,0)` while `C_Z(5,0,0,0)=2^{-5}=1/32 ≠ 1/128=2^{-7}=C_Z(3,4,0,0)`. Hence any proof of E1 must use genuine O(4)/rotation input (in the accepted actual-Wilson route, `E+(I2)` through the Ward identity); `B_4` plus clustering cannot substitute.
3. **Uniformity gaps are real (`COUNTEREXAMPLE`, model class).** Dropping a uniform positive rescaled gap, E0′ growth control, uniform nontriviality, full cyclicity, or a fixed subsequence each admits an exact rational/analytic counterexample (Sections 1-2). No positive uniform mass-gap bound follows from finite-volume positivity, pointwise convergence and uniform nontriviality alone.

## 1. Exact counterexamples

### 1.1 Uniform rescaled gap and E4 non-closure (CE-2)

For `N≥2`, let `p_N=1/(2N^2)`, `π_N=(1/2,1/2)`, `K_N=[[1-p_N,p_N],[p_N,1-p_N]]`. Then:

- `K_N` is symmetric, strictly positive, stochastic and positive definite; eigenvalues `1` and `λ_N=1-2p_N=1-1/N^2∈(0,1)`; reversible with respect to `π_N`. It is a valid finite-state reflection-positive, positivity-improving transfer family, with finite-volume gap `γ_N=-log λ_N>0` and rescaled gap `Δ_N=Nγ_N`.
- Exact bound: using `-log(1-x)≤x/(1-x)` for `0<x<1`,
  `Δ_N ≤ N·(1/N^2)/(1-1/N^2) = N/(N^2-1) ≤ 2/N → 0`.
  Hence no uniform `c>0` satisfies `Δ_N≥c` eventually (nor along any subsequence): `(UG-W)_sub(c)` fails.
- Uniform nontriviality: for `f=1_{state 1}`, `Var_{π_N}(f)=1/4` for every `N`.
- Pointwise limit and failure of E4: `C_{f,N}(t)=(1/4)λ_N^t`. At physical time `t_N=⌊Nτ⌋`, `λ_N^{t_N}=(1-1/N^2)^{t_N}→1` (exact Bernoulli bound `(1-1/N^2)^N≥1-1/N`) and `C_{f,N}(t_N)→1/4≠0`. The limit state is reflection-positive, symmetric, time-translation-invariant and tempered, but its two-point function is constant in time: E4 fails in the time direction and the reconstructed Hamiltonian has an atom at energy 0 (`K_N→I`), so there is no mass gap. Exact sample: `C_{100}(100)=(1/4)(9999/10000)^{100}∈(0.247,0.248)`.

A spatial tensor product of independent copies at each site gives exact spatial clustering and translation invariance while retaining frozen time correlations and `Δ_N→0`. Thus pointwise convergence, positive finite-volume gaps and uniform nontriviality do not imply E4 or a mass gap; the missing hypothesis is precisely the uniform quantifier `(UG-W)_sub(c)` (equivalently the uniform one-step Poincaré inequality `C_f(1)≤e^{-c/N}Var(f)`). This complements the trivial-limit obstruction where `Δ_N→1` but the variance vanishes.

### 1.2 E0′ independence and non-closure (CE-3)

Let `Y~N(0,1)` and `X=e^Y`; its moments are `m_k=E[X^k]=e^{k^2/2}`. For any `B>0`, along `k=2n`, `log m_{2n}=2n^2` dominates `B log((2n)!)≤2Bn log(2n)`, so `m_{2n}/(2n)!^B→∞`: every uniform-in-`n` tempered growth bound `(n!)^B` fails. Exact witness at `n=100`, `B=11`: `(27/10)^6=387420489/1000000>200`, hence `e^6>(27/10)^6>200`, `log 200<6`, and

`11 log(200!) ≤ 11·200·log 200 < 11·200·6 = 13200 < 20000 = log m_{200}`,

so `m_{200}=e^{20000}>(200!)^{11}`. An independent-product lattice measure with this one-site law is reflection-positive (product measure; half-space independence gives a rank-one positive-semidefinite kernel), symmetric, translation- and `B_4`-invariant and clustering (independence across distinct sites), but violates E0′ at coincident points. Truncating/rounding `Y` to a grid `Y_k=round(kY)/k·1_{|Y|≤k}` yields finite-support measures whose moments converge to `e^{k^2/2}` for each fixed `k`; each satisfies E0′ with its own finite constant. Hence E0′ is independent of the other limit-closed OS axioms and is not preserved by pointwise limits without a uniform-in-`n` growth bound.

### 1.3 Non-unique subsequential limits and mass-gap values (CE-4)

For `k≥2` and uniform `π=(1/2,1/2)`, define two symmetric reversible two-state chains:

- Family A: `p_k=1/(2k+1)`, eigenvalues `1`, `λ_k^A=(2k-1)/(2k+1)`.
- Family B: `p_k'=2/(2k+1)`, eigenvalues `1`, `λ_k^B=(2k-3)/(2k+1)>0` (positive for `k≥2`).

Both are strictly positive symmetric stochastic with `Var(f)=1/4` for `f=1_{state 1}` (uniform `(NT)`) and `C_k(t)=(1/4)λ_k^t`. Using `x/(1+x)<log(1+x)<x`:

- `2k/(2k+1) < Δ_k^A < 2k/(2k-1) → 1`, and `Δ_k^A=2k·atanh(1/(2k))>1`;
- `4k/(2k+1) < Δ_k^B < 4k/(2k-3) → 2`, and `Δ_k^B>1` for all `k≥2`.

Thus `(UG-W)_sub(1)` holds for both. Set `ω_k=ω_k^A` for even `k` and `ω_k=ω_k^B` for odd `k`. At physical time `τ=1` (`t_k=k`), even subsequence correlations tend to `1/(4e)`, odd to `1/(4e^2)`; exact rational enclosures from `27/10<65/24<e<163/60+7/4320<11/4` give

`1/(4e)∈(1/11, 5/54)`, `1/(4e^2)∈(4/121, 25/729)`, with `1/11>25/729`.

The two subsequential limits have distinct time correlations (`(1/4)e^{-τ}` vs `(1/4)e^{-2τ}`) and distinct mass gaps exactly 1 and 2; the full sequence has no pointwise limit at `τ=1` even though it satisfies `(UG-W)_sub(1)` and uniform `(NT)`. Hence subsequential extraction does not determine a unique limit theory or a unique mass-gap value. Replacing Family B by the trivial family (`p_k=2(k-1)/(k(2k+1))`, `q_k=2/(k(2k+1))`, stationary `(1/k,1-1/k)`, same eigenvalues) gives odd subsequence limit with variance `(k-1)/k^2→0` (trivial) and even subsequence limit variance `1/4` (nontrivial gap 1).

### 1.4 Supplementary: scalar-sector decay does not bound the full gap (CE-S)

Let `π=(1/3,1/3,1/3)` and

`K_3=[[19/24,1/24,1/6],[1/24,19/24,1/6],[1/6,1/6,2/3]]`.

`K_3` is symmetric, strictly positive, stochastic, with eigenvectors `(1,1,1)`, `v=(1,1,-2)`, `w=(1,-1,0)` and eigenvalues `1`, `1/2`, `3/4`. The block-constant scalar observable `f=1_{state 3}=(0,0,1)` lies in `span{1,v}` and has `C_f(t)=(2/9)(1/2)^t` (decay rate `log 2`); the hidden observable `w=(1,-1,0)` is invisible to the scalar block algebra and has `C_w(t)=(2/3)(3/4)^t` (energy gap `log(4/3)<log 2`). The full algebra generated by `{f,w}` separates the three states, so the constant vector is cyclic for the full space, while the scalar-block subalgebra is not cyclic and misses the lower-mass mode. Thus exponential decay at rate `c` on a scalar sector alone does not imply a full-theory gap `≥c`; scalar-sector Wightman reconstruction needs an extra statement excluding lower-mass non-scalar states in the orthogonal complement.

## 2. Closure lemma and sharp hypothesis minimality

**Lemma (`PROVED`, abstract).** Let states `ω_k` on cylinder functions on a lattice with a fixed reflection `θ`, fixed equal spacing, converge pointwise on every finitely supported observable to `ω`.
1. If every `ω_k` satisfies E2 (time-reflection positivity), then `ω` satisfies E2, since each reflection-positive test is a finite linear combination of cylinder functions and `ω(θf·f)=lim_k ω_k(θf·f)≥0`.
2. E3 symmetry and translation invariance pass when the reflected/translated configurations are in the convergence domain; lattice `B_4` covariance passes under the corresponding signed coordinate permutations, not continuous rotations.
3. E1 (O(4)) does not pass and is not implied by E0′/E2/E3/translations/`B_4`/gap/E4: Section 0 item 2.
4. E4 and mass gap do not pass from pointwise convergence plus finite-volume positive gaps plus uniform nontriviality: Section 1.1. What does pass is the uniform exponential bound: if `Δ_k=N_kγ_k≥c>0`, then for every fixed bounded local real observable `f` and `τ>0`, choosing `t_k` with `t_k/N_k→τ` gives `|ω_k(f(0)f(t_k))−ω_k(f)^2|≤e^{-c(t_k/N_k)}||f||_∞^2`; the limit obeys diagonal exponential decay at rate `c`, so the Laplace-gap lemma gives `P_{[0,c)}(H)=|Ω><Ω|`, and nontriviality `(NT)` places the excited spectrum in `[c,∞)` and yields mass gap `≥c`.
5. E0′ needs a separate uniform-in-`n` growth bound (Section 1.2); uniform nontriviality needs a uniform variance lower bound and is subsequence-sensitive (Section 1.3 and the trivial-limit family); full-theory gap needs full cyclicity (Section 1.4).

**Sharp minimality ledger (model class).**

| Dropped hypothesis | Certificate satisfying the rest | Failure |
|---|---|---|
| E1 (O(4) covariance) | GFF `C_m(x,y)=exp(-m∑|x_i-y_i|)` | fails E1 (`1/32≠1/128`), yet E0′/E2/E3/translations/`B_4`/E4/gap/nontriviality hold |
| uniform rescaled gap | `p_N=1/(2N^2)`, `π=(1/2,1/2)` | `Δ_N→0`, limit correlation constant `1/4`, E4 fails, no gap; uniform variance `1/4` |
| nontriviality | trivial-limit two-state family (`p_N=2(N-1)/(N(2N+1))`, `q_N=2/(N(2N+1))`) | rescaled gap `→1` and trace bound hold, limit is trivial with variance `→0` |
| full cyclicity/field content | 3-state `K_3` above | scalar-block decay rate `log 2`, full gap `log(4/3)` |
| subsequence uniqueness | alternating families A/B | limit gaps 1 vs 2; disjoint correlations; no full limit |
| E0′ growth | lognormal moments `e^{k^2/2}` | `m_{200}>(200!)^{11}` |

Every entry is model-class only; the actual-Wilson hypotheses (O4c/LOC2 source gap, UV-transfer reading, `E`, `(I2)`, frame/sharp-time leaves, `E_WILSON`/Wall-II bundles) remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
