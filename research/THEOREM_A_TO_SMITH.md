# THEOREM_A_TO_SMITH - Applying repaired Theorem A / B2 / B2(AC) to the Smith and One Cube chains

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Repaired Theorem A′ / B / B2 / B2(AC) is a conditional consumer theorem.** `PROVED-CONDITIONAL`: it converts diagonal finite-torus `BP(n_k,ϖ)` (or corrected `BP_loc(n_k,ϖ)`) plus a Def.-44 diagonal limit and a bounded/AC coefficient condition into a continuum spectral gap. It does **not** prove diagonal `BP`, `BP_loc`, `(H2)`, or Smith's `E`, and it does not prove an operator-level finite-torus transfer gap `(M3-op)`.
2. **One Cube diagonal chain.** `QUOTE` Cor. 166 supplies the coarsest-scale `(H1)`: `BP(n_0,1/2)` for the SU(2) straight-path block-variable law on coarse tori `2n_0+4 ≤ L_{0,k} ≤ e^{2^k/(17k)}`, `0≤β_k≤k+2`. `PROVED-CONDITIONAL`: assuming `(H2)` on the same diagonal dyadic tower with uniform `C_A` and product `Γ`, Cor. 102 gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`; repaired Theorem A′ / B2 then gives the gap for canonical smeared / AC-regular observables with
   \[
   m_*=\frac{16\min(1/2,1/C_A)}{625e^2\Gamma\ell}
   \quad\text{and, since } n_k\to\infty,\quad
   m_*^{\rm imp}=\frac{\min(1/2,1/C_A)}{16e^2\Gamma\ell}.
   \]
   Thus the **exact remaining analytic hypothesis on this route is `(H2)` on the diagonal tori** (plus the separate Def.-44 existence/nontriviality input and the observable-regularity/renormalization input). Diagonal `BP` is the hypothesis *consumed* by Theorem A; `(H2)` is the missing statement that would produce it via the One Cube bootstrap.
3. **Smith chain.** `QUOTE` / `PROVED` in Smith (re-checked in `SMITH_AUDIT` §4.1 and `E_ROUTES` §1.1): Smith's estimate
   \[
   (E_{\rm Smith})\qquad \exists\,\ell_0\in2M_{\rm B}\mathbb N,\ \exists K,\quad
   D_N(h;\ell_0):=16\log Z_N(\ell_0)-\log Z_N(2\ell_0)\le \frac{2}{137}
   \quad\forall N\ge K
   \]
   plus dyadic sides `ℓ_N=2^{j_N}ℓ_0`, `N2^{-j_N}→0`, already gives, by Smith's own deterministic chain (Lemma 10.75 ⇒ Prop. 10.76 ⇒ Hypothesis 10.16 ⇒ Theorem 10.18), `ker H=CΩ`, `spec H ⊂ {0}∪[m_{ℓ_0},∞)` with `m_{ℓ_0}=ℓ_0^{-1}\log(1/q)`, `q=C_*\sup_{N\ge K}D_N≤3416/3425`, and `m_{ℓ_0}≥ℓ_0^{-1}\log(3425/3416)=0.0026312…/ℓ_0`. **Theorem A/B2 is not needed for this direct `E`-proof**, and neither diagonal `BP` nor `(H2)` enters Smith's route.
4. **Smith's construction does not provide its own remaining input `E`, nor `(H2)`, nor diagonal `BP`.** `QUOTE` Smith Remark 10.77: “This paper does not prove it.” The strong-coupling seed of Remark 10.78 is stated without proof, unused, for a different model and in the wrong coupling regime (`E_ROUTES` §3); the alternative terminal routes `(T)`, `(CL)`, `(D^ga)`, `(EF)` are unproved and in several cases proved to fail at the terminal weak-coupling law (Remarks 10.57, 10.62, 10.63). Smith gives only the deterministic reduction `E ⇒ gap` (plus a conditional existence half, not the mass-gap half; no Lean formalization of Section 10/Theorem 1.2).
5. **No unconditional continuum mass gap for the actual SU(2) Wilson measure follows.** All named inputs - Smith's `E`, One Cube's diagonal `(H2)`, diagonal `BP`/`BP_loc`, and the existence/nontriviality/OS package `(E)_{v7}` - remain unproved for the actual weak-coupling SU(2) Wilson tuning. `E_Smith` and `(H2)` are distinct sufficient inputs; no implication in either direction is proved in the corpus.

---

## 1. What repaired Theorem A / B2 / B2(AC) assumes and concludes

### 1.1 Theorem A′ (repaired) - `QUOTE` from `THEOREM_A_VERIFIED.md` §§1-3

Let `a_k=2^{-k}a_0`, `n_k≥2`, `ℓ>0` with `n_k a_k≤ℓ`, `L_k` even with `L_k→∞`, `L_k a_k→∞`. Let `μ_k` be probability measures on `Λ_{L_k}` in the finite-volume plaquette-product class with real class functions `φ_k(g^{-1})=φ_k(g)` (in particular the Wilson measures at `β_k≥0`); or, more generally, time-translation and time-reflection invariant measures satisfying `BP(n_k,ϖ)` and the local covariance bound of Theorem 64. Let `Φ^{(1)},…,Φ^{(m)}` be bounded gauge-invariant fixed-stencil local observables, `||Φ^{(j)}||_∞≤M`, and
\[
O_{k,j}(f)=Z_{k,j}\sum_{x\in\Lambda_{L_k},\,x_0>0}a_k^4 f(a_k x)\,\Phi^{(j)}_x,
\]
with finitely many linear combinations and `\sup_k\max_j|Z_{k,j}|<∞`. If for `f,g\in T=C_c^\infty(\{t>0\}\times\mathbb R^3)` and all dyadic `τ∈a_0\mathbb Z[1/2]_{\ge0}` the finite-torus two-point functions converge to a Def.-44 object `(H,Ω,H,ψ)` with `ψ(T)` dense, then
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_*=\frac{16\varpi}{625e^2\ell},
\]
and `0` is a simple eigenvalue; if `H≠\mathbb CΩ`, the mass gap is at least `m_*`. If `n_k→∞`, the rate improves to
\[
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell};
\]
without `n_k→∞`, any `m<\liminf_k\varpi/(e^2q_{n_k}\ell)` works, with `q_n=(2+1/n)^4`. The same proof works under `BP_loc(n_k,ϖ)` for `SU(N)` using the corrected Theorem 84(ii) (both local fields), since both `\vartheta(\overline{\Phi_x})` and `\tau_t\Phi_y` are local for large `L_k`. `PROVED` after repairs D1-D9 in `THEOREM_A_VERIFIED.md`; for Wilson torus measures D1 (plaquette-product class) and D2 (time-translation/reflection invariance) hold automatically.

### 1.2 Theorem B2 / B2(AC) - `QUOTE` from `M3_ROUND3.md` §3.1 and `M3_ROUND2.md` §3.1

For `O_k(f)=\sum_{j,x}c^{(j)}_{k,x}\Phi^{(j)}_x`, define the coefficient measure `ν_{k,f}=\sum_{j,x}|c^{(j)}_{k,x}|\delta_{a_k x}` and the pair kernel
\[
K(\Delta)=C_5(1+|\Delta|_\infty)e^{-m_*|\Delta|_\infty}.
\]
**AC (uniform autocorrelation-kernel bound):** for each test function `f` in a spanning set `T_0`, there is `C_f<∞` such that for all large `k` and all `τ≥0`,
\[
\int\!\!\int K(a_k(x-y)-\tau e_0)\,d\nu_{k,f}(x)\,d\nu_{k,f}(y)
\le C_f(1+\tau)^N e^{-m_*\tau}.
\]
**Theorem B2 (`PROVED-CONDITIONAL` on diagonal `BP` and existence of the diagonal limit):** every diagonal continuum limit built from these observables satisfies `σ(H)⊂{0}∪[m_*,∞)`, `0` simple; if nontrivial, gap `≥m_*`.

`QUOTE` coverage: Theorem B (uniform atomic local representability, `C_f<∞` and compact support) is the special case; B2 also covers finite sums, lattice derivatives after summation by parts (coefficients remain bounded in total variation), and spread-out smeared coefficients with uniformly bounded mass and small fixed-time overlap (e.g. uniform Riemann sums over a growing physical region). `QUOTE` exclusions: wrapping loops, coefficient `ℓ^1` norms growing exponentially with `k` (e.g. products over `~a_k^{-4}` plaquettes), and `Z_k→∞` scaling unless the actual coefficient kernel decays faster.

### 1.3 What Theorem A/B2 does **not** supply - `PROVED` (scope statement)

- It does **not** prove `BP(n_k,ϖ)`, `BP_loc(n_k,ϖ)`, `BP^0(n_k,ϖ)`, `(H2)`, or Smith's `E`.
- It does **not** imply existence of the Def.-44 diagonal limit or nontriviality (`H≠\mathbb CΩ`); both are explicit hypotheses.
- It does **not** prove a finite-torus operator-level transfer gap `(M3-op)` and does not control slow transfer modes outside the cyclic subspaces generated by the measured fields (Footnote 22 of v7; `M3_PROBE` §4.1 gives a `COUNTEREXAMPLE` to the naive converse in a finite-dimensional growing Hilbert space).
- It does **not** cover arbitrary Def.-44 observables, wrapping observables, exponential atomic-norm products, or unbounded `Z_k` without extra hypotheses.

---

## 2. One Cube diagonal chain: Theorem A/B2 reduces the gap to `(H2)`

### 2.1 The chain - `QUOTE` + `PROVED-CONDITIONAL`

**Step 1 (`QUOTE` v7 Cor. 166, recorded in `M3_PROBE` §1.1).** Let `k≥12`, `b=2^k`, `0≤β_k≤k+2`, `n_0≥2`, and let `L_{0,k}` be even with
\[
2n_0+4\le L_{0,k}\le e^{2^k/(17k)}.
\]
Then the law `μ^{(0)}_{k,L_{0,k}}` of the straight-path block variables of the SU(2) Wilson measure of `Λ_{2^k L_{0,k}}` at `β_k` satisfies `BP(n_0,1/2)`.

**Step 2 (`QUOTE` Definition 99 / Cor. 102, `CORE_REDERIVATION` §1.8).** For `1≤j≤k`, let `S(n_j,n_{j-1};C_{A,j},C_{B,j})` be the split inequality
\[
\frac{\mu^{(j)}(\operatorname{Var}(f\mid c_j))}{C_{A,j}}
+\frac{E^{c_j}_{n_{j-1}}(F_f)}{C_{B,j}}
\le E^{(j)}_{n_j}(f)
\qquad\text{for every real }f\in\mathcal A^{(j)},
\]
where `n_j=2^j n_0` and `F_f` is the coarse function satisfying `E[f\mid c_j]=F_f\circ c_j`. If `(H2)` holds with `C_{A,j}≤C_A` and `∏_{i=j}^k C_{B,i}≤Γ` (`Γ≥1`), then Theorem 101/Cor. 102 gives
\[
BP(n_k,\varpi)\quad\text{on }\mu_{k,L_k}=\mu^{(k)}_{k,L_k},\qquad
\varpi=\frac{\min(1/2,1/C_A)}{\Gamma},\qquad L_k=2^kL_{0,k}.
\]

**Step 3 (assembly, `PROVED-CONDITIONAL`).** Choose `a_k=2^{-k}a_0`, `ℓ=n_0a_0`, so `n_k a_k=ℓ`, `L_k a_k=L_{0,k}a_0→∞`, `n_k→∞`. The fine measure `μ_k=μ_{k,L_k}` is a Wilson torus measure, so repaired Theorem A′ applies with its D1/D2 repairs automatic. If the canonical smeared fields (or AC-regular observables) satisfy the required uniform renormalization (or AC bound) and the diagonal Def.-44 limit exists, then
\[
\sigma(H)\subset\{0\}\cup[m_*,\infty),\qquad
m_*=\frac{16\varpi}{625e^2\ell}
=\frac{16\min(1/2,1/C_A)}{625e^2\Gamma\ell},
\]
and, because `n_k→∞`, the improved rate is
\[
m_*^{\rm imp}=\frac{\varpi}{16e^2\ell}
=\frac{\min(1/2,1/C_A)}{16e^2\Gamma\ell}
=\frac{625}{256}\,m_*
\quad(625/256=2.44140625).
\]
`0` is simple; if `H≠\mathbb CΩ`, the mass gap is at least the stated rate. Theorem B2 extends the conclusion from canonical smeared fields to AC-regular observables under the same hypotheses; it adds no new analytic input.

### 2.2 Exact remaining hypothesis on this chain

**`(H2)_diag` (missing analytic input; `CONJECTURE`, no proof in corpus).** There exist constants `C_A<∞`, `Γ≥1` such that for all `k≥12`, all `0≤β_k≤k+2`, all even `L_{0,k}` with `2n_0+4≤L_{0,k}≤e^{2^k/(17k)}` and `L_{0,k}→∞`, the dyadic straight-path block-spin tower `(μ^{(j)}_{k,L_k},c_j)_{j=1}^k` at `L_k=2^kL_{0,k}` satisfies `S(n_j,n_{j-1};C_{A,j},C_{B,j})` for every `1≤j≤k` with `C_{A,j}≤C_A` and `∏_{i=j}^kC_{B,i}≤Γ`.

Thus:
- `(H1)` on the coarse scale is already supplied by Cor. 166 along the diagonal range; the all-tori infinite-set `(H1)` quantifier of v7 Theorem 66 is avoided because repaired Theorem A′ works directly on the diagonal finite tori (one torus per `k`), not through a separate infinite-volume torus-limit state at fixed `k`.
- The **only missing analytic input** in the block bootstrap is `(H2)_diag`, including the intermediate non-Wilson block laws `μ^{(j)}` (`1≤j<k`) and uniform control of the product `Γ`. This is the weak-coupling split-inequality problem; Cor. 166 gives no information on it. Known `(H2)` proofs cover only the top step at strong coupling (v7 Thm. 120) or product Haar; weak-coupling percolation/Dobrushin arguments fail (`H2_PERCOLATION`; `E_ROUTES` §1.2-1.3; Remarks 10.57, 10.62, 10.63 are for Smith's RG block law, not a proof about the straight-path tower, but show the same weakness of single-scale contraction).
- **Separate inputs:** existence of the Def.-44 diagonal limit and its nontriviality (`(E)_{v7}`-type input in the sense of `CORE_REDERIVATION` §3.3 and v7 Prop. 192; a diagonal limit can be trivial), plus the observable regularity condition (uniformly bounded `Z_k` for Theorem A′, or AC for Theorem B2). These are not consequences of `(H2)_diag`.

### 2.3 Compatibility of the Cor. 166 tuning with Smith's family - `PROOF SKETCH WITH GAPS`

Cor. 166 is stated for `b=2^k`, `0≤β_k≤k+2`. Smith has `a_N=L^{-N}` and `β_N(h)=h+c_GN\log L+O((\log N)^{21})` (`QUOTE`/`PROVED` in Smith audit; for SU(2) fundamental `c_G=11/(3π²)=0.371511`). Formally setting `k=N\log_2 L` gives `a_k=2^{-k}a_0=L^{-N}a_0` (take `a_0=1`), `L_k=ℓ_N/a_N=2^kℓ_N` so `L_{0,k}=ℓ_N=2^{j_N}ℓ_0`, and Smith's linear slope in `k` is `c_G\log 2=0.257512<1` (in the standard Wilson normalization; additional normalization factors and the constant `h/2` must be checked, the latter is eventually absorbed by `k+2`). For `j_N=N^2`, `ℓ_N=2^{N^2}ℓ_0` is far below `exp(2^k/(17k))=exp(L^N/(17N\log L))`. Under this matching, Cor. 166 would supply `(H1)` on Smith's dyadic box family and the One Cube/Theorem A route would reduce to `(H2)_diag` on that family. **Gaps:** normalization of `β_k` between v7 and Smith (fundamental SU(2) action normalization), exact coarse-graining geometry for Smith's period-`ℓ_N` torus, and the fact that Smith's existence path is itself conditional on Balaban and named bridge inputs; this paragraph is not a proof.

---

## 3. Smith chain: the direct `E`-proof does not need Theorem A/B2

### 3.1 Smith's deterministic reduction - `QUOTE`/`PROVED` in `SMITH_AUDIT` §3-§4.1 and `E_ROUTES` §1-§2

Let `D_N(h;S)=16\log Z_N(S)-\log Z_N(2S)` on the 4D periodic torus of side `S` at cutoff `a_N=L^{-N}` and exact-shooting coupling `β_N(h)`. Smith proves (and `SMITH_AUDIT` §4.1 re-checked) the following chain.

1. **Lemma 10.75 (`QUOTE`):** if `δ_0=D_N(h;ℓ_0)≤2/137`, with `C_*=1708/25` and `q_N=C_*δ_0≤3416/3425<1`, then for all `j≥0`
   \[
   \delta_{j+1}\le C_*\delta_j^2,\qquad
   0<\delta_j\le C_*^{-1}q_N^{2^j},
   \]
   and on the spatial torus `T^{(j)}` of side `2^jℓ_0`,
   \[
   \operatorname{gap}(H_{T^{(j)}})\ge \ell_0^{-1}\log(1/q_N)\ge \ell_0^{-1}\log(3425/3416)>0,
   \]
   with excited trace bound `ϑ(2^{j-1}ℓ_0/a_N)≤(50/1708)q^{2^{j-1}}` for `j≥1`.
2. **Proposition 10.76 (`QUOTE`):** under `(E_{\rm Smith})` for all `N≥K` and dyadic sides `ℓ_N=2^{j_N}ℓ_0` with `N2^{-j_N}→0` (e.g. `j_N=N^2`), the thermal condition `a_N^{-p}ϑ_N(⌊M_N/2⌋)→0` for all `p≥0` and the uniform gap condition hold; consequently Hypothesis 10.16 holds, `ker H=\mathbb CΩ`, and `Δ_⊥≥m_{ℓ_0}=ℓ_0^{-1}\log(1/q)` (`q=C_*\sup_{N≥K}D_N(h;ℓ_0)`).
3. **Theorem 10.18 (`QUOTE`):** Hypothesis 10.16 is equivalent to `Δ_⊥>0`, hence to `ker H=\mathbb CΩ` and `spec H⊂{0}∪[m,∞)` for every `0<m≤Δ_⊥`; Theorem 10.88 gives coordinate-direction clustering and the translate bound. `THEOREM_A_VERIFIED` is not invoked.
4. **Full Theorem 1.2:** the pure spectral statement on `H` and coordinate-direction clustering use only Hypothesis 10.16 plus the existence clauses (a),(b),(e),(f) of Theorem 1.1; Wightman/euclidean O(4) covariance and the stress tensor use `(I2)`/Section 9; `(I1)` is only for the OPE (`SMITH_AUDIT` §1.4, Remark 1.3).

### 3.2 Exact remaining hypothesis on Smith's chain

The only remaining *analytic* mass-gap input is `(E_{\rm Smith})` (or an equivalent/smaller sufficient statement):
- equivalently `D_∞(h;ℓ_0)<2/137` for some admissible `ℓ_0∈2M_{\rm B}\mathbb N`;
- quantitatively at one cutoff `K`: `D_K(h;ℓ_0)≤3/274` and `C_B(ℓ_0,h)e^{-dK}≤1/274` (`QUOTE` Remark 4.44 / Prop. 4.32(d));
- equivalently (`QUOTE` Lemma 10.80 / `E_ROUTES` §2.4 U3) a cutoff-uniform gap on the four transverse tori of one box plus a thermal trace bound at a shorter reference time on those tori;
- the weakest explicitly recorded sufficient analytic target is `S1` in `E_ROUTES` §4.2 (short-time trace bound; see §5.1 below).

`QUOTE` `SMITH_AUDIT` §3 and `E_ROUTES` Remark 10.81/10.83: `E_Smith` is not ill-posed but is the weak-coupling crossover/IR problem in a new coordinate: a box of a few string lengths must be frozen with conforming centre flux and zero-flux gap, uniformly in the cutoff. It is **not** diagonal `BP` and **not** `(H2)`.

### 3.3 Does Smith's construction provide `E`, diagonal `BP`, or `(H2)`? No.

- **`E_Smith`: not proved.** `QUOTE` Smith Remark 10.77: “This paper does not prove it.” `QUOTE` SMITH_AUDIT §0 and `E_ROUTES` §1.1: of the routes to Hypothesis 10.16, the consumers are proved, the inputs are not; the strong-coupling seed of Remark 10.78 is stated without proof, explicitly unused (“on which nothing in this paper depends”), in a different model (Remark 10.79 says no cutoff-scale inequality transfers), and at the wrong coupling regime (`β_N(h)≥½e^{20}` is weak bare coupling; strong coupling is small `β` / large Hamiltonian `g_0`); no analytic continuation carries it across the crossover (`E_ROUTES` §3, §5.3-5.4 B1-B7).
- **Alternative routes: unproved or obstructed.** Terminal polymer `(T)`, covariance clustering `(CL)`, evolved-form floor `(EF)`, signed-prefix uniform gap, and the whole-colour exterior route all have unproved inputs; block Dobrushin `(D)` and gauge-aligned `(D^{ga})` are proved to fail at the terminal weak coupling (Smith Remarks 10.57, 10.62), and the Gaussian block-Jacobi spectral radius is 1 (Remark 10.63). The strong-coupling seed is not a proved bridge to `E`.
- **`BP_loc` / diagonal `BP` / `(H2)`: not supplied.** Smith's finite-volume results are RG/UV stability estimates for his effective actions, not a cube-resampling Poincaré inequality, not a diagonal block-spin split inequality, and not a proof of `(H2)` for intermediate non-Wilson tower laws. A conditional proof of Smith's `E` would give a uniform transfer gap and thermal trace bound on spatial tori of side `2^jℓ_0`, but this is not shown to imply `BP_loc(n_k,ϖ)` for a diagonal family, and conversely `BP_loc` / Theorem A′ does not imply `E` (the latter requires full excited-trace/near-rank-one free-energy control on the finite periodic torus; Theorem A′ only controls cyclic subspaces of measured observables). No implication either way is proved in the corpus.
- **Existence / Lean status:** Smith's existence half is conditional on Balaban's theorem, the named inputs `(I1)`, `(I2)` and the bridge/Lean inputs recorded in `SMITH_AUDIT` §2; the union of written results is not independently verified line-by-line. The mass-gap half (Hypothesis 10.16, Theorem 10.18, Lemma 10.75, Proposition 10.76, Theorem 1.2) has **no** Lean formalization in the deposit and the archive is incomplete (`SMITH_AUDIT` §2.3, §4.3; `RESULTS.md` errata).

---

## 4. Relation between the two chains

```
Smith route:
  [E_Smith: D_N(h;ℓ0) ≤ 2/137 ∀N≥K]  --Lemma 10.75 + Prop. 10.76-->  uniform gap + thermal
        --Theorem 10.18-->  ker H = CΩ, spec H ⊂ {0}∪[m,∞)
  (No BP, no (H2), no Theorem A/B2.)

One Cube / Theorem A route:
  [(H1) coarse BP(n0,1/2) from Cor. 166] + [(H2)_diag on dyadic tower]
        --Thm. 101/Cor. 102-->  diagonal BP(n_k,ϖ),  ϖ = min(1/2,1/C_A)/Γ
        --repaired Thm. A′ / B2 (Wilson class, Def. 44 limit, Z/AC regular)-->
        continuum gap m_* = 16ϖ/(625e²ℓ)  (improved ϖ/(16e²ℓ) since n_k→∞).
```

- **If a direct proof of `E_Smith` is given, Theorem A/B2 is not needed** (and adds nothing beyond Smith's own Theorem 10.18 for the spectral gap; Smith's Hypothesis 10.16 is stated for all words in `A_+`, whereas Theorem A/B2 is restricted to canonical smeared / AC-regular observables).
- **If `(H2)_diag` is proved**, Smith's `E` is not needed on the diagonal One Cube route; repaired Theorem A′ / B2 supplies the continuum gap for the stated observable classes, conditional on existence/nontriviality of the Def.-44 limit. The existence/nontriviality can in principle come from an existence theorem such as Smith's Theorem 1.1(e) (conditional on its own inputs), or from any other construction; it is not supplied by `(H2)` or by Theorem A.
- **Neither `E_Smith` nor `(H2)_diag` is known to imply the other.** They are different finite-volume inequalities: `E_Smith` is a free-energy-defect/thermal-trace bound; `(H2)` is a conditional-variance Poincaré split inequality along a block-spin tower. Both are open at the actual weak-coupling SU(2) tuning.
- **Actual SU(2) Wilson measure:** no route closes unconditionally. The remaining hypotheses are:
  - for the Smith route: `(E_Smith)` + existence half (Balaban + named inputs/bridge);
  - for the One Cube/Theorem A route: `(H2)_diag` + Def.-44 existence/nontriviality + observable regularity;
  - in both cases, diagonal `BP`/`BP_loc` is not proved for the actual measure, and no unconditional mass gap is established.

---

## 5. Smallest decisive lemmas

### 5.1 Lemma S1 (weakest explicit sufficient target on Smith's route) - `QUOTE` from `E_ROUTES` §4.2, status `CONJECTURE` (unproved)

**Lemma S1 (short-time trace bound).** There exist an admissible side `ℓ_0∈2M_{\rm B}\mathbb N`, `K≥1`, `m≥3` and
\[
(m,s)\in\{(3,0.37),(4,0.60),(5,0.78)\}
\]
such that for all `N≥K` and all four transverse tori `i=0,…,3` of the box pair `(ℓ_0,2ℓ_0)`, with `n_0=ℓ_0/(2^m a_N)`,
\[
\vartheta^{(i)}_N(n_0)\le s.
\]
**`PROVED` implication:** by Smith Prop. 4.43, `D_N(h;\ell_0)\le 30s^{2^m}<3/274<2/137` for all `N≥K`, so `(E_{\rm Smith})` holds (values `30s^{2^m}=0.010537, 0.008463, 0.010572`); then Smith Lemma 10.75 + Prop. 10.76 + Theorem 10.18 give the continuum spectral gap on the dyadic family, without Theorem A/B2. **Status:** unproved; `E_ROUTES` calls S1 the “weakest explicit analytic target” in its sufficient-condition table, still requiring weak-coupling many-body trace control uniform in the cutoff.

### 5.2 Lemma H2-diag (exact missing analytic lemma for the One Cube/Theorem A route) - `CONJECTURE` (unproved)

**Lemma H2-diag (diagonal split inequality).** Fix `SU(2)` in the fundamental representation (or any compact simple `G` with Cor. 166 replaced by its analogue), `n_0≥2`, `a_0>0`, `ℓ=n_0a_0`. For all `k≥12`, all `0≤β_k≤k+2`, and every even `L_{0,k}` with
\[
2n_0+4\le L_{0,k}\le e^{2^k/(17k)},\qquad L_{0,k}\to\infty,
\]
put `n_j=2^j n_0`, `L_k=2^k L_{0,k}`. Let `(μ^{(j)}_{k,L_k},c_j)_{j=0}^k` be the dyadic straight-path block-spin tower of the SU(2) Wilson measure on `Λ_{L_k}` at `β_k`. There exist constants `C_A<∞`, `Γ≥1`, independent of `k,j,L_{0,k}`, such that for every `1≤j≤k` the split inequality
\[
S(n_j,n_{j-1};C_{A,j},C_{B,j})\ \text{holds for }(\mu^{(j)}_{k,L_k},c_j)
\quad\text{with}\quad
C_{A,j}\le C_A,\qquad \prod_{i=j}^{k}C_{B,i}\le\Gamma.
\]
**Consequences if proved (`PROVED-CONDITIONAL` assembly):** Cor. 166 gives `(H1)` `BP(n_0,1/2)`; Cor. 102 gives `BP(n_k,ϖ)` with `ϖ=min(1/2,1/C_A)/Γ`; repaired Theorem A′/B2 gives the continuum spectral gap with rate `m_*^{\rm imp}=min(1/2,1/C_A)/(16e²Γℓ)` (official `m_*=16ϖ/(625e²ℓ)`) for canonical/AC-regular observables, conditional on the Def.-44 diagonal limit and uniform renormalization/AC. **Status:** unproved; it includes the intermediate non-Wilson tower laws `μ^{(j)}` and the uniform product bound `Γ`; `H2_PERCOLATION` reduces a strong-coupling analogue to a percolation renormalization Lemma CG, but no weak-coupling proof exists.

### 5.3 Which is “smallest”?

- On **Smith's route**, Lemma S1 is the weakest *explicit* sufficient statement recorded (`E_ROUTES` §4.2), while `(E_{\rm Smith})` itself is the exact deterministic interface to Smith's Theorem 10.18. Proving S1 would close the whole Smith mass-gap chain conditional on existence/nontriviality; it is still a weak-coupling crossover-scale trace bound.
- On the **One Cube/Theorem A route**, Lemma H2-diag is the exact remaining analytic input; Cor. 166 already supplies `(H1)`, and Theorem A/B2 already supplies the final consumer step. Proving H2-diag would close the gap for canonical/AC observables conditional on the Def.-44 limit and renormalization/AC regularity.
- These two lemmas are not logical consequences of each other in the current corpus, and neither is known for the actual SU(2) Wilson tuning. No fabricated proof is offered here.

---

## 6. Status scorecard

| Route | Exact hypothesis consumed | Missing analytic input | Supplied by Smith? | Supplied by repaired Thm A/B2? | Current status |
|---|---|---|---|---|---|
| One Cube diagonal + Theorem A′ | diagonal `BP(n_k,ϖ)` or `BP_loc(n_k,ϖ)` on fine tori + Def.-44 limit + bounded `Z_k`/AC | `(H2)_diag` (with `(H1)` coarse from Cor. 166); Def.-44 existence/nontriviality separate | **No** | **No** (Theorem A consumes BP; B2 only broadens observables) | `PROVED-CONDITIONAL` on `(H2)_diag` + existence + regularity |
| Smith direct `E`-route | `(E_{\rm Smith})` (or S1/S4/U3 equivalent sufficient bound) + existence half | `(E_{\rm Smith})` / S1 | **No** (Remark 10.77; strong-coupling seed unproved/unused; alternatives unproved) | **No** (Theorem A not needed) | `PROVED-CONDITIONAL` on `E_Smith` + existence path; spectral certificate proved/rechecked |
| Actual SU(2) Wilson continuum mass gap | - | all of the above | **No** | **No** | no unconditional mass gap; all named inputs open |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
