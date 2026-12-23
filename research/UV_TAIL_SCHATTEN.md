# report - Sharp UV-tail obstruction for `(ALIM)`/`(CTL)_s`: Schatten-tail propagation, tightness exponent, and exact 2D gauge counterexamples

**Slot:** report (Campaign C03, Proof/Breach P3) · **Date:** 2026-12-23

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks inherited definitions/results. No result below is a 4D SU(2) Wilson theorem; actual 4D `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)_s` remain **OPEN**.

---

## 0. Verdict at a glance

1. **The gap in the hand-wave proof of report Prop. 2.1 is closed positively (`PROVED`).** Uniform convergence of continuous transfer kernels gives Hilbert-Schmidt convergence of normalized transfer operators; if in addition `sup_K Tr R_K^p < ∞` for some `p<t`, then every excited trace satisfies `Tr R_K^t → Tr R_∞^t` for all `t>p`. No trace-norm convergence of `R_K` is required. Lemma 2.1 and Corollary 2.2.

2. **The Schatten/UV-tail hypothesis is indispensable, sharply (`COUNTEREXAMPLE`).** Uniform `C^r` convergence of positive local gauge-invariant actions to a nontrivial injective reflection-positive limit (hence Hilbert-Schmidt convergence and `(P)` in the strongest infinite-atom sense) does **not** imply `(CTL)_s`: explicit 2D U(1) and SU(2) lattice-gauge families with exact spectra `{1} ∪ {r_j+a_K (j≤M_K)} ∪ {r_j (j>M_K)}` satisfy all the action-convergence and positivity hypotheses, yet their excited traces diverge for every `0<t<t_c` and converge only for `t≥t_c`; any `t_c∈(0,1)` (and `t_c<1/(r+1)` under uniform `C^r` convergence) occurs. Theorem 4.1 (U(1), c=1/4 explicit rational family) and Theorem 4.2 (SU(2), rational Poisson characters). In finite groups on a fixed torus, uniform action convergence *does* give all-`t` convergence (finite-dimensional transfer matrix), so continuous-group UV tails are the exact obstruction (Proposition 4.3).

3. **Sharp UV-tail exponent theorem (`PROVED`).** With `μ_N=Σ_j δ_{E_{N,j}}` and `t_U=inf{t>0: sup_N L_N(t)<∞}`, the uniform local-counting growth rate `h_+=limsup_{R→∞} R^{-1} log sup_N μ_N([0,R])` satisfies `h_+≤t_U` bounds; exactly `t_U=0 ⇔ h_+=0`. Consequences: `(CTL)_s ⇒ t_U=0`; uniform kernel/action convergence forces `t_U≤1`; Hilbert-Schmidt convergence alone forces `t_U≤2`; these ceilings 1 and 2 are sharp by our exact families (any `t_c<1` under uniform action convergence; any `t_c<2` under HS alone). `t_U=0` does not imply `(CTL)_s` (oscillating level counterexample). Theorems 3.1-3.3.

4. **New exact solvable 2D U(1) Wilson principal-box limit (`PROVED` with standard Bessel bounds; tables `NUMERICAL`).** Along `β_N=N²/γ`, spatial cycle `L=2Ns`, exact transfer eigenvalues `(I_k(β_N)/I_0(β_N))^{2Ns}` give for fixed `k` `E_k^{N,s}→s k² γ`, all-`t` trace convergence to the theta heat kernel, and
   `X_cont(s)=log θ_3(0,e^{-γs²})`.
   The `c=1/8192` threshold is exactly `θ_3(0,e^{-γs_*²})=e^c`; at `γ=1`, `s_*=3.1151243141…`. This is a new exact gauge benchmark (quadratic rotor spectrum, abelian analogue of the SU(2) Casimir limit), not 4D Wilson.

5. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Our counterexamples refute the abstract `(ALIM)_s`-without-tail step used in the principal-box reduction (report Prop. 2.1), and show exactly which uniform Schatten/UV-tail input an actual 4D proof must supply; they are not counterexamples to principal-tuned 4D Wilson trajectories.

---

## 1. Setting and inherited map

Fix a positive normalized transfer operator `R_K` with simple top eigenvalue `1`, excited eigenvalues `1>r_{K,1}≥r_{K,2}≥…≥0`, energies `E_{K,j}=-log r_{K,j}`, and excited traces
`L_K(t)=Σ_{j≥1} e^{-tE_{K,j}}=Σ_{j≥1} r_{K,j}^t`.
`(CTL)_s` is `∀t>0: L_K(t)→L(t)<∞` (with `K` the cutoff/coarse index); see `CONTINUUM_HAM` Def. 2.2 and report/039. `(P)` means ordered finite spectra converge (`E_{K,j}→E_j^∞<∞`, `E_j^∞→∞`), equivalently under `(CTL)_s` every sector limit has infinitely many atoms (report Thm. 2.3). `(ALIM)_s` is report Prop. 2.1: uniform convergence of local gauge-invariant action densities on a fixed coarse torus, plus uniform analytic/Lipschitz and Schatten-`p` bounds.

Two inherited facts are used throughout: the layer-cake identity and the escape dichotomy (`QUOTE`/`PROVED` report, report/036/039). The present note closes the Schatten step, identifies the exact sharp UV-tail threshold, constructs new exact counterexamples in local gauge theories, and adds the exact 2D U(1) Wilson benchmark.

---

## 2. Schatten-tail propagation (`PROVED`)

### Lemma 2.1 (tail control from a uniform Schatten-`p` bound)

Let `R_K,R_∞` be positive trace-class contractions with simple top eigenvalue `1` and ordered eigenvalues `r_{K,j}↓`, `r_{∞,j}↓`. Suppose `R_K→R_∞` in Hilbert-Schmidt norm and `∃p>0` with `sup_K Tr R_K^p<∞`. Then for every `t>p`,
`Tr R_K^t → Tr R_∞^t ∈ [0,∞)`.

*Proof.* Hilbert-Schmidt convergence implies operator-norm convergence, hence `r_{K,j}→r_{∞,j}` for every fixed `j`. Since `R_∞` is compact, `r_{∞,j}→0`. Fix `ε>0`; choose `J` with `(2r_{∞,J+1})^{t-p} C < ε/2`, where `C=sup_K Tr R_K^p`. For `K≥K_0`, `r_{K,J+1}≤2r_{∞,J+1}`, and since `t>p`,
`Σ_{j>J} r_{K,j}^t ≤ r_{K,J+1}^{t-p} Σ_{j>J} r_{K,j}^p ≤ (2r_{∞,J+1})^{t-p} C < ε/2`.
The first `J` terms converge termwise by eigenvalue convergence. Hence the full sums Cauchy-converge to `Tr R_∞^t`. ∎

### Corollary 2.2 (`(ALIM)` repaired; `PROVED`)

If continuous transfer kernels converge uniformly on a compact link space (as follows from uniform convergence of continuous local actions `A_K→A_∞`), then the normalized transfer operators converge in Hilbert-Schmidt norm (hence operator norm). If moreover a uniform Schatten-`p` bound holds for some `p<t` (for each `t>0` separately), Lemma 2.1 gives `L_K(t)→L_∞(t)` for every `t>0`. Thus report Prop. 2.1's `PROOF SKETCH WITH GAPS` (trace-norm step) is repaired to a complete proof from uniform kernels plus Schatten tails; trace-norm convergence of `R_K` is not needed. ∎

---

## 3. UV-tightness exponent and exact ceilings (`PROVED`)

For a spectral family let `μ_N=Σ_{j≥j_e}δ_{E_{N,j}}`, `L_N(t)=∫e^{-tE}dμ_N(E)`, and define
`t_U:=inf{t>0: sup_N L_N(t)<∞} ∈ [0,∞]` (with `inf ∅=∞`), and
`h_+:=limsup_{R→∞} R^{-1} log sup_N μ_N([0,R]) ∈ [0,∞]`.

### Theorem 3.1 (layer-cake and tightness exponent)

1. **Layer cake:** for every `t>0`, `L_N(t)=t∫_0^∞ e^{-tR} μ_N([0,R])dR`.
2. **Bounds:** `h_+<t ⇒ sup_N L_N(t)<∞`; more precisely if `sup_N μ_N([0,R])≤C e^{hR}` for all `R≥0` with `h<t`, then `sup_N L_N(t)≤Ct/(t-h)`. Conversely, if `μ_{N_k}([0,R_k])≥e^{hR_k}` along `N_k→∞,R_k→∞`, then `L_{N_k}(t)→∞` for every `t<h`. Hence `h_-≤t_U≤h_+` with the obvious sequence lower rate `h_-`.
3. **Exact zero criterion:** `t_U=0 ⇔ h_+=0 ⇔ ∀ε>0 ∃C_ε: sup_N μ_N([0,R])≤C_ε e^{εR}`.
4. **Monotonicity:** `r^t2≤r^t1` for `0≤r≤1,t2≥t1` implies `{t>0: sup_N L_N(t)<∞}` is an upper interval. Hence `(CTL)_s⇒(U)⇒t_U=0`; the converses fail (alternating `O(1)` level has `t_U=0` but no trace limit; report §3).
5. Under `(P)`, the convergence set `T_e={t>0: L_{e,N}(t) converges}` is an upper interval (report Thm. 2.2), and any `t_c∈(0,∞)` occurs with `T_e=[t_c,∞)` or `(t_c,∞)`.

*Proof.* (1) Fubini/layer cake for a possibly infinite discrete measure with finite Laplace transform. (2) `μ([0,R])` bound gives `L_N(t)≤t∫ C e^{(h-t)R}dR=Ct/(t-h)`; the lower bound uses `L_N(t)≥e^{-tR}μ_N([0,R])`. (3) one inequality is (2), the converse uses the same lower bound to contradict `t_U=0`. (4)-(5) immediate/monotonicity and the spike families of report. ∎

### Corollary 3.2 (sharp ceilings from convergence strength)

- Uniform kernel (or uniform continuous action) convergence gives `Tr R_K=∫K_K(x,x)dμ→Tr R_∞<∞`, i.e. `sup_K L_K(1)<∞`; monotonicity gives `t_U≤1`.
- Hilbert-Schmidt convergence gives `Tr R_K²=‖R_K‖_2²→Tr R_∞²<∞`, so `t_U≤2`.
- Both ceilings are sharp: Theorem 4.1 gives `t_U=1/4` (any `t_c∈(0,1)`) under uniform `C^0` action convergence (and `C^r` for `t_c<1/(r+1)`), while §5 gives `t_U=5/4` under HS convergence alone with kernel sup norm diverging. Failure of `(CTL)` under uniform action convergence can therefore occur precisely in the small-time window `0<t<1`; under HS alone, in `0<t<2`.

---

## 4. Sharp counterexamples in local 2D gauge theories (`COUNTEREXAMPLE`; `PROVED`)

### Theorem 4.1 (2D U(1) gauge, exact rational family; `PROVED`)

Let `0<q<1` (take `q=1/2`), and on the spatial circle with one link consider the `U(1)` gauge-invariant single-plaquette Boltzmann weight (positive, even, analytic)
`f_∞(θ)= (1-q²)/(1-2q cosθ+q²) = 1+2Σ_{m≥1} q^m cos(mθ)`,
with `f_∞≥(1-q)/(1+q)>0`. For `K≥1` put `a_K=e^{-K}` and `M_K=⌊e^{cK}⌋` with fixed `c∈(0,1)` (exact rational choice: `a_K=2^{-K}`, `M_K=2^{⌊K/4⌋}`, `c=1/4`), and
`f_K(θ)=f_∞(θ)+2a_K Σ_{m=1}^{M_K} cos(mθ)`, `A_K=-log(f_K/‖f_K‖_∞)≥0`.

The `2D U(1)` lattice-gauge transfer operator on the one-link spatial circle is convolution by `f_K`, so its normalized eigenvalues are the Fourier coefficients:
`spec(R_K)={1} ∪ {q^m+a_K : 1≤m≤M_K, each with multiplicity 2} ∪ {q^m: m>M_K, each multiplicity 2}`.
Then:
1. **Positivity and uniform action convergence:** `f_K>0` and `A_K→A_∞` uniformly in `C^r` whenever `c(r+1)<1`; for `c=1/4`, `A_K→A_∞` uniformly in `C^2` (exact bounds in `checks.log` §1). Every `R_K` and `R_∞` is positive, injective, with infinite atoms; `R_∞` is the nontrivial Poisson-kernel transfer operator with `r_∞,±m=q^m>0`.
2. **`(P)` holds strongly and HS convergence holds:** `E_{K,±m}=-log(q^m+a_K)→-log(q^m)` for fixed `m`; `‖R_K-R_∞‖_2²=2M_K a_K²→0` and `2a_K M_K→0` (kernel sup convergence).
3. **Exact UV-tail threshold `t_U=c`:** for every `t>0`,
   `L_K(t)-L_∞(t)=2Σ_{m=1}^{M_K}[(q^m+a_K)^t-q^{mt}]`.
   This diverges to `+∞` for `0<t<c` (terms with `q^m≤a_K` contribute at least `(2^t-1)a_K^t` each, count `M_K-O(K)`), tends to `L_∞(t)` for `t>c`, and tends to the finite value `L_∞(c)+2` at `t=c`. Hence `(CTL)` fails on `(0,c)` while `(P)` and injectivity of the limit hold; `t_U=c`, `h_+=h_-=c`.
4. **Schatten obstruction:** `Tr R_K^p→∞` for `0<p<c` (it is `≥2(M_K-O(K))a_K^p`), while it is bounded for `p≥c`; exactly the hypothesis of Lemma 2.1 fails, and cannot be weakened to uniform `C^r` action convergence for any finite `r` (choose `c<1/(r+1)`).

**Interpretation.** This is a genuine reflection-positive local gauge theory (strictly positive Boltzmann weight, positive transfer spectrum, positivity improving) whose actions converge uniformly to a nontrivial invertible analytic action, with `(P)` and HS convergence, yet `(CTL)_s` fails for all `0<t<c`. It shows: (i) the Schatten-tail hypothesis in report Prop. 2.1/Cor. 2.2 is load-bearing; (ii) uniform action convergence, HS kernel convergence, injectivity of the limit and `(P)` together do not imply `(CTL)_s`; (iii) the threshold `t_c<1` is sharp for uniform action convergence and arbitrary in `(0,1)`.

### Theorem 4.2 (2D SU(2) gauge rational Poisson-character analogue; `PROVED`)

Use the central class function on `SU(2)`, `θ∈[0,π]`, `d=2j+1∈{1,2,3,…}`:
`f_∞(θ)= (1-q²)/(1-2q cosθ+q²) = Σ_{d≥1} (1-q²) q^{d-1} χ_{(d-1)/2}(θ)` with `q=1/2`, all character coefficients positive. Perturb for `K≥1`:
`f_K=f_∞+(1-q²)a_K Σ_{d=2}^{D_K} d χ_{(d-1)/2}`, `a_K=2^{-K}`, `D_K=2^{⌊K/10⌋}` (so `c=1/10`), `A_K=-log(f_K/‖f_K‖_∞)≥0`.
The one-link spatial-circle `SU(2)` gauge transfer eigenvalues (multiplicity one per spin) are `a_j/d_j`, hence normalized
`spec(R_K)={1} ∪ {q^{d-1}/d + a_K : 2≤d≤D_K} ∪ {q^{d-1}/d : d>D_K}`.
Bounds `|χ_j|≤d_j` and `Σ_{d=2}^{D_K}d²≤D_K³` give `f_K≥1/3 - (3/4)a_K D_K³>0`; the perturbation is `C^r` of size `O(a_K D_K^{2r+3})→0` for `r≤3` (`c=1/10`). Exactly as in Theorem 4.1, fixed-`d` eigenvalues converge to `q^{d-1}/d>0` (`(P)`, injective limit), `‖R_K-R_∞‖_2²≤D_K a_K²→0`, yet `L_K(t)-L_∞(t)=Σ_{d=2}^{D_K}[(q^{d-1}/d+a_K)^t-(q^{d-1}/d)^t]` diverges for `0<t<c`, is finite for `t>c`, and `t_U=c`. Thus the obstruction is present in 2D **SU(2)** lattice gauge as well. `checks.log` §2 verifies exact rational spectrum, positivity bounds, and divergence/convergence at `K=20,…,100`.

### Proposition 4.3 (finite-group contrast; `PROVED`)

On a fixed finite coarse lattice with fixed finite gauge group `G` and fixed torus, the transfer operator acts on a finite-dimensional space (`dim≤|G|^{#links}`). If `A_K→A_∞` uniformly then the Boltzmann kernels and finite transfer matrices converge entrywise; normalized eigenvalues and every trace `Tr R_K^t`, `t>0`, converge. Thus no UV-tail obstruction exists in fixed finite-group testbeds; continuous groups (infinitely many irreps) are essential. Exact Z3 check in `checks.log` §6.

---

## 5. Exact 2D U(1) Wilson principal-box benchmark (`PROVED` with standard Bessel bounds; table `NUMERICAL`)

Take the standard Wilson action on a 2D torus with spatial cycle length `L=2Ns`, inverse coupling `β_N`, normalized transfer eigenvalues `λ_k=[I_k(β_N)/I_0(β_N)]^{2Ns}`, `k∈Z` (multiplicity one per `k`; `λ_{-k}=λ_k`). Energies `E_k^{N,s}=-N logλ_k=-2N²s log(I_{|k|}(β_N)/I_0(β_N))`.

### Theorem 5.1 (critical scaling `β_N=N²/γ`, `γ>0`)

Let `β_N=N²/γ` (more generally `γ_N=N²/β_N→γ∈(0,∞)` with `β_N→∞`). Using `log(I_k(β)/I_0(β))=-k²/(2β)+O_k(β^{-2})` and the Bessel ratio bound `I_n(x)/I_0(x)≤e^{-n²/[2(x+n)]}`:
1. For every fixed `k∈Z`, `E_k^{N,s}→E_k^{(∞,s)}=s γ k²`; hence `(P)` holds with infinite atoms, quadratic spectrum `E_k=sγk²`, multiplicity `2` for `k≥1`.
2. For every `e` (only one `U(1)` sector) and every `t>0`, `L_{e,N}^{(s)}(t)→2Σ_{k≥1}e^{-s t γ k²}<∞` (dominated convergence via the uniform Gaussian/superexponential ratio bound). Thus `(CTL)_s` holds and `H^{(s)}` is the diagonal quadratic-Casimir rotor.
3. At box time `t=s`, `X_cont(s)=log(1+2Σ_{k≥1}e^{-γs²k²})=log θ_3(0,e^{-γs²})`. The `c=1/8192` threshold is the unique solution `s_*` of `θ_3(0,e^{-γs_*²})=e^{1/8192}`; at `γ=1`, `s_*=3.1151243141…`, and `√(log(2/δ))=3.1151243141…` agrees to displayed precision. (Compare 2D SU(2): `X_cont(s)=log Σ_{m≥0}e^{-(2σs²/3)m(m+2)}`, threshold `2.122598951/√σ`; reproduced in `checks.log` §5.)
4. Scaling regimes (standard Bessel bounds; same shape as report 2D SU(2)): `γ_N→∞` (with `β_N→∞`, `γ_N=o(N²)`) gives `E_k→∞` and `L_N(t)→0` (total escape); `γ_N→0` gives `E_k→0` and `L_N(t)→∞` for every `t>0` (UV-tail divergence, `t_U=∞`); nonconvergent `γ_N` fails `(CTL)_s`. Hence for `β_N→∞`, `(CTL)_s` iff `N²/β_N` converges in `[0,∞]`.

`checks.log` §5 verifies the Bessel identity, `E_k` convergence and trace convergence at `N=4,8,16,32` (`E_1: 1.033214→1.007927→1.001960→1.000489`; `L_N(1):0.74414→0.77221` vs theta `0.772637`), and the exact theta threshold bracket.

**Contrast with Theorem 4.1.** In Wilson theory at critical scaling, `h_+=0` and `t_U=0`; in the UV-tail counterexample `h_+=c>0` and `t_U=c`. Both hold `(P)` and injectivity, showing `t_U` separates the two regimes cleanly.

---

## 6. Edge-case / model comparison audit

| model | `(P)` | `(CTL)` / `t_U` | `h_+` | label |
|---|---|---|---|---|
| 4D free massive scalar (`α=1`) (report F2) | yes (infinite atoms) | yes; `t_U=0` | 0 | `QUOTE`/`PROVED` |
| 4D product-exponential PSTS `p=4` (F3) | finite rank | yes; `t_U=0` | 0 | `QUOTE`/`PROVED` |
| 2D Z2 Wilson principal, `σ_N→σ∈(0,∞]` (report) | finite rank | yes; `t_U=0` | 0 | `QUOTE`/`PROVED` |
| 2D Z2 Wilson alternating `σ_N∈{1,2}` | finite rank | no; `t_U=0` (`(U)` holds, `(V)` fails) | 0 | `QUOTE`/`COUNTEREXAMPLE` |
| 2D SU(2) Wilson `σ_N→0` (report) | no (collapse to 0) | no (all traces `→∞`); `t_U=∞` | ∞ | `QUOTE`/`PROVED` |
| 3D Z2 deconfined `2×2×2` KS `λ=2` (report, finite matrix) | no (8 atoms at ~0) | yes finite atoms; `t_U=0` | 0 | `QUOTE`/`NUMERICAL` |
| spike family `t_c` (report) | yes | fails below `t_c`; `t_U=t_c` | `t_c` | `QUOTE`/`COUNTEREXAMPLE` |
| U(1) Poisson+cosine (Thm 4.1) | yes, injective | fails `(0,c)`; `t_U=c` | `c` | `PROVED`/`COUNTEREXAMPLE` |
| SU(2) Poisson-character (Thm 4.2) | yes, injective | fails `(0,c)`; `t_U=c` | `c` | `PROVED`/`COUNTEREXAMPLE` |
| 2D U(1) Wilson critical `β_N=N²/γ` (Thm 5.1) | yes, infinite atoms | yes; `t_U=0` | 0 | `PROVED` (Bessel bounds) |
| finite group fixed torus (Prop 4.3) | finite dim | yes all `t`; `t_U=0` | 0 | `PROVED` |
| actual 4D SU(2) principal-tuned Wilson | `OPEN` | `OPEN` | `OPEN` | **`OPEN`** |

**Consistency checks.** (i) Escape dichotomy report Thm. 2.3 is untouched: Theorem 4.1 satisfies `(P)` yet fails `(CTL)` only by failure of uniform tightness `(U)` at `t<c` (`μ_K([0,K])~e^{cK}`), exactly as report Thm. 2.2 permits. (ii) The inherited `c,δ,a_*` and 2D SU(2)/Z2 constants reproduce (`checks.log` §§0,6,7). (iii) All-L sectorwise block-spin equivariance (odd-L erratum) reproduces exactly on Z2 for `L=2..6`, `n=1..3`; no correction needed to report/036/039. (iv) No contradiction with report Prop. 2.1: its stated Schatten-`p` hypothesis is satisfied exactly when our counterexample's `t_U` falls below the target time; Corollary 2.2 supplies the missing complete proof, and Theorems 4.1-4.2 prove sharpness.

---

## 7. Ledger of claims

| # | Claim | Label | Location |
|---|---|---|---|
| 1 | HS convergence + uniform Schatten-`p` bound (`p<t`) ⇒ `Tr R_K^t→Tr R_∞^t`; repairs report Prop. 2.1 proof | `PROVED` | Lemma 2.1, Cor. 2.2 |
| 2 | Tightness exponent `t_U`, layer-cake bounds, `t_U=0⇔h_+=0`; uniform action/HS ceilings `t_U≤1,2` sharp | `PROVED` + `COUNTEREXAMPLE` | Thm 3.1, Cor. 3.2 |
| 3 | 2D U(1) gauge Poisson+cosine family: uniform `C^r` action convergence, `(P)`, injective limit, HS convergence, yet `(CTL)` fails on `(0,c)`, `t_U=c`; exact rational checks | `PROVED`/`COUNTEREXAMPLE` (2D gauge, not 4D Wilson) | Thm 4.1; checks §1 |
| 4 | 2D SU(2) gauge rational Poisson-character analogue with same obstruction (`c=1/10`) | `PROVED`/`COUNTEREXAMPLE` (2D gauge) | Thm 4.2; checks §2 |
| 5 | HS-only failure up to any `t_c<2` (`c=5/4` table) | `COUNTEREXAMPLE` | §3, checks §3 |
| 6 | Fixed finite-group fixed torus: uniform action convergence ⇒ all-`t` traces converge | `PROVED` | Prop 4.3; checks §6 |
| 7 | 2D U(1) Wilson critical principal limit `E_k=sγk²`, theta trace, exact threshold `s_*=3.1151243141…` at `γ=1`; scaling phase diagram | `PROVED` (standard Bessel bounds) / `NUMERICAL` tables | Thm 5.1; checks §5 |
| 8 | Actual 4D SU(2) principal-tuned `(CTL)_s`,`(P)`,`(FV-LIM)`,`(RG-LIM)_s` | **`OPEN`** | §0, §6 |

---

## 8. Reproducibility and files

From `the working archive`: `python3 checks.py > checks.log` (pure Python 3 stdlib, deterministic, reads no files; **99 PASS / 0 FAIL**). Sections: §0 constants; §1 U(1) Poisson+cosine exact spectrum/positivity/HS/Schatten/trends; §2 SU(2) Poisson-character rational spectrum and thresholds; §3 HS-only family; §4 layer-cake and spike/tightness tables; §5 Bessel ratio evaluation, 2D U(1) critical convergence and theta threshold, SU(2) threshold audit; §6 Z3 finite-group contrast and Z2 all-L block-spin; §7 inherited constants.

**Final one-line status.** The Schatten-tail step of `(ALIM)_s⇒(CTL)_s` is proved (`PROVED`) and sharp: uniform `C^r` action convergence, HS convergence, `(P)` and injectivity of the limit do not imply `(CTL)_s`-explicit local 2D U(1)/SU(2) gauge counterexamples have `t_U=c∈(0,1)` with divergence on `(0,c)`-while the tightness exponent theorem and a new exact 2D U(1) Wilson theta-function benchmark complete the model-class picture; actual 4D SU(2) Wilson `(CTL)_s`/`(P)`/`(FV-LIM)` remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
