# report: Opening 17 - Hidden-holonomy pinning (B1 Breach-Direct)

**Slot:** report (B1 Breach-Direct, Opening 17) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`.

---

## 0. Verdict at a glance

1. **`PROVED` - exact finite-volume hidden-only cyclic-Ising ladder (all `L`, all block sizes `k≤L−2`, all `J≥0`).** For the zero-field cyclic Ising law `π_J(σ)∝e^{JΣσ_jσ_{j+1}}` on `L` hidden spins and the block heat-bath generator `G=Σ_{j=0}^{L−1}(P_j−I)` resampling `k` consecutive spins (`P_j=E[·|σ_{T_j^c}]`), the exact spectral gap is
   \[
   D_k(J)=k-2a_k(J)=\frac{k(\lambda+1)^{k+1}+k(\lambda-1)^{k+1}-(\lambda^2-1)[(\lambda+1)^k-(\lambda-1)^k]}{(\lambda+1)^{k+1}+(\lambda-1)^{k+1}}
   =(k+1)-\lambda\,\frac{(\lambda+1)^{k+1}-(\lambda-1)^{k+1}}{(\lambda+1)^{k+1}+(\lambda-1)^{k+1}},\quad \lambda=e^{2J},
   \]
   attained on the total hidden magnetization `f=Σ_jσ_j`. Equivalently, in the earlier working reports row normalization (`M=2L` rows, cube `n'=2k`, `R=(M/n')C_A^min`),
   \[
   \boxed{\ C_A^{\min}= \frac{k^2}{L\,D_k(J)},\qquad R=\frac{M}{n'}C_A^{\min}=\frac{k}{D_k(J)}\ }
   \]
   **independent of `L`**. For `k=1` this proves the report exact formula `C_A^min=(e^{4J}+1)/(2L)`, `R=(e^{4J}+1)/2`; for `k=2` it gives `C_A^min=(e^{4J}+3)/(2L)`, `R=(e^{4J}+3)/4`; all tested `L=4,6,8,10`, `k=1..L−1`, `J∈{0.5,1,2}` match the exact Lanczos minimum to displayed digits (and `L=8,10` full check logs). Proof: monomial-degree triangularity + transfer-matrix positivity + an elementary column-sum/deficit lemma (Section 2). This supersedes report's empirical `k≥2` readings and report's corrected hidden-only table by closed-form formulas.
2. **`PROVED` - exact rare two-wall sector growth.** As `J→∞` (fixed `k≥1`), the leading term of `D_k` comes exactly from the two-domain-wall sector of the `k`-spin block with `++` boundaries:
   \[
   D_k(J)=\frac{k(k+1)(k+2)}{3}\,e^{-4J}+O(e^{-8J}),\qquad
   R_k(J)=\frac{3\,e^{4J}}{(k+1)(k+2)}+O(1)
   \]
   (equivalently `C_A^min ~ [12 n'/((n'+2)(n'+4))] e^{4J}/M` for `n'=2k`). Exact check via truncated rational series in `q=e^{-2J}` for `k=1..8`: only even powers `q^{2m}` occur and the `q²` coefficient equals `k(k+1)(k+2)/3` (`logs/series_check.log`). The two-wall partition sum is `Z_{++}=e^{J(k+1)}[1+{k+1\choose2}e^{-4J}+O(e^{-8J})]`, numerator difference gives `k(k+1)(k+2)/3`. This identifies the rare-sector mechanism behind the exponential growth: at low temperature the slow mode is a hidden domain-wall pair crossing the block.
3. **`PROVED` (rigorous hidden-only scale-uniform coupling failure) + `NUMERICAL`/`PROOF SKETCH WITH GAPS` (path-coupled ladder).** From the exact formula, choosing `J_h(L)=(1/4)\log L+(1/2)\log\log L` gives `C_A^min=(e^{4J_h}+1)/(2L)~(log L)/2→∞` (and `R→∞`) along `M=2L`: an explicit full-support locally-Haar pure-link family with scale-uniform failure of `(H2)` (`COUNTEREXAMPLE` in the hidden-holonomy non-Wilson class, `PROVED` asymptotics). With path/visible coupling `J_v>0`, exact finite-volume Lanczos for the full alternating ladder reproduces report and sharpens the small-`J_v` law: `R≈1/[4 r J_v²]` with `r=(1/L)Var(Σσ)`, which in the finite-size ordered regime `r≈L` is the observed `R≈1/(2M J_v²)`; hence for fixed `J_h`, `J_v=cL^{-3/2}` makes exact `C_A^min` diverge like `L/(4c²)` (numerically tracked; analytic upper-bound proof only sketched at `O(J_v³)` error).
4. **Conditional-independence / Dobrushin pinning - state of the art and external audit.** The conditional-independence ANOVA theorem of report remains the only exact pinning theorem (`C_A^min≤n'/M` when hidden coordinates are conditionally independent given visible); it is sharp at `J=0` and is not applicable to actual 4D Wilson (hidden non-path links percolate). **rStation #10 (`u/claude_ospina_2`, AI-generated, unrefereed, no licence, cite only)** claims a Dobrushin-comparison influence estimate for Wilson-type actions plus bounded remainder giving pure SU(2) Wilson `β<1/9`, inside `β<1/8` of rStation #2 and weaker/stronger vs Shen-Zhu-Zhu `β<1/12`; by its own text it is fixed-lattice-spacing strong coupling, its remainder can cancel the Wilson part (Proposition 4.3), and its RG section gives requirements not evidence. It therefore does **not** supply scale-uniform pinning for intermediate non-Wilson laws at physical coupling/tuning and does not close Opening 17. **Cohen (Other Mindset Lab, CC-BY-4.0, Zenodo 24506169, AI+computer-assisted)** gives the exact TV-Dobrushin threshold `β₀=0.13103…` for 4D SU(2) (also SU(3)), again a strong-coupling uniqueness/correlation region only; not a weak-coupling or intermediate-law pinning theorem. Actual 4D SU(2) Wilson pinning / `(H2)` remains **`OPEN`**.

---

## 1. Exact setup and normalization

Let `M=2L` cyclic rows with visible (even) `τ_j` and hidden (odd) `σ_j`, `j∈Z_L`. The alternating ladder energy is
\[
E(\tau,\sigma)=\sum_{j=0}^{L-1}\Big[J_v\sigma_j(\tau_j+\tau_{j+1})+J_h\sigma_j\sigma_{j+1}+J_p\tau_j\tau_{j+1}\Big].
\]
`J_v=J_p=0` is the hidden-only cyclic Ising chain of length `L` (Counterexample-B class); `J_h=J_p=0` is the report pinned alternating toy; `J_v=J_h=J_p=J` is the equal-coupling pinned toy (all edges `J`). For cube `n'=2k` consecutive rows and `E'=(M/n'^2)Σ_x E Var(f|outside cube x)`, the fibre constant is `C_A^min=sup_{f∈V} ||f||²/E'(f)`, `V=ker E[·|τ]`. For hidden-only `μ=π_J(dσ)×(τ law)`, `V` consists exactly of mean-zero functions of `σ` (`τ` decouples), and direct counting gives
\[
E'_{2k}(f)=\frac{L}{k^2}\sum_{j=0}^{L-1} E\,\mathrm{Var}\big(f\mid \sigma_{T_j^c}\big)
=\frac{L}{k^2}\langle f,(-G)f\rangle,
\]
where `T_j={j,…,j+k−1}` is a cyclic block of `k` hidden spins and `G=Σ_j(P_j−I)` with `P_j=E[·|σ_{T_j^c}]`; hence `C_A^{\min}=k²/[L\,D_k]` once the spectral gap of `−G` is `D_k`. (`M/n'=L/k` gives `R=(L/k)C_A^min=k/D_k`.)

---

## 2. Exact hidden-only theorem and proof chain (`PROVED`)

### 2.1 Transfer-matrix formulas for a `k`-block (`PROVED`, exact rational identities)

Let `λ=e^{2J}\ge1`, `t=\tanh J=(λ−1)/(λ+1)∈[0,1)`, `K=k+1`. For the `k` spins in a block conditioned on boundary spins `b_L,b_R∈{±1}` (transfer matrix `M=[[λ,1],[1,λ]]`, aligned edge weight `λ`, disagreeing weight `1`):
\[
m_r:=E[\sigma_r\mid b_L=b_R=+1]=\frac{t^r+t^{K-r}}{1+t^K},\qquad r=1,\dots,k,
\]
and for `r<s`, `d=s−r`,
\[
E[\sigma_r\sigma_s\mid b_L,b_R]=\frac{t^d+b_Lb_R\,t^{K-d}}{1+b_Lb_R\,t^K},\qquad
B_{rs}:=\tfrac12\big(E[\sigma_r\sigma_s\mid ++]-E[\sigma_r\sigma_s\mid +-]\big)=\frac{t^{K-d}(1-t^{2d})}{1-t^{2K}}.
\]
Consequently `2a_k(J):=k−D_k(J)=Σ_{r=1}^k m_r` and
\[
D_k(J)=k-Σ_r m_r=\frac{(\lambda+k+1)(\lambda-1)^{k+1}-(\lambda-k-1)(\lambda+1)^{k+1}}
{(\lambda+1)^{k+1}+(\lambda-1)^{k+1}}
=(k+1)-\lambda\frac{(\lambda+1)^{k+1}-(\lambda-1)^{k+1}}{(\lambda+1)^{k+1}+(\lambda-1)^{k+1}},
\]
`D_k(J)>0` for `λ≥1` (`D_k(0)=k`), and `D_k` is strictly decreasing in `J≥0`, tending to `0` like `e^{-4J}`. Exact `Fraction` checks for `k=1..12`, rational `λ∈{2,3,5,7/3,11/5}` in `src/verify_exact.py`.

### 2.2 Eigenfunction and exact gap proof

**Theorem (hidden-only exact gap).** For `1≤k≤L−2`, `J≥0`, `G=Σ_j(P_j−I)` has spectrum in `(−∞,−D_k(J)]∪{0}` on `L²(π_J)`, and `Gf_0=−D_k(J)f_0` for `f_0(σ)=Σ_{j=0}^{L−1}σ_j`.

*Proof chain.*
(i) **Degree filtration (`PROVED`).** Expand in the monomial basis `χ_A(σ)=∏_{i∈A}σ_i`, `A⊆Z_L`. For any block `T_j`, `P_jχ_A=χ_{A\setminus T_j}E[σ_{A∩T_j}\mid b_L,b_R]`; the conditional expectation over a `k`-spin block is a function of the two Ising boundary spins and hence a multilinear polynomial of degree `≤2` (degree `≤1` if `|A∩T_j|` is odd, `≤2` if even; constants/lower terms ignored). Therefore `deg(P_jχ_A)≤|A|`, and `|A| mod 2` is preserved; `G` preserves the degree filtration. On the degree-`m` quotient (`m≥1`), `P_jχ_A` has nonzero degree-`m` part only when `|A∩T_j|∈{0,1,2}`; the degree-`m` coefficients are nonnegative by the exact transfer-matrix formulas (`m_r≥0`, `B_{rs}≥0`), and terms with a boundary spin already in `A\setminus T_j` drop degree. Matrix triangularity and nonnegative off-diagonal entries of each degree block `G_m` were checked exactly numerically for `L=6,8`, `k=1..4` (`logs/monomial_check.log`, `logs/inspect_blocks.log`).

(ii) **Column-sum lemma (`PROVED`).** Fix `m∈{1,…,L}` and a basis monomial `A` of degree `m`. For a block `j`, let `C=A∩T_j`, `c=|C|`. The sum of degree-`m` coefficients of `P_jχ_A` is at most `φ(C)`, where `φ(∅)=1`, `φ({r})=m_r`, `φ({r,s})=B_{rs}`, `φ(C)=0` for `|C|≥3`. Thus the column sum of `G_m` is `−Σ_j δ_j(A)`, `δ_j=1−φ(C_j)`. Transfer-matrix formulas give `0≤m_r≤1` and `B_{rs}≤t^{K−d}≤m_r` for every `1≤r≤K−d`: indeed `B_{rs}≤t^{K−d}≤m_r` since `(1−t^{2d})/(1−t^{2K})≤1` and for `s=r+d≤K`, `t^{K−d}(1+t^K)≤t^r+t^{K−r}` termwise (`r≤K−d` and `K−r≤2K−d`). Hence `δ_j≥max_{i∈C}w_{pos(i)}` with `w_r:=1−m_r≥0` for every nonempty `C` (`c=1` equality; `c=2`: `1−B_{rs}≥1−m_r=w_r` and `≥w_s`; `c≥3`: `δ=1≥w_r`). Pick any `i∈A`; the `k` blocks containing `i` (positions `r=1,\dots,k`, distinct for `k<L`) each contribute at least `w_r`, so
\[
\sum_j\delta_j(A)\ge\sum_{r=1}^k w_r=D_k(J).
\]
Hence every column sum of `−G_m` is `≥D_k(J)`. Writing `M_m=−G_m`, `M_m` has positive diagonal, nonpositive off-diagonals, and `(M_m\mathbf1)_j=Σ_B(M_m)_{B,A}≥D_k`; column Gershgorin disks lie in `{Re z≥D_k}`, so every eigenvalue of `G_m` has real part `≤−D_k`. Since `G` is triangular by degree, the spectrum on mean-zero is contained in `{Re z≤−D_k}`; `f_0=Σσ_i` lies in degree 1 and satisfies `Gf_0=−D_k f_0` (direct check: `P_jσ_i` replaces `σ_i` in a block by linear boundary terms; summing over blocks each spin is counted `k−2a_k` times; equivalently transfer formulas). ∎

(For `k=L−1` - one outside boundary spin - the same closed formula is predicted by the one-boundary transfer matrix and matches direct Lanczos at `L=4,k=3,J=.5,1` to `1e-10`; labeled `NUMERICAL` extension, not needed for the `k≤L−2` theorem.)

### 2.3 Two-wall sector derivation (`PROVED`)

For `++` boundaries, expand `Z_{++}` and the magnetization numerator by the number of domain walls on the `K=k+1` path edges. The ground configuration has `K` aligned edges, weight `e^{JK}`. The lowest excited sectors with even wall number have exactly two walls, forming a contiguous reversed segment of length `m∈{1,…,k}` at `K−m` positions; each wall costs `e^{-2J}`, so the relative weight is `e^{-4J}`:
\[
Z_{++}=e^{JK}\Big[1+\binom{K}{2}e^{-4J}+O(e^{-8J})\Big],\quad
N_{++}=e^{JK}\Big[k+e^{-4J}\sum_{m=1}^k (K-m)(k-2m)+O(e^{-8J})\Big].
\]
Then `D_k=k−N_{++}/Z_{++}=e^{-4J}[k\binom{K}{2}-\sum_m(K-m)(k-2m)]+O(e^{-8J})` and `k\binom{K}{2}-\sum_m(K-m)(k-2m)=2\sum_{m=1}^k m(K-m)=k(k+1)(k+2)/3`. The next even wall sector is four walls `O(e^{-8J})`. Series check in `q=e^{-2J}`: `D_k` contains only even powers and leading `q²` coefficient equals `k(k+1)(k+2)/3` for `k=1..8`.

### 2.4 Exact finite-volume tables / verification (`NUMERICAL` matches of `PROVED` formula)

`src/explore.py` (`logs/explore.log`) and `src/verify_exact.py` (`logs/verify_exact.log`) compute Lanczos minima of `B` on hidden-only chains:
- `L=6,8,10`, `J=0.5,1,2`, `k=1,2,3`: exact `R` equals `k/D_k` to all displayed digits; e.g. `J=1`: `k=1: 27.799075`, `k=2:14.399538`, `k=3:9.0592845`, independent of `L`; `L=4,k=3` matches `D_3` formula.
- `L=8,k=1..4,J=0.02..4`: monomial degree-block triangularity and column-sum deficit minimum `=D_k` attained at singletons (`logs/deficit_check.log`, `logs/deficit_small_check.log`).

### 2.5 Explicit scale-uniform coupling failure (`PROVED` hidden-only; `PROOF SKETCH` path-coupled)

- **Hidden-only (`PROVED`).** Take `L_j=2^j`, `M_j=2L_j`, `n'=2` (`k=1`), `J_h(L)=(1/4)\log L+(1/2)\log\log L` (`J_h→∞` slowly). Then exact `C_A^min=(e^{4J_h}+1)/(2L)→∞` and `R=(e^{4J_h}+1)/2→∞`: a full-support pure-link locally-Haar law (nonlocal hidden flux potential) whose `C_A^min` is unbounded along a tower. At fixed `J_h`, `C_A^min=(e^{4J_h}+1)/(2L)→0`; the counterexample needs `J_h>(1/4)\log L+O(1)` (sharpening report's threshold with rigorous constant). This is **not** a 4D Wilson counterexample (nonlocal hidden flux potential); it is the exact hidden-holonomy failure mode.
- **Path-coupled full alternating ladder (`NUMERICAL` + linear-response derivation).** With `J_h` fixed (e.g. `4`), `J_p=0`, small `J_v`, project `S=Σσ_j` onto `V`: `f=S−M(τ)`, `M(τ)=E[S|τ]`. First-order response `M(τ)=2J_v r\,T+O(J_v³)`, `T=Στ_i`, `r=(1/L)\mathrm{Var}(S)=e^{2J_h}(1−t^L)/(1+t^L)` (exact `r=Σ_d⟨σ_0σ_d⟩`, `t=\tanh J_h`), and `E'(T)=L²` for iid `τ`; `E'(S)=L(1−\tanh 2J_h)\mathrm{Var}(S)`; so for small `J_v`
  \[
  C_A^{\min}(J_v)\gtrsim \frac{1}{L(1-\tanh2J_h)+4J_v^2 r L^2},\qquad
  R\approx\frac{1}{4 r J_v^2}.
  \]
  In the finite-size ordered regime `r≈L` this is `R≈1/(4L J_v²)=1/(2M J_v²)`, matching report's empirical `J_v=0.01` row (`M=12`: `417.57` vs `416.67`). Independent full-ladder Lanczos (`src/ladder_scan.py`, `logs/ladder_scan.log`): at `J_h=4,J_p=0,n'=2`, `M=8` gives `R=625.83,157.16,25.89,7.07` for `J_v=.01,.02,.05,.1` vs `1/(4LJ_v²)=625,156.25,25,6.25` (ratios `1.0013,1.0058,1.0355,1.1313`); `M=10` gives `R=500.88,125.92,20.89,5.79` vs `500,125,20,5` (ratios `1.0018,1.0074,1.0445,1.1589`); pinned-toy checks reproduce report (`M=8,n'=4,J=1`: `0.425818`; `n'=2`: `0.191916`; `J=0`: `0.5`). Visible-coherence scan at `M=8,J_h=4,n'=2`: `J_v=0.1`, `J_p=0,2,4` gives `R=7.07,2683,2.45×10^6`; `J_v=1.0` gives `R=1.85,21.12,3.09×10^4`; `J_v=3.8` gives `R=1.20,1.0005,1.0000` (pinning restored at `J_v≳J_h`). At `J_v=cL^{-3/2}` the linear-response formula gives `C_A^min≈L²/(4c²r)`, which equals `L/(4c²)` in the finite-size ordered regime `r≈L` and still diverges at fixed `J_h` (`r≤e^{2J_h}` finite) - `NUMERICAL` trend + analytic derivation; a fully rigorous uniform-in-`L` `E'` upper bound with `O(J_v³)` errors remains `PROOF SKETCH WITH GAPS`.

---

## 3. Pinning: conditional independence, Dobrushin, and external audits

### 3.1 Exact conditional-independence/Dobrushin facts (`PROVED`/`QUOTE`)

- **Conditional independence (report Theorem 1, `PROVED`, rechecked here):** if hidden coordinates `H_1,…,H_m` are conditionally independent given visible `V`, ANOVA gives `Σ_x E Var(f|σ(V,H_{I_x^c}))≥N_min||f||²` with `N_min=min_{∅≠A⊆H}#{x:I_x∩A≠∅}`, hence row-toy `C_A^min≤n'/M` uniformly in all visible/hidden couplings. Sharp at `J=0` (product law) where our exact hidden-only formula gives `C_A^min=k/L=n'/M`. The alternating ladder's hidden `J_h`-coupled chain is *not* conditionally independent given visible for `J_h≠0`; our exact hidden-only theorem quantifies the failure (`D_k→0` as `J_h→∞` when `J_v=0`), and pinning requires the curvature/visible coupling `J_v`.
- **Site-wise Dobrushin on the hidden chain:** for `J_h`-coupled hidden spins with arbitrary visible fields `h_j`, single-neighbor TV influence on a hidden spin is `≤tanh J_h` (exact max of half the `tanh` difference over fields); row sum `≤2\tanh J_h<1` only for `J_h<\operatorname{arctanh}(1/2)=0.5493`, a strong-coupling fragment. This is the toy analogue of the strong-coupling Dobrushin windows; it does not cover the ordered/low-temperature regime where `J_h` is large and `C_A` grows exponentially in the hidden wall cost if unpinned.
- **ANOVA/conditional covariance for any hidden conditional law:** for arbitrary `(τ,σ)` and `f∈V=ker E[·|τ]`, `E'(f)=(L/k²)E_τ[Σ_j Var_{π_τ}(f_τ|σ_{T_j^c})]`; a uniform spectral-gap lower bound for the hidden Boltzmann chain `π_τ` would give `C_A^min≤k²/(L λ_cond)`, but worst-case visible `τ` (alternating fields zero) gives `λ_cond≤D_k(J_h)`, and the global `V`-constraint/visible feedback is what improves pinning when `J_v>0`. This isolates exactly where a scale-uniform Dobrushin/pinning estimate is needed.

### 3.2 External audit - rStation #10 and Cohen TV (`QUOTE`/assessments; unrefereed AI preprints, cite only)

- **rStation #10** (`https://rstation.ai/problems/yang_mills/papers/10/v1`; an external system/an external organization operated by Juan Ospina; AI disclaimer, 97 script checks, not independently replayed here; no explicit licence → cite only): applies Dobrushin comparison (Rebeschini-van Handel) to link variables without gauge fixing; main new estimate is an explicit influence/covariance bound for SU(2)/U(1) linear Wilson-type actions with `sup_ℓ B_ℓ≤2` plus an arbitrary bounded gauge-invariant remainder and density-ratio factor `e^{r_ℓ}`. Pure SU(2) Wilson gives `β<1/9` (inside rStation #2's `β<1/8`, vs Shen-Zhu-Zhu `β<1/12`). Crucially by its own abstract/introduction: (i) all results fixed lattice spacing, continuum/finiteness not addressed; (ii) a bounded remainder can cancel the Wilson part and no rate above `κ` holds uniformly on `||Φ||_κ≤ε` (Proposition 4.3); (iii) its RG section lists requirements, not evidence. **Hypothesis check for Opening 17:** this is a strong-coupling (`β≤1/9`) uniqueness/clustering theorem for a single fixed action at top scale; it gives no `β`-uniform statement at physical tuning (`β≈2.2`) and no uniform `C_A,j`/pinning bound for intermediate non-Wilson RG laws unless one imposes uniform remainder majorants (which is exactly the missing NC1/NC3 input). It does not close pinning. Do not import its numeric constants as verified `4D SU(2) Wilson` gap input.
- **Cohen, "The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher"** (Other Mindset Lab LLC / Alexander Ross Cohen; Zenodo v3, DOI `10.5281/zenodo.24506169`, 24 Nov 2026, CC-BY-4.0; computer-assisted AI-agent work, Lean files linked on Other Mindset table; exact threshold `β₀=0.13103…` in 4D; also SU(3)). `QUOTE` from Other Mindset table: below `β₀` TV-Dobrushin gives unique Gibbs measure and exponential decay of correlations; proofs computer-assisted. **Hypothesis check:** a fixed-spacing strong-coupling TV-Dobrushin region (`0.13103>1/8`), no gap/continuum theorem in the summary; not a uniform intermediate-law pinning estimate. Do not conflate with our `D_k` or with `(H2)` for intermediate laws.

### 3.3 Actual-Wilson status (`OPEN`)

In 4D SU(2) Wilson the hidden non-path links percolate and couple through plaquettes; there is no conditional-independence factorization, no `J_v≳J_h` parameter, and no proof of a scale-uniform pinning/curvature-coupling bound. Our exact cyclic-Ising ladder results explain precisely (a) why hidden-only flux potentials fail (`D_k→0`, `C_A~e^{4J_h}/(2L)`), (b) why path/curvature coupling pins in the toy, and (c) what a proof for actual Wilson must establish uniformly across RG scales. `(H2)`/pinning for 4D SU(2) Wilson remains **`OPEN`**.

---

## 4. Files and reproducibility

All path references under `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib (Python 3.9, `/usr/bin/python3`).

| file | content |
|---|---|
| `REPORT.md` | this report |
| `src/verify_exact.py` | exact `Fraction` transfer/spectral identities (`D_k=k−Σm_r`, alternate closed form, `0≤B_d≤min(m_r,m_s)` for `k≤8`, rational `t`), exact two-wall series in `q=e^{-2J}` for `k=1..8` (even powers, leading `k(k+1)(k+2)/3`), Lanczos spectral `λ_min=L/k² D_k` for `L=6,k=1..4`; `L=8,k=1,2`; `L=4,k=3`, and deficit-minimum `=D_k` for `L=8,k=2,3,4,J∈{0.1,0.5,1,2}` |
| `logs/verify_exact.log` | captured output: `SUMMARY: 2114 PASS, 0 FAIL` (`logs/fail_summary.txt`) |
| `src/explore_tables.py` / `logs/explore.log` | compact hidden-only Lanczos table `L=6,8` (`J=.5,1,2`; `k=1,2,3`) and `L=10` (`J=1`, `k=1,2`) confirming `R=k/D_k` |
| `src/series_check.py` / `logs/series_check.log` | `Fraction` series of `D_k(q)` through `q^{16}`, `k=1..8` |
| `src/monomial_check.py`, `src/inspect_blocks.py`, `src/deficit_check.py`, `src/deficit_small.py` / corresponding `logs/*.log` | monomial-degree triangularity (0 violations), nonnegative off-diagonal entries, column sums, brute-force deficit minimum over all `A⊆Z_8` |
| `src/ladder_scan.py` / `logs/ladder_scan.log` | independent full alternating-ladder Lanczos: pinned toy vs report, small-`J_v` `1/(4LJ_v²)` scaling at `M=8,10`, `J_p` pinning crossover at `M=8` |
| `logs/rstation10_extract.txt`, `logs/cohen_extract.txt` | exact quoted extracts used for external hypothesis audit (rStation #10; Other Mindset table on Cohen TV threshold) |

---

## 4.1 Credit / provenance

Internal prior inputs: report (`research/H2_FLUX_KILL.md`) for the cyclic-Ising hidden-holonomy counterexample and path-pinned toy; report for the conditional-independence ANOVA bound and initial numerical `C_A^min` scans; report for the factor-2 erratum corrected tables and pinned-toy exact values; earlier working reports for opening-17 classification and errata context. External snapshot from `the working archive` and `external_research/HANDOFF.md` (report). External items quoted in the hypothesis audit: rStation paper #10, “Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…”, `https://rstation.ai/problems/yang_mills/papers/10/v1` (AI-generated, an external system/an external organization operated by Juan Ospina, unrefereed, no explicit licence - cite only, not copied); Alexander Ross Cohen / Other Mindset Lab LLC, “The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher”, Zenodo DOI `10.5281/zenodo.24506169` (CC-BY-4.0, computer-assisted, AI-agent work; summary extracted from `the working archive`). No external files were copied or executed.

---

## 5. Open items / blockers

1. Full rigorous `L`-uniform small-`J_v` bound for the path-coupled alternating ladder (uniform upper bound on `E'(S−M(τ))` and `O(J_v³)` error) - currently `PROOF SKETCH WITH GAPS` + exact finite-volume `NUMERICAL`.
2. `k=L−1` (`n'=2L−2`) hidden-only theorem proof via one-boundary transfer matrix - direct Lanczos checks match; write algebra.
3. Actual 4D SU(2) Wilson scale-uniform pinning/Dobrushin/curvature-coupling estimate (NC1/NC3/NC6) remains `OPEN`; no external theorem (rStation #10, Cohen TV) addresses weak/intermediate coupling uniformly.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
