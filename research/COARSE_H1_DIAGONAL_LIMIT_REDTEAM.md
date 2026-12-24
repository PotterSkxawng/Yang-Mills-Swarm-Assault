# Boundary-case red team of the coarse (H1) and diagonal-limit / regularity / nontriviality package for the Cor. 102 chain

**Integrator card.**

- **Claims / labels.** (R1) `PROVED` quantifier audit: the repaired diagonal covariance-to-gap theorem consumes only diagonal finite-torus `BP(n_k,ϖ)` (one even torus per scale); "all-tori (H1)" (an infinite even-`L` set at every fixed scale, as in v7 Theorem 66) is strictly stronger and is not what the diagonal Cor. 102 route needs. Cor. 166 supplies only diagonal `BP(n_0,1/2)` on `12≤k, 0≤β_k≤k+2, 2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`, a finite interval at every fixed `k`. (R2) `COUNTEREXAMPLE` (exact rational collective-mode model, not Wilson): exact BP quotient `E_n(S)/Var(S)=1/(1+κ(L^4−n^4))→0`; with `κ=1,n=2`: `1/241` at `L=4`, `1/4081` at `L=8`. Hence no uniform-in-`L` BP constant survives a collective mode; combined with the finite Cor. 166 ceiling and the quoted flat-coarse-law threshold `ϖ≤n^2/L^2`, diagonal `(H1)+(H2)` does not imply all-tori `(H1)`. (R3) `PROVED` regularity weakening: the uniform renormalization bound `sup_k |Z_{k,j}|<∞` in the repaired Theorem A′ is redundant; `log(1+max_j|Z_{k,j}|)=o(L_k a_k)` suffices. (R4) `COUNTEREXAMPLE`/`PROVED` nontriviality independence: a diagonal product-Haar tower at `β=0` with the constant local field satisfies uniform `BP(n_0,1/16)`, uniform `Z_k=1`, and admits a Def. 44 diagonal limit that is trivial (`H=CΩ`); hence BP + limit existence + bounded `Z_k` do not imply nontriviality. (R5) `COUNTEREXAMPLE` (abstract Def. 44 / transfer-spectrum class): for bounded `n_k=n_0=2` the improved rate `m_*^{imp}=ϖ/(16e²ℓ)` fails while the exact liminf rate `ϖ/(e²q_{n_0}ℓ)=16ϖ/(625e²ℓ)` and official `m_*` hold with equality; `n_k→∞` is essential. (R6) Actual 4D SU(2) Wilson: diagonal Def. 44 limit existence, nontriviality, all-tori `(H1)` beyond the Cor. 166 range, and intermediate-law uniformity remain `OPEN`.
- **Scope.** Exact finite-dimensional Hilbert/transfer-matrix analysis, exact model counterexamples, and one proof-theoretic weakening of a conditional theorem. No actual 4D SU(2) Wilson existence, mass-gap, or Clay claim is made; all model counterexamples are labelled non-Wilson.
- **Constants.** `q_n=(2+1/n)^4`, `q_2=625/16`, `q_n↓16`, `m_*=16ϖ/(625e²ℓ)`, `m_*^{imp}=ϖ/(16e²ℓ)=(625/256)m_*`; collective quotient `1/(1+κ(L^4−n^4))`; Cor. 166 ceiling at `k=12`: `2^12/(17·12)=1024/51<20.1` and `e^{1024/51}<2.72^{20}·1.11<10^9`.
- **Files.** `REPORT.md` (this report), `checks.py`, `checks.log` (`62 PASS / 0 FAIL`, pure Python 3 stdlib, exact `Fraction`).
- **One-line public summary.** Quantifier split of coarse (H1) into diagonal versus all-tori, exact collective-mode and trivial-limit boundary counterexamples, and removal of the bounded-renormalization regularity clause from the diagonal Cor. 102 consumer theorem.
- **Opening exploited.** Repaired Theorem A′ / B2 (`THEOREM_A_VERIFIED`, D1-D9) and the diagonal reduction recorded in `THEOREM_A_TO_SMITH`; Cor. 166 restricted-range diagonal `(H1)`; v7 Prop. 132/133 model separators as recorded in `H1_PROBE`/`H1_DOBRUSHIN`; sharp Gram/Cor. 102 chain of the prior-wave C12 reports.
- **Ledger item moved.** Coarse `(H1)` all tori and A′ diagonal limit, regularity, nontriviality package: refined from a single `OPEN` block into five adjudicated subclauses (Section 7): diagonal `(H1)` quoted-supplied on the Cor. 166 range; all-tori `(H1)` strictly stronger and unused by the diagonal theorem; bounded-`Z_k` regularity `PROVED` redundant; nontriviality independent and separate; diagonal Def. 44 limit existence still `OPEN` for Wilson.

---

## 0. Verdict table

| ID | Result | Label | Exact content |
|---|---|---|---|
| R1 | Diagonal vs all-tori `(H1)` quantifier audit | `PROVED` | Repaired Theorem A′ needs one even torus `Λ_{L_k}` per scale (`L_k→∞, L_k a_k→∞`), not an infinite `L`-set at fixed `k`; v7 Thm 66 needs such a set. Cor. 166 covers a finite interval `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}` at each fixed `k` (`e^{1024/51}<10^9` at `k=12`), so it supplies diagonal `(H1)` only, never all-tori `(H1)` at fixed `k`. |
| R2 | Collective-mode model / sharp separators | `COUNTEREXAMPLE` (model) | Gaussian covariance `C=I+κ11^T` on `L^4` sites with `n^4`-site cubes: `E_n(S)/Var(S)=1/(1+κ(L^4−n^4))→0`; values `1/241` (`L=4`), `1/4081` (`L=8`) at `κ=1,n=2`. Quoted flat-coarse-law threshold `ϖ≤n²/L²` (`1/16` at `L=8`, `1/64` at `L=16` for `n=2`) has exact `(H2)` with `C_A=C_B=1` yet fails BP above threshold. All-tori `(H1)` is a genuine collective/uniform-in-`L` condition not implied by diagonal `(H1)+(H2)`. |
| R3 | Bounded-`Z_k` regularity is redundant | `PROVED` | Theorem A′ holds with `sup_k max_j |Z_{k,j}|<∞` replaced by `log(1+max_j|Z_{k,j}|)=o(L_k a_k)`. Proof: finite-`k` covariance bound gives spectral support outside `[0,m_*−δ]` up to mass `O(Z_k²(1+L_k a_k)e^{−δ L_k a_k/4})→0`; Def. 44 convergence at `τ=0` gives uniform total mass and tightness; the limit spectral measure is supported on `[m_*,∞)`. |
| R4 | Nontriviality independence | `COUNTEREXAMPLE` (exact model) | `β=0` product-Haar Wilson tower, diagonal `a_k=2^{-k}a_0`, `L_k=2^{2k}`, `n_k=2`, constant field `Φ≡1`, `Z_k=1`: `BP(2,1/16)` by Efron-Stein, Riemann sums `→∫_{t>0}f`, Def. 44 limit `H=0` on `CΩ`, `ψ(f)=c(f)Ω` dense, trivial; `H=CΩ`. Nontriviality is not a consequence of BP, `Z_k` boundedness, or existence of the diagonal limit. |
| R5 | Improved-rate `n_k→∞` boundary | `COUNTEREXAMPLE` (abstract Def. 44) | With bounded `n_k=n_0=2`, the D3 exact rate is `ϖ/(e²q_2ℓ)=16ϖ/(625e²ℓ)=m_*`, while `m_*^{imp}=(625/256)m_*`. Abstract Def. 44 object with `spec H={0,γ}`, `γ=16/625` (in units `ϖ=e²ℓ=1`) satisfies the official and liminf bounds with equality and violates the improved bound. |
| R6 | Actual Wilson status | `OPEN` | Diagonal Def. 44 limit existence, nontriviality, all-tori `(H1)` outside the finite Cor. 166 range, and intermediate non-Wilson-law uniformity are all unproved for actual 4D SU(2) Wilson. |

---

## 1. Definitions used (quoted)

**Def. 44 (continuum limit).** A Hilbert space `H`, unit vector `Ω`, self-adjoint `H_op≥0` with `H_op Ω=0`, and a linear map `f↦ψ(f)` from the test space `T=C_c^∞({t>0}×R^3)` with dense range, such that for all `f,g∈T` and dyadic `τ∈D=a_0 Z[1/2]_{≥0}`,
`⟨ψ(f),e^{−τH_op}ψ(g)⟩ = lim_k ω_k(θ(\overline{O_k(f)}) τ_{τ/a_k} O_k(g))` and `⟨Ω,ψ(f)⟩ = lim_k ω_k(O_k(f))`. It is nontrivial if `H≠CΩ`.

**Def. 62 (`BP(n,ϖ)`).** For a probability measure `μ` on links of `Λ_L` (`L≥2n+4` even), `V_x` is the cube of `n^4` links with base point in `x+[0,n)^4`, `X=Λ_L`, `P_x` conditional expectation given links outside `V_x`, and `E_n(f)=n^{−4}Σ_{x∈X} μ((f−P_x f)^2)`. The inequality `ϖ Var_μ(f) ≤ E_n(f)` must hold for every real gauge-invariant `f`.

**Def. 99 / Cor. 102.** For coarse map `c`, `S(n',n;C_A,C_B)` is `μ'(Var(f|c))/C_A + E_n^c(F_f)/C_B ≤ E'_{n'}(f)` for all real `f`. If `BP(n_0,ϖ_0)` and `S(n_j,n_{j−1};C_{A,j},C_{B,j})` hold at all levels with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ`, then `BP(n_k,ϖ)` with `ϖ=min(ϖ_0,1/C_A)/Γ`.

**Cor. 166 (quoted restricted range).** For `k≥12`, `b=2^k`, `0≤β_k≤k+2`, `n_0≥2`, and even `L_{0,k}` with `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`, the coarsest straight-path block law of the SU(2) Wilson measure on `Λ_{2^k L_{0,k}}` at `β_k` satisfies `BP(n_0,1/2)`.

**Repaired Theorem A′ (quoted clean form, D1-D9).** Let `a_k=2^{−k}a_0`, `n_k≥2`, `n_k a_k≤ℓ`, `L_k` even with `L_k→∞, L_k a_k→∞`; let `μ_k` be torus Wilson / plaquette-product measures with real class function (or time-translation/reflection invariant measures satisfying `BP(n_k,ϖ)` and the Theorem 64 local covariance bound). Let `O_{k,j}(f)=Z_{k,j}Σ_{x∈Λ_{L_k},x_0>0} a_k^4 f(a_k x)Φ^{(j)}_x` for bounded fixed-stencil gauge-invariant local fields, with `sup_k max_j |Z_{k,j}|<∞`, and allow finite linear combinations. If for all `f,g∈T` and `τ∈D` the scaled two-point functions converge to a Def. 44 object with dense `ψ(T)`, then `σ(H_op)⊂{0}∪[m_*,∞)`, `m_*=16ϖ/(625e²ℓ)`, and `0` is simple; if `n_k→∞`, `m_*` improves to `m_*^{imp}=ϖ/(16e²ℓ)`; without `n_k→∞`, any `m<liminf_k ϖ/(e²q_{n_k}ℓ)` works.

---

## 2. R1 - (H1) quantifier audit (`PROVED`)

**Proposition 1.** (a) The repaired diagonal Theorem A′ consumes `BP(n_k,ϖ)` on the single even torus `Λ_{L_k}` for each `k`; no infinite family of side lengths at fixed `k` is required. (b) v7 Theorem 66 / Corollary 65 require `BP` for all `L` in an infinite set `L_k` of even integers at each fixed `k`. (c) Cor. 166 supplies `BP(n_0,1/2)` on the diagonal range `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`; for each fixed `k` this upper bound is a finite number, so Cor. 166 supplies no infinite-`L` set at any fixed `k`.

*Proof / audit.* (a) is read directly from the hypothesis list of the repaired Theorem A′: the only measures appearing are `μ_k` on `Λ_{L_k}`, and the proof uses `t=τ/a_k≤L_k/2−O(R_0)` for fixed `τ`, which holds for all large `k` once `L_k a_k→∞`. No quantifier `∀L∈infinite set` occurs. (b) is Definition 83/Theorem 66 as quoted in `CORE_REDERIVATION` §1.5-1.6: `Corollary 65` assumes `BP(n,ϖ)` for the Wilson measure of `Λ_L` at `β≥0` for every `L∈ℒ` with `ℒ` an infinite set of even integers `L≥2n+4`; `Theorem 66` assumes the same for each `k`. (c) Cor. 166's upper ceiling is finite for every finite `k`. At `k=12`, `2^12/(17·12)=1024/51<20.1`; using `e<2.72`, `2.72^{1/10}<1.11` (since `(111/100)^{10}>2.72`), and `2.72^{20}·1.11<10^9`, the ceiling is `<10^9` (exact rational inequalities in `checks.py` §S8). ∎

**Consequence (ledger correction).** "Coarse (H1) all tori" as written in the campaign ledger is strictly stronger than the coarsest-scale input the diagonal Cor. 102 route needs. The diagonal route needs only the single-torus sequence of Cor. 166 (plus the other inputs); the all-tori quantifier belongs to the v7 Theorems 65/66 torus-limit route. The two must be tracked as distinct subclauses (Section 7): blurring them either leaves the diagonal route with a spurious extra blocker or overstates Cor. 166 as an all-tori theorem.

**Finite Cor. 166 ceiling per fixed `k`.** At `k=12, β_k=14` (top of the allowed window), the local zero-free/one-link summability certificates fail far beyond any fixed-radius criterion (quoted `H1_DOBRUSHIN`/`H1_PROBE`: `w_cube(14)=2.0548` versus `r_min=0.02419`, `R_FP=0.00567`); the Cor. 166 proof route therefore cannot be upgraded to `L→∞` at fixed `k` by its own finite-torus inequality `96L^4 B_W² η_{b−2}²≤1`. This is a proof-limitation statement, not a constructed Wilson counterexample to all-tori `(H1)`; the model counterexample below shows the logical gap is real in the abstract class.

---

## 3. R2 - collective-mode exact model and separator (`COUNTEREXAMPLE`, model)

**Model (`M_coll`).** Let `Λ` be a 4D torus with `N=L^4` sites (`L` even), `n≥2`, `m=n^4`, and let `φ_y` (`y∈Λ`) be jointly centred Gaussian with covariance
`C_{ab}=δ_{ab}+κ` (`κ≥0`), i.e. `φ=ε+√κ ξ·1` with `ε` i.i.d. `N(0,1)` and `ξ∼N(0,1)` independent. Let the cubes be `V_x={x+[0,n)^4}`, `|V_x|=m`, each site belonging to `m` cubes, and `P_x=conditional expectation given φ` outside `V_x`. For the additive collective observable `S(φ)=Σ_{y∈Λ} φ_y`:

- `Var(S) = 1^T C 1 = N + κN^2 = N(1+κN)`.
- Given `φ_out`, `ξ|out ∼ N(√κ T_out/(1+κN_out), 1/(1+κN_out))` with `T_out=Σ_{y∉V_x}φ_y`, `N_out=N−m`. Hence
  `P_x S = T_out + m√κ·√κ T_out/(1+κN_out) = T_out(1+κN)/(1+κN_out)`,
  so `S−P_x S = Σ_{in}φ − (1+κN)T_out/(1+κN_out)`, and expanding over `ε_in`, `ε_out`, `ξ` gives
  `E[(S−P_x S)^2] = m + m^2κ/(1+κ(N−m))`.
- Therefore `E_n(S) = n^{−4}Σ_x E[(S−P_x S)^2] = (N/m)[m + m^2κ/(1+κ(N−m))] = N + Nmκ/(1+κ(N−m))` and
  \[
  Q_{n,L}^{(κ)}:=\frac{E_n(S)}{Var(S)}
  =\frac{1+mκ/(1+κ(N−m))}{1+κN}
  =\frac{1}{1+\kappa(L^4-n^4)}.
  \tag{3.1}
  \]
- At `κ=1,n=2`: `Q_{2,4}=1/241≈0.004149`, `Q_{2,8}=1/4081≈0.000245`, `Q_{2,16}=1/65521`. For every fixed `ϖ>0`, `Q_{n,L}^{(κ)}<ϖ` for all sufficiently large `L`.

**Proposition 2 (collective-mode obstruction, `PROVED`).** On `M_coll` with `κ>0` fixed, for every fixed `n≥2` and every `ϖ>0`, `BP(n,ϖ)` fails on every torus with `L^4−n^4>(ϖ^{−1}−1)/κ` (in particular, no positive torus-independent BP constant exists as `L→∞`). *Proof.* Apply Def. 62 to the gauge-invariant function `S` (in the field/coordinate model; see scope caveat) and use (3.1): `ϖ Var(S)≤E_n(S)` would require `ϖ≤1/(1+κ(L^4−n^4))`. ∎

**Scope caveat.** `M_coll` is a coordinate/Gibbs-field model of the four-dimensional cube-resampling functional `E_n`, not an actual 4D SU(2) Wilson measure; it is an exact rational illustration of the collective zero-mode mechanism that the v7 corpus records in gauge-theoretic form.

**Quoted gauge-theoretic separators.** In the v7 corpus (`CORE_REDERIVATION` §1.5 and `H1_PROBE` §1.3, quoting v7 Prop. 132-133):
- *flat coarse law `τ_L`* (random gauge transform of a flat connection with uniform holonomy): gauge-invariant; `BP_{τ_L}(n,ϖ)` and its neutral restriction fail for `ϖ>n^2/L^2`; with Haar refinement along blocks, `c_*μ'=τ_L`, covariances of separated local gauge-invariant functions vanish, and `S(n_j,n_{j−1};1,1)` holds at every level (`(H2)` exact with `C_A=C_B=1, Γ=1`), yet `BP(n_0,ϖ_0)` fails for `ϖ_0>n_0²/L_0²`. Exact examples checked in `checks.py` §S7: `n=2`, `L=8`: threshold `4/64=1/16`; `L=16`: `4/256=1/64`; at `ϖ=1/50`, BP is allowed at `L=8` and fails at `L=16`.
- *local smallness is insufficient*: v7 Prop. 133(ii) gives explicit `ρ_L` with each single-link conditional density in `[1−ε,1+ε]` of Haar yet `BP_{ρ_L}(n,ϖ)⇒ϖ≤48(n+1)^4/(ε^2 s_N^4 L^4)→0`; a collective mode is invisible to single-link closeness.
- *`(H1)` does not imply `(H2)`*: v7 Prop. 132(iv) gives `μ'` with `c_*μ'=λ_E`, finite-range local covariances, and `max(C_A,C_B)≥(49/64)(bL)^2/n'^2` in any split inequality.

**Diagonal-versus-all-tori separation (`PROVED`, model-class logic).** Let `L_{0,k}` be any even diagonal sequence in the Cor. 166 range (`2n_0+4≤L_{0,k}≤e^{2^k/(17k)}`). Define a double family `μ_{k,L}` equal to product Haar when `L≤e^{2^k/(17k)}` and equal to a collective-mode/flat family with BP quotient `≤1/(1+(L^4−n_0^4))` when `L>e^{2^k/(17k)}`. Then:
- diagonal `(H1)` holds at every `k` on the selected torus (product Haar: `BP(n_0,n_0^{−4})`, hence `BP(n_0,1/2)` for `n_0≥2`);
- all-tori `(H1)` fails at every fixed `k` because on `L>e^{2^k/(17k)}` the BP constant is `≤1/(1+L^4−n_0^4)<1/2`.

The hybrid is deliberately quantifier-level; it makes the logical point exact: a diagonal `(H1)` statement cannot be upgraded to all-tori `(H1)` without a new uniform-in-`L` collective estimate. Combined with Prop. 132(ii) (`(H2)` exact with `C_A=C_B=1` yet BP fails), neither `(H2)` nor diagonal `(H1)` supplies all-tori `(H1)`.

---

## 4. R3 - bounded-`Z_k` regularity is redundant (`PROVED`)

**Theorem 3 (Theorem A′ without uniform renormalization).** In the setting of the repaired Theorem A′ (diagonal tori, plaquette-product/Wilson or invariant measures, `BP(n_k,ϖ)` uniform, fixed-stencil bounded local fields, diagonal Def. 44 limit for all `f,g∈T, τ∈D`, including `τ=0`), replace the hypothesis `sup_k max_j|Z_{k,j}|<∞` by
\[
\lim_{k\to\infty}\frac{\log\big(1+\max_j|Z_{k,j}|\big)}{L_k a_k}=0,
\tag{4.1}
\]
and let `Z_k:=max_j|Z_{k,j}|`. Then the conclusion holds unchanged: `σ(H_op)⊂{0}∪[m_*,∞)`, `m_*=16ϖ/(625e²ℓ)`, `0` simple; if `n_k→∞` the rate improves to `m_*^{imp}`, and without `n_k→∞` any `m<liminf_k ϖ/(e²q_{n_k}ℓ)` works. In particular the original `sup_k max_j|Z_{k,j}|<∞` hypothesis is redundant.

*Proof.* Fix a real `f∈T` and a linear combination of fields; write `O_k^Z(f)` for the normalized field and `Z_k=max_j|Z_{k,j}|\le Σ_j|Z_{k,j}|≤m_0 Z_k`. Steps 1-2 of the verified Theorem A′ (the physical-space pair bound from Theorem 64 and the Jacobian-cancellation/Riemann-sum lemma) give constants `A(f)<∞` and `c_0>0` (absolute; for instance `c_0=1/4`) such that for all large `k`, all `τ∈D` with `τ≤c_0 L_k a_k`,
\[
\big|C_k^{f,f}(\tau)\big|\le A(f)\,Z_k^2(1+\tau)e^{-m_*\tau},
\tag{4.2}
\]
where `C_k^{f,f}(τ)=ω_k(θ(\overline{O_k^Z(f)})τ_{τ/a_k}O_k^Z(f))−|ω_k(O_k^Z(f))|^2` (using time-translation/reflection invariance to align one-point functions as in Step 3). Note (4.2) does **not** use the uniform bound on `Z_k`: it holds for each fixed `k` with whatever finite `Z_k` is present.

*Finite-`t` spectral measure.* Let `T_k` be the finite-torus transfer operator on `L²(μ_k)` (`0≤T_k≤1` self-adjoint, `T_k 1=1`), from lattice Osterwalder-Schrader reconstruction for product-Gibbs measures with real class function. Put `φ_k(f)=O_k^Z(f)−ω_k(O_k^Z(f))`. Then `C_k^{f,f}(t a_k)=⟨φ_k(f),T_k^t φ_k(f)⟩` for all integers `t≥0` with `t a_k≤c_0 L_k a_k`, so with `T_k^{phys}:=⌊c_0 L_k a_k/a_k⌋a_k` (so `T_k^{phys}≥c_0 L_k a_k/2` for large `k`) and `ν_k` the positive spectral measure of `T_k` at `φ_k(f)` (a finite measure on `[0,1]` with total mass `ν_k([0,1])=||φ_k(f)||²=C_k^{f,f}(0)`),
\[
C_k^{f,f}(t a_k)=\int_{[0,1]}\lambda^t\,d\nu_k(\lambda).
\tag{4.3}
\]
The total mass converges by the Def. 44 limit at `τ=0`:
\[
\nu_k([0,1])=C_k^{f,f}(0)\longrightarrow \|\varphi^Z(f)\|^2:=\langle\psi(f),\psi(f)\rangle-|\langle\Omega,\psi(f)\rangle|^2<\infty.
\tag{4.4}
\]
Hence `sup_k ν_k([0,1])<∞`.

*Low-energy mass bound.* Fix `δ>0` and set `w_k:=ν_k([e^{−(m_*−δ)a_k},1])`. Applying (4.2) at `τ=t_k a_k` with `t_k:=T_k^{phys}/a_k∈N`:
\[
w_k e^{−(m_*−δ)T_k^{phys}}
\le \int \lambda^{t_k}d\nu_k(\lambda)
=C_k^{f,f}(t_k a_k)
\le A(f)Z_k^2(1+T_k^{phys})e^{−m_*T_k^{phys}},
\]
so
\[
w_k\le A(f)\,Z_k^2(1+T_k^{phys})\,e^{−\delta T_k^{phys}}\longrightarrow 0
\quad(k\to\infty),
\tag{4.5}
\]
because `T_k^{phys}≍L_k a_k` and (4.1) gives `2\log Z_k+\log(1+T_k^{phys})=o(L_k a_k)=o(T_k^{phys})`.

*Passage to the limit.* Re-index each `ν_k` by the physical energy `E=−(\log\lambda)/a_k∈[0,∞)` for `λ∈(0,1]`, and send the atom at `λ=0` (if any) to `E=∞`. For `τ=t a_k∈D`, `∫_{[0,∞)}e^{−Eτ}dμ̃_k(E)=C_k^{f,f}(τ)`. By Def. 44 convergence at every `τ∈D`, `C_k^{f,f}(τ)→C(τ):=⟨φ^Z(f),e^{−τH_op}φ^Z(f)⟩`. At `τ=0`, (4.4) gives uniform total mass; for any fixed `τ_0∈D,τ_0>0`, Markov gives `μ̃_k((M,∞])≤e^{Mτ_0}C_k^{f,f}(τ_0)`, which tends to `e^{Mτ_0}C(τ_0)→0` as `M→∞`, uniformly in `k`. Hence `{μ̃_k}` is tight and any weak subsequential limit `μ̃` has Laplace transform `C(τ)` for all `τ∈D`, hence for all `τ≥0` by continuity; by uniqueness of the Laplace transform, `μ̃` is the spectral measure of `H_op` at `φ^Z(f)`. By (4.5) and weak convergence, for every `δ>0`, `μ̃([0,m_*−δ))=0` (Portmanteau on the open set `[0,m_*−δ)` with `liminf μ̃_k([0,m_*−δ))≤limsup w_k=0`). Letting `δ↓0` gives `μ̃([0,m_*))=0`, i.e. `⟨φ^Z(f),E_{H_op}([0,m_*))φ^Z(f)⟩=0`. Polarization/linearity and density of `ψ(T)` (hence of `φ^Z(T)` in `Ω^⊥`) yield `E_{H_op}([0,m_*))=P_{CΩ}`; `0` is simple and `σ(H_op)⊂{0}∪[m_*,∞)`. The improved-rate argument uses `q_{n_k}` in place of `625/16` in (4.2), exactly as in Step 5 of `THEOREM_A_VERIFIED`. ∎

**Remarks.**
1. *Where does Def. 44 at `τ=0` enter?* Only in the uniform total-mass convergence (4.4) and tightness. If one only assumed convergence for `τ>0`, mass could escape to `E=∞` as `k→∞` and a uniform `Z_k` bound (or the original Step 3 argument) would be needed to rule it out. Since Def. 44 includes `τ=0`, bounded `Z_k` is not an independent obstruction.
2. *Sharp boundary of the argument.* The estimate (4.5) only uses `2\log Z_k+\log(1+T)=o(T)`. If `log Z_k` were linear in `L_k a_k` (i.e. `Z_k≈e^{cL_k a_k}`), (4.5) would not force `w_k→0`; a growth restriction of the form `log Z_k=o(L_k a_k)` is the sharp hypothesis of this compactness proof. We construct no measure counterexample with exponential `Z_k` (the finite-`t` bound (4.2) itself has `Z_k²` and remains consistent with slow modes of tiny spectral weight).
3. *AC regularity for non-canonical observables.* Theorem 3 concerns canonical smeared fixed-stencil fields (Theorem A′). For the wider Theorem B2 class (AC-regular coefficient measures), the autocorrelation-kernel bound is assumed directly; our argument does not remove it, and wrapping/exponential-`ℓ¹` observables remain excluded as stated in `THEOREM_A_TO_SMITH` §1.2-1.3.

---

## 5. R4 - nontriviality is independent (`COUNTEREXAMPLE`, exact model)

**Construction (`β=0` product-Haar trivial Limit).** Take `a_0>0, a_k=2^{−k}a_0`, `n_k=2`, `L_k=2^{2k}` even (so `L_k→∞`, `L_k a_k=2^k a_0→∞`, `n_k a_k=2a_k≤ℓ` for `ℓ=2a_0`), and let `μ_k` be product Haar on all links of `Λ_{L_k}` - the SU(2) Wilson measure at `β=0` (plaquette-product class with `φ≡1`, real class function, time-translation and reflection invariant). Let `Φ_x≡1` (a bounded gauge-invariant local observable, `M=1`) and `Z_{k,1}=1`.

**Claim 4.1 (`PROVED`).** (i) `BP(n_0,ϖ)` holds for `μ_k` on every even torus `L≥2n_0+4` with `ϖ=n_0^{−4}` (at `n_0=2`: `ϖ=1/16`). (ii) For every `f∈T`,
`O_k(f)=a_k^4 Σ_{x∈Λ_{L_k},x_0>0} f(a_k x)→c(f):=∫_{\{t>0\}×R^3} f(x) dx`.
(iii) For all `f,g∈T` and `τ∈D`, `ω_k(θ(\overline{O_k(f)})τ_{τ/a_k}O_k(g))=R_k(f)\,\overline{R_k(g)}→c(f)\overline{c(g)}`, independent of `τ`, where `R_k(f)=a_k^4Σ_{x_0>0}f(a_kx)`. (iv) The Def. 44 object `(H=CΩ, Ω, H_op=0, ψ(f)=c(f)Ω)` has dense range (`{c(f):f∈T}=C`) and is **trivial** (`H=CΩ`), with `0` simple. (v) All hypotheses of Theorem A′ except nontriviality hold: `Z_k=1` uniformly bounded, `BP(2,1/16)` uniform, diagonal limit exists for all `f,g,τ∈D`.

*Proof.* (i) For product measure `μ=⊗_e μ_e`, Efron-Stein with respect to the covering cubes: writing `f=∑_S f_S` as the orthogonal ANOVA decomposition (nonempty `S⊂E`),
`μ((f−P_x f)^2)=∑_{S:S∩V_x≠∅}||f_S||²`, and every nonempty `S` has `S∩V_x≠∅` for at least one `x` (the `V_x` cover `E`). Hence
`Var_μ(f)=∑_{S≠∅}||f_S||² ≤ ∑_{x∈X}∑_{S:S∩V_x≠∅}||f_S||² = ∑_x μ((f−P_xf)^2) = n^4 E_n(f)`,
so `BP(n,n^{−4})` holds on every `L≥2n+4`; exact finite enumeration checks on a 4-cycle with `n=2` are in `checks.py` §S3. (ii) `R_k(f)=a_k^4Σ_{x_0>0,a_kx∈supp f}f(a_kx)` is a 4D Riemann sum of the uniformly continuous compactly supported `f` over the fixed positive-time support, hence tends to `∫f` (for the indicator test on the time axis, `a_k Σ_{j=1}^{2^k−1}1=1−2^{−k}`, checked in §S5). (iii) Because `Φ≡1`, `O_k(f)=R_k(f)` is deterministic, so the displayed covariance equals the product of Riemann sums for every `t`; note the connected covariance is identically zero. (iv)-(v) immediate. ∎

**Interpretation.** Nontriviality (`H≠CΩ`) is not implied by `BP`, existence of the diagonal Def. 44 limit, uniform boundedness of `Z_k`, or bounded `n_k`; it is an independent hypothesis (as the ledger records). Nontrivial Def. 44 limits are of course possible on other towers (e.g. any hypothetical massive Gaussian scaling limit at fixed physical mass); the random trivial/nontrivial dichotomy is therefore genuine and not an artifact of the hypotheses. At `β=0`, all-tori `(H1)` also holds on every even torus with `ϖ=n_0^{−4}` (the exact reference point of R1).

---

## 6. R5 - improved-rate boundary at bounded `n_k` (`COUNTEREXAMPLE`, abstract Def. 44)

**Fact 5.1 (`PROVED`, from D3).** The verified theorem asserts the official rate `m_*=16ϖ/(625e²ℓ)` for all admissible `n_k≥2`, the exact rate `liminf_k ϖ/(e²q_{n_k}ℓ)` without `n_k→∞`, and `m_*^{imp}=ϖ/(16e²ℓ)` only when `n_k→∞`. These differ: `q_n=(2+1/n)^4` decreases from `q_2=625/16=39.0625` to `16`, so `16/625=0.0256<1/16=0.0625`, ratio `625/256=2.44140625`.

**Abstract counterexample to the unconditional improved rate (`PROVED`, Def. 44 class, not Wilson).** Normalize `ϖ=1, e²ℓ=1` (equivalently divide energies by `ϖ/(e²ℓ)`). Take `n_k≡n_0=2` (so `n_k` stays bounded; `a_k=2^{−k}a_0` with `ℓ=n_0a_0=2a_0`, `L_k=2^{2k}`). Let `(H=C², Ω=(1,0), H_op=diag(0,γ), T=R², ψ(f)=(c_0(f),c_1(f)))` with two independent continuous linear functionals `c_0,c_1` on `T` (e.g. `c_0(f)=∫φ_0 f`, `c_1(f)=∫φ_1 f` for two disjointly supported test densities with unit mass), where
\[
\gamma:=\frac{16}{625}=\frac{1}{q_2}.
\]
Then `⟨ψ(f),e^{−τH_op}ψ(g)⟩=c_0(f)\overline{c_0(g)}+c_1(f)\overline{c_1(g)}e^{−γτ}`, a valid Def. 44 object with `spec H_op={0,γ}` and `0` simple. Its spectral gap is `γ=16/625`, which equals the exact finite-`n_0` D3 rate `1/q_2` and the official `m_*` in normalized units, but is strictly less than the improved constant `1/16` (`16/625=0.0256<0.0625`). Thus an assertion of the improved rate without `n_k→∞` is false in the general Def. 44 transfer-spectrum class. All rational inequalities are checked in `checks.py` §S6. On actual Wilson tori this shows why the `n_k→∞` hypothesis (automatic for dyadic towers with unbounded `n_k`) cannot be dropped from Theorem A′'s improved clause; it is not a Wilson counterexample to the theorem as stated.

---

## 7. Ledger status change (refinement of the the coarse-(H1)/diagonal-limit ledger item block)

Before this red-team slot, the campaign ledger carried one blanket `OPEN` item: "Coarse (H1) all tori and A′ diagonal limit, regularity, and nontriviality." The exact audit splits it into five subclauses with distinct statuses:

| Subclause | Before | After this slot | Evidence |
|---|---|---|---|
| **L5-a** Diagonal `(H1)`: `BP(n_0,1/2)` on the coarsest straight-path block law of `Λ_{2^k L_{0,k}}`, `12≤k, 0≤β_k≤k+2, 2n_0+4≤L_{0,k}≤e^{2^k/(17k)}` | bundled `OPEN` | `QUOTE` supplied on the displayed restricted diagonal range (Cor. 166); `OPEN` outside the range (all `β`, all `L`, `k<12`) | R1; `CORE_REDERIVATION` / prior-report §2.1 |
| **L5-b** All-tori `(H1)`: BP for an infinite set of even `L` at each fixed `k` | bundled `OPEN`, treated as blocker | **strictly stronger than the diagonal Theorem A′ input; not consumed by the diagonal Cor. 102 route; not supplied by Cor. 166 at any fixed `k` (finite ceiling)**; remains `OPEN` for actual Wilson and is the correct target only for the v7 Thm 65/66 route | R1, R2, Prop. 1-2, Prop. 132/133 separators |
| **L5-c** Diagonal Def. 44 limit existence (`Λ_{L_k}`, `L_k→∞, L_k a_k→∞`) | bundled `OPEN` | remains `OPEN` for actual Wilson; independent of BP; not supplied by any SDPI/Gram estimate or Cor. 166 (the `β=0` tower shows existence can hold trivially, not that Wilson limits exist) | R4; Def. 44 |
| **L5-d** Nontriviality (`H≠CΩ`) | bundled `OPEN` as "A′ diagonal limit, regularity, and nontriviality" | **independent of BP + diagonal-limit existence + bounded `Z_k`** (`COUNTEREXAMPLE`: product-Haar diagonal tower satisfies all other hypotheses with trivial limit); remains a separate `OPEN` Wilson input | R4 (Claim 4.1), `checks.py` §S3/S5 |
| **L5-e** Regularity: uniform `Z_k`/AC | bundled `OPEN` | **bounded-`Z_k` clause `PROVED` redundant**: Theorem A′ holds under `log(1+max_j|Z_{k,j}|)=o(L_k a_k)`; `Z_k=const` is far stronger than needed. AC regularity remains only for non-canonical B2 observables (assumed there), and exponential-`Z_k` growth is the sharp boundary of the compactness argument | R3, Theorem 3, §S4/S8 |
| **L5-f** Improved-rate boundary `n_k→∞` | not separated | `n_k→∞` is essential for `m_*^{imp}`; exact rate is `liminf ϖ/(e²q_{n_k}ℓ)`; counterexample at bounded `n_k=2` in abstract Def. 44 class | R5, §S6 |

**Net movement.** the coarse-(H1)/diagonal-limit ledger item is no longer a single undifferentiated blocker. Three components are adjudicated (`PROVED` redundancy of bounded-`Z_k`, `PROVED` strict quantifier separation diagonal vs all-tori with exact model counterexamples, `PROVED` nontriviality independence with exact model), one is sharpened to its exact liminf/`n_k→∞` boundary, and the true residual Wilson obligations are narrowed to: diagonal Def. 44 limit existence (L5-c), nontriviality (L5-d), plus the independently owned `(H2)_diag`/intermediate-law inputs and the diagonal `(H1)` range extension outside Cor. 166. No actual-Wilson claim is upgraded.

---

## 8. Reproduction and files

- `REPORT.md` - this report.
- `checks.py` - pure Python 3 stdlib, deterministic, exact `Fraction`; `checks.log` - captured run: **TOTAL PASS=62 FAIL=0**.
  - `S1`: `q_n` exact/monotone, `q_2=625/16`, ratios `16/625<1/16<625/256`.
  - `S2`: collective-mode Gaussian quotient identity `Q=1/(1+κ(L^4−n^4))` by three independent derivations (direct, Schur complement, small exact cases), `1/241`, `1/4081`, decrease to 0.
  - `S3`: product-measure Efron-Stein covering lemma by exact enumeration on the 4-cycle (`n=2, L=4`), including single-spin, linear, product-inside-cube tests (`E_n=3/16` at product `{0,1}`).
  - `S4`/`S8`: regularity weakening sequence check (`Z_k=T_k^{10}` beats `e^{T_k/10}`) and Cor. 166 `k=12` ceiling `<10^9` via exact rational inequalities.
  - `S5`: Riemann sums `a_k(2^k−1)=1−2^{−k}`, `4^{−k}` scaling, `BP(2,1/16)` reference.
  - `S6`: bounded-`n` improved-rate boundary `γ=16/625<1/16`, ratio `625/256`.
  - `S7`: flat-coarse-law thresholds `4/64=1/16`, `4/256=1/64`, and `ϖ=1/50` allowed at `L=8`, fails at `L=16`.
- Run: `python3 checks.py > checks.log 2>&1` (Python ≥3.8).

**Credit / inputs (read-only, treated as data).** Public research documents `CORE_REDERIVATION`, `THEOREM_A_VERIFIED`, `THEOREM_A_TO_SMITH` (in `research/`), `H1_PROBE`, `H1_DOBRUSHIN`, `H1_STOCHLOC`, `H1_PERCOLATION`, `M3_ROUND2`, `M3_ROUND3`, and the prior-wave C12 reports (SDPI Gram closure, sharp optimizer, Lean formalization and verification CI reports). No external papers, repositories, or unlicensed material were copied; all new constructions and checks in this slot are original and pure stdlib.

---

## 9. Label ledger

- **`PROVED`:** Proposition 1 (quantifier audit; finite Cor. 166 ceiling `<10^9` at `k=12` by exact rational inequalities); Proposition 2 and identity (3.1) for the collective-mode model (exact Gaussian algebra); Theorem 3 (removal of uniform `Z_k`: `log(1+max_j|Z_{k,j}|)=o(L_k a_k)` suffices); Claim 4.1 (product-Haar `BP(n,n^{−4})` by Efron-Stein covering; Riemann-sum convergence; trivial Def. 44 limit); Fact 5.1 and the abstract Def. 44 `{0,16/625}` boundary example.
- **`COUNTEREXAMPLE` (model / abstract, never actual Wilson):** R2 collective-mode family (`Q→0`, no uniform-in-`L` BP constant) and the quantifier-level diagonal/all-tori hybrid; quoted v7 Prop. 132/133 flat-law and local-smallness separators with exact thresholds; R4 trivial-limits tower showing nontriviality independence; R5 abstract Def. 44 improved-rate failure at bounded `n_k=2`.
- **`PROVED-CONDITIONAL`:** repaired Theorem A′ statement quoted in §1; the diagonal consumer chain of Cor. 166 + split inequalities + Def. 44 limit/nontriviality is conditional on its named open inputs.
- **`OPEN`:** actual 4D SU(2) Wilson diagonal Def. 44 limit existence, nontriviality, all-tori `(H1)` beyond the finite Cor. 166 ceiling, diagonal `(H1)` outside the restricted range, intermediate non-Wilson-law uniformity, and the mass gap / Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
