# report - E1 Exploit-Recent: Hidden-holonomy pinning (Opening 17)

**Slot:** report (E1 Exploit-Recent, Opening 17) · **Date:** 2026-12-23

**Labels used strictly:** `PROVED` (exact finite algebra or elementary proof at stated finite parameters / model class), `PROVED-CONDITIONAL` (named unproved input), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (floating-point exact finite-state sums / bisection, not interval-certified), `COUNTEREXAMPLE` (in the stated toy/non-Wilson class only), `OPEN`. Every positive statement below about the cyclic-Ising ladder / row-holonomy model is a **toy-class** statement, **not** a 4D SU(2) Wilson theorem. The actual 4D SU(2) Wilson target remains `OPEN` (Clay page fetched by report as "Unsolved"; no external development closes it).

---

## 0. Verdict at a glance

| # | Claim | Label |
|---|---|---|
| 1 | **Sharpened two-wall bound.** For the 2-domain-wall sector of the cyclic-Ising ladder (`M=2m` fine rows, `n'=4`, `k=2` hidden sites/window) and the Fourier test function `f(h)=Σ_j h_j cos(2πj/m)`, `E'_4(f) ≤ (3/2)M + 12m/(m−1)` uniformly in `J_c ≥ 0`. Since `Var(f)=m/((m−1)sin²(π/m)) ≥ M²/(4π²)`, this gives `C_A^{min,(2)}(M,J_c) ≥ Var/E'_4 ≥ M/(6π²) + O(1)`. Improves report's displayed `E' ≤ 3M+O(1)` leading coefficient by 2× and its stated ratio constant `M/(16π²)` to `M/(6π²)` (and to `M/(12π²)` from report's own leading coefficient). | **PROVED** (elementary, all `J_c≥0`); finite `E'` values **NUMERICAL** |
| 2 | **Exact `J_c=0` asymptotics of the Fourier quotient.** At `J_c=0`, the one-wall conditional variance is exactly `(2/3)(a+b)²+(2/9)(a−b)²`, giving `E'_4(f)=M+O(1)` as `M→∞`; hence the Fourier Rayleigh quotient is `M/(4π²)+O(1)` (sharp leading coefficient, 4× report's stated `1/(16π²)`). | **PROVED** (elementary asymptotic); finite values **NUMERICAL** |
| 3 | **Conditional-variance algebra (`k=2` window).** With weights `(1,1,λ)/(2+λ)` on the 3 completions, equal coefficients `a=b=c` give `Var=4c²(1+5λ)/(2+λ)²`, maximized at `λ=8/5` with value `(25/9)c²`; the general 3-point support obeys `Var ≤ (|a|+|b|)² ≤ 2(a²+b²)`. One/two-wall window probabilities are `6(m−3)/(m(m−1)) ≤ 6/m` and `6/(m(m−1))`. | **PROVED** (exact rational algebra, code-verified) |
| 4 | **Exact Dobrushin-fibre identity (hidden-only chain).** For the decoupled hidden-only cyclic-Ising family (`J_c=J_v=0`, true coupling `J_h`) the single-site heat-bath Dobrushin row sum is exactly `α_0=|tanh(2J_h)|<1` for every finite `J_h` (so Dobrushin uniqueness/exponential clustering holds), while the exact fibre constant at `n'=2` is `C_A^{min}=(e^{4|J_h|}+1)/(2L)=1/[L(1−α_0)]→+∞`. | **PROVED** (exact identity; rational checks in log) |
| 5 | **Two-way Dobrushin/pinning separation (ladder toy).** (i) Hidden-only (`J_c=0`): Dobrushin contraction holds for every finite `J_h`, yet `C_A^{min}→∞` (claim 4). (ii) Path-coupled (`J_c>0, J_v=0`): at fixed `L`, `C_A^{min}` is numerically reported bounded as `J_h→∞` for every `J_c>0` (report threshold `q_c=1`; certified at `L=2`, `NUMERICAL` general `L`), yet the hidden-site single-site Dobrushin row sum tends to `1+2 tanh(2J_c)>1` as `J_h→∞` (and crosses 1 at `J_h^*(J_c)>0`). Hence ordinary single-site Dobrushin contraction neither implies nor is implied by fibre pinning. | **PROVED** (exact coefficients + asymptotic); pinning side `NUMERICAL` (certified `L=2`); grid `J_h^*(J_c)` **NUMERICAL** |
| 6 | **External comparator rStation #10 (`beta<1/9`, unrefereed AI preprint, cite only).** Verified Cor. 5.2 arithmetic: 4D link lies in 6 plaquettes with 18 distinct neighbour links, `B_\ell=6\beta≤2` (`β≤1/3`), `c_{SU(2)}=1/2 ⇒ C_{\ell\ell'}≤β/2`, row sum `α_0≤18(β/2)=9β<1 ⇒ β<1/9`; decay rate `m<ln(1/(9β))`. Independently checked rational Taylor coefficients of their vMF certificate `P(κ)=3κI_1I_2+κ²I_2²−(3/4)κ²I_1²` (all ≥0 through order 60, lowest `κ^6/128`) and `D=κI_1−4I_2` (all ≥0). Did not replay their full paper/`verify.py` or the order-80 tail majorant. | **PROVED** (arithmetic + truncated series certificate); external theorem **cited, not re-audited**; fixed spacing strong coupling only |
| 7 | **External comparator Cohen exact TV Dobrushin threshold (Zenodo 24400025/24506169 v3, CC-BY-4.0).** Derived the antipodal TV identity `TV(vMF(+βe_1),vMF(−βe_1))=L_1(β)/I_1(β)` on `S³` and evaluated the row sum `18 L_1(β)/I_1(β)` via exact rational series: at `β=1/9` it equals `0.84821558<1`; root bracket `0.13103<β_0(4)<0.13104` (Cohen prints `0.13103077…`); verified `π/24<β_0<2/15` (`18L_1/I_1(π/24)=0.99900<1`, `18L_1/I_1(2/15)=1.01754>1`); naive `18 tanh β<1` threshold is `atanh(1/18)=0.0556128`; small-β coefficient `24/π=7.639437` (`4/(3π)` per neighbour), matching rStation Remark 5.5's heuristic `β≈0.131`. | **PROVED** (series arithmetic, Simpson identity check); external root theorem **cited, computer-assisted, no human review**, fixed spacing only |
| 8 | **Actual 4D SU(2) Wilson curvature-coupling pinning / all-`f` fibre bound `(H2)_diag`.** No Wilson proof or Wilson counterexample here; all ladder exponents are toy-class; the only Wilson statements are the cited external strong-coupling TV-Dobrushin windows, far below crossover and without continuum limit or mass-gap claim. | **OPEN** |
| 9 | **Scale-uniform coupling failure (toy).** For every fixed `J_c≥0` (including `J_c>0`) and every `M`, `C_A^{min,(2)}(M,J_c)` grows at least linearly in `M` (claim 1), and for every fixed `J_c>0`, choosing `J_h=J_h(M)` with `M²e^{−4J_h}→0` embeds this into the full-support local ladder with `C_A^{min,line} ≥ M/(6π²)+O(1)→∞`. This extends the report counterexample with an improved explicit constant; it is a **row-holonomy toy ladder**, not 4D Wilson. | **PROVED-CONDITIONAL** (on the elementary report `J_h→∞` sector reduction) + **COUNTEREXAMPLE** in ladder class only |

---

## 1. Context, prior state, and integration of verified findings

### 1.1 report prior state (read-only)

- **report (Opening 12 B1):** path-coupled cyclic-Ising ladder `μ(J_h,J_c)` on `M=2m` fine rows (visible `e_k`, hidden `h_k`, `k∈Z_m`), weight `w∝exp(J_hΣ h_kh_{k+1}+J_cΣ h_k(e_k+e_{k+1}))`; fibre constant `C_A^{min,line}=1/μ_min(P_VHP_V)` with `E'_{n'}(f)=(M/n'²)Σ_x E Var(f|outside x..x+n'−1)`.
  - `J_h=0` (conditional independence given `e`): exact bound `C_A^{min,line}≤n'/M` (**PROVED**, Prop. 1, ANOVA/conditional-independence proof).
  - `J_h→∞` 2-wall sector: exact reduction to `H_2` and linear growth `C_A^{(2)}(M,J_c)≥cM` via Fourier test function; explicit stated bound `E'≤3M+O(1)` and ratio `≥M/(16π²)`; exact small tables `M=8..20` (match Sec. 2 below to <0.01).
- **report (E1):** exact closed forms in row model: pinned chain `q_h=q_v=1,q_c=q` gives `C_A^{min}=(3/4+x/(x+1)²)/L` (`n'=2`, `x=q²=e^{4J}`), `h_4(q)/L` (`n'=4`), high-`q` limit `(n'/2L)(n'+1)/(n'+2)` (certified rational LDLᵀ nullspace at sampled parameters); decoupled family B `q_h=q, q_v=q_c=1` gives `C_A^{min}=(q²+n'−1)/(2L)` for `n'=2,4`; sharp threshold `q_c=1` for boundedness as `q_h→∞`; exact TV pinning constants `δ_max=tanh(2J)/2+tanh²(2J)/4≤3/4`.
- **report (R1):** corrected report factor-2 coupling bug (`weights_cyclic` used true coupling `J/2`), showed pinned trial `f∉V` under old weights, exact finite-volume tables, staggered/Néel hidden-mode counterexample (`J_h<0`, positive path `J=1`: `C_A^{min}=0.1919, 0.7982, 32.82, 1781.71` at `J_h=0,−1,−2,−3`), small-`J_v` threshold `C_A≈4/(M²J_v²)`.
- **report/109, report/294 triage:** independently confirm the coupling erratum and pinning-not-scale-uniform warning; report lists the exact finite-volume tables, staggered and two-wall obstructions, and the `L`-growth `0.500→0.5728→0.6722` at `L=4,5,6, b=0.5`; report flags report's inherited labels and report `rt_z2gauge.py` XOR bug. Our report uses only corrected couplings and exact report/104/107/109 data.
- **report (`H2_FLUX_KILL`) core Lemmas 1-2 and Counterexamples A/B** survive in stated non-Wilson classes; exterior-visible label does not imply `f∈V` after reweighting (report audit D).

### 1.2 report verified external findings integrated

From `the working archive` (snapshot 2026-12-23 04:20Z):

- Clay page: **Unsolved** ("no proof of this property is known"). KITP committee 3rd/4th statements: an external public claim October Lean package establishes existence under standard statements but **not** unique infinite-volume limit or mass gap; 4th statement says formal theorem initially "a bit too weak", releases materials without endorsement.
- an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files): Wightman QFT from 4D Wilson lattice for all simple compact `G`, **no unique limit, no mass gap**. Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 isolated Linux rerun) and #11 (V-5 Alpöge-Sussman full build 12,589 modules, standard axioms, SU(2), subsequential, one observable, no gap) closed with those limits; Shoal says never "half solved". L. Alpöge & E. Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence file; **cite only, do not copy**) has 12,591 Lean files, SU(2), subsequential, one renormalized Lagrangian density observable, OS axioms; no gap.
- Adjacent results (not 4D pure YM): Goldstein-Guevara 3D abelian Higgs/scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) full Lean 396 files; Aronow-Lopatto 3D SU(2) continuum (Hexagon 2610.00512v1); Francescato 3D SU(2) transfer gap for `0<β≤1.80` (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0, unrefereed); Misumi arXiv:2612.00849 (`R²×T²`, 't Hooft flux); Shen arXiv:2611.39042 anisotropic semi-strong; Piazza-Shen arXiv:2610.35286 2D SU(N) LSI all couplings; Nissim arXiv:2510.22788 large-N.
- Strong-coupling comparators (fixed spacing, all strong coupling, **not weak-coupling/crossover or continuum/gap**): Shen-Zhu-Zhu CMP 2023 `β_W<1/12`; rStation #2 corner Bakry-Émery `β_W<1/8`; rStation #11 forced Hessian `β_W<9/56`; rStation #10 TV Dobrushin `β<1/9`; Cohen exact TV Dobrushin `β<β_0(4)` (this report §4).
- Conditional one-box/purity lineage (all `CLAIMED`, open inputs): Smith Zenodo 24094979, One Cube Hexagon 2610.00341v7, v4 six-author Preprints 202611.1282.v4, da Silva Jr Zenodo 25508176, SYLforge, Rémondière 24287758, George 23227070, Agience/Sessford `entroptics-mass-gap`, arhancanli/yang-mills-mass-gap (no licence; cite only; WIP threshold 0.058, "mass gap NOT proved"), an external public claim Haldane (Sept 24), Grover arXiv:2611.07400, rStation #4/#19, Yi Yu Zenodo 25530047. **No external development closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`; all remain `OPEN`.**
- 2026-27 full-claim flood (Eriksson Programme, Wirkung `ym4d-all13`, umpolungfish, FujoJTOP, etc.) and withdrawn Jacobsen arXiv:2506.00284: no independent verification; `NO-BEARING`.
- **Credit/licence constraints observed:** rStation papers are AI-generated, unrefereed, no explicit licence found → **cite URLs/authors only, do not copy**; Cohen Zenodo 24400025/24506169 v3 (2026-11-24) is CC-BY-4.0 and computer-assisted with no human review → cite and attribute, do not treat as peer-reviewed; Alpöge-Sussman no licence → cite only; an external public claim package Apache-2.0; external survey raw evidence under `the working archive`.

---

## 2. Two-domain-wall sector: sharpened finite bound and exact `J_c=0` asymptotics

### 2.1 Setup and test function

`M=2m` even, `n'=4`, `k=n'/2=2`. `S_2={h: exactly two domain walls on the m-cycle}`, `|S_2|=m(m−1)` (signed wall pairs). Sector weights `w(e,h)∝exp(J_cΣ_k h_k(e_k+e_{k+1}))`; the `h`-marginal on `S_2` is uniform and `Z_h=2^{m−2}(2cosh2J_c)^{m−2}` is independent of the wall positions (report §4.1). We use the report convention

\[
E'_{4}(f)=\frac{M}{n'^2}\sum_{x=0}^{M-1}\mathbb E\,\mathrm{Var}\big(f\mid\text{spins outside rows }x,\dots,x+3\big),
\qquad f(h)=\sum_{j=0}^{m-1}h_j\cos(2\pi j/m),
\tag{2.1}
\]

and `C_A^{(2)}(M,J_c)=sup_f Var(f)/E'_4(f)` on the `J_h→∞` 2-wall sector (`P_V` leakage negligible as `J_h→∞`, report §4.1). Exact variance (report §4.3; reproduced in `two_wall_bound.log`):

\[
\mathrm{Var}(f)=\frac{m}{(m-1)\sin^2(\pi/m)}\ge \frac{m^2}{\pi^2}=\frac{M^2}{4\pi^2}.
\tag{2.2}
\]

### 2.2 Window case analysis (`k=2`, `n'=4`)

Every `x∈{0,…,2m−1}` contains the hidden pair `(h_j,h_{j+1})` for `j=⌊x/2⌋` (each hidden pair appears twice) and `3` consecutive hidden bonds. Put `a=c_j`, `b=c_{j+1}`. The outside hidden path determines three cases (a hidden configuration on the 3 window bonds can have 0, 1 or 2 walls):

1. **0 walls in window (outside path has 2 walls).** `h` inside is forced constant by outside h; `P_x f=f` (or the active group has size one), so conditional variance is `0`.
2. **Exactly 1 wall in window.** Conditional on outside, there are three completions with `f`-values `a+b`, `b−a`, `−a−b` and weights `λ_+ , λ_1, λ_2` depending on boundary `e` bits. Probability of this event is
   \[
   p_1=\frac{3(m-3)}{\binom m2}=\frac{6(m-3)}{m(m-1)}\le \frac6m\qquad(m\ge4).
   \tag{2.3}
   \]
   For **any** three-point distribution on these values, `Var≤(max−min)²/4≤(2(|a|+|b|))²/4=(|a|+|b|)²≤2(a²+b²)`. For the exact cyclic-Ising window weights the completions have weights `(1,1,λ)` with `λ=cosh(2J_c)e^{−2J_c e_{\rm out}}`; at equal coefficients `a=b=c`,
   \[
   \mathrm{Var}_{\lambda}= \frac{4c^2(1+5\lambda)}{(2+\lambda)^2},\qquad
   \max_{\lambda\ge0}\mathrm{Var}_\lambda=\frac{25}{9}c^2\quad(\lambda=8/5),
   \tag{2.4}
   \]
   checked in exact rational arithmetic (`two_wall_bound.py` §1).
3. **2 walls in window (outside path has 0 walls).** The window has `0`-wall completions, so in the `J_h→∞` sector rule this outside group is **inactive** (`Π_x=0`, report `sector2.py`); the residual is the full `f`. Since outside h is constant and `Σ_j c_j=0`, `f=Σ_{j in window}c_j(h_j−h_{\rm out})` with `h_j−h_{\rm out}∈{0,±2}`, so `|f|≤2(|a|+|b|)` and `f²≤4(|a|+|b|)²≤8(a²+b²)`. Probability
   \[
   p_2=\frac{\binom32}{\binom m2}=\frac{6}{m(m-1)}.
   \tag{2.5}
   \]

### 2.3 Summing over windows

`c_j=cos(2πj/m)` gives `Σ_j c_j²=m/2`, hence each hidden pair counted twice in `x`:

\[
\sum_{x=0}^{2m-1}(c_j^2+c_{j+1}^2)=2\sum_{j=0}^{m-1}(c_j^2+c_{j+1}^2)
=2\cdot 2\sum_j c_j^2=2m.
\tag{2.6}
\]

Using `hscale=M/n'²=m/8` in (2.1):

- case 2 contributes `≤(m/8)·p_1·Σ_x 2(c_j²+c_{j+1}²) ≤ (m/8)(6/m)(4m)=3m = 3M/2`;
- case 3 contributes `≤(m/8)·p_2·8·Σ_x(c_j²+c_{j+1}²) = (m/8)(6/(m(m−1)))(16m)=12m/(m−1)≤16`.

Therefore, for `m≥4` (`M≥8`), **uniformly in `J_c≥0`**,

\[
E'_4(f)\le \frac32 M+\frac{12m}{m-1}\le\frac32 M+16,
\qquad
\frac{\mathrm{Var}(f)}{E'_4(f)}
\ge \frac{M^2/(4\pi^2)}{\frac32 M+16}
=\frac{M}{6\pi^2(1+32/(3M))}.
\tag{2.7}
\]

As `M→∞`, `C_A^{min,(2)}(M,J_c) ≥ M/(6π²)+O(1)` (with the explicit finite-`M` right-hand side of (2.7)). This is purely a row-holonomy toy-ladder bound; it does not assert anything about 4D Wilson.

**Comparison with report.** report eq. (4.5) proved `E'≤3M+O(1)` and stated `Var/E' ≥ M/(16π²)`. Our `E'` leading coefficient is `3/2` instead of `3` (using the average `Σcos²` and the exact 3-completion structure instead of bounding `cos²≤1` and range `≤k²` with `k=2`); the stated constant improves from `1/(16π²)` to `1/(6π²)` (and monotonicity of the finite-`M` inequality (2.7) is verified against direct sums in `two_wall_bound.log`).

### 2.4 Exact `J_c=0` asymptotic coefficient

At `J_c=0` the weights `(1,1,λ)` reduce to uniform `(1,1,1)`. For coefficients `(a,b)` the three-completion variance is exactly

\[
\mathrm{Var}_{\rm unif}(a,b)=\frac23(a+b)^2+\frac29(a-b)^2
\quad\bigl(= \frac83 c^2 \text{ at } a=b=c\bigr),
\tag{2.8}
\]

verified with `Fraction` in `two_wall_bound.py` §1. Summing the one-wall contributions exactly (case 2; case 1 zero; case 3 `≤O(1)` by (2.5) and the `|f|` bound) for `c_j=cos(2πj/m)` uses
`Σ_j(c_j+c_{j+1})²=2m cos²(π/m)`, `Σ_j(c_j−c_{j+1})²=2m sin²(π/m)`, yielding

\[
E'_{4,1}(f)
=\frac{m}{8}\,p_1\cdot 2\Big[\frac23\,2m\cos^2\frac{\pi}{m}+\frac29\,2m\sin^2\frac{\pi}{m}\Big]
=\frac{2m}{3}\frac{m-3}{m-1}\Big(1+2\cos^2\frac{\pi}{m}\Big)
=M+O(1),
\tag{2.9}
\]

and case 3 is bounded by `12m/(m−1)=O(1)`. Hence `E'_4(f)=M+O(1)` and

\[
\frac{\mathrm{Var}(f)}{E'_4(f)}=\frac{M}{4\pi^2}+O(1)
\qquad (J_c=0,\ M\to\infty).
\tag{2.10}
\]

### 2.5 Direct finite-state checks (`two_wall_bound.log`)

Independent self-contained finite-state summation (all `m(m−1)2^m` states, exact normalization, `P_x` active groups as in report `sector2.py`) reproduces report's `fourier_check` table at `J_c=0.5` to `<0.01` and satisfies (2.7):

| `J_c` | `M` | `Var(f)` | `E'_4(f)` (NUMERICAL) | `E'/M` | `Var/E'` | bound (2.7) |
|---:|---:|---:|---:|---:|---:|---:|
| 0.0 | 8 | 2.666667 | 7.11111 | 0.88889 | 0.37500 | 28.0 |
| 0.0 | 12 | 4.800000 | 12.00000 | 1.00000 | 0.40000 | 32.4 |
| 0.0 | 18 | 9.617211 | 18.67080 | 1.03727 | 0.51509 | 40.5 |
| 0.5 | 8 | 2.666667 | 6.91815 | 0.86477 | 0.38546 | 28.0 |
| 0.5 | 12 | 4.800000 | 11.27062 | 0.93922 | 0.42589 | 32.4 |
| 0.5 | 18 | 9.617211 | 17.09529 | 0.94974 | 0.56256 | 40.5 |
| 2.0 | 18 | 9.617211 | 15.05067 | 0.83615 | 0.63899 | 40.5 |

The exact optimized sector constant `C_A^{(2)}(M,J_c)` is larger (report `sector2.log`, `n'=4`, `J_c=0.5`: `0.50000, 0.57282, 0.67221, 0.77982, 0.89210, 1.00701, 1.12356` at `M=8,10,12,14,16,18,20`; at `M=18` `1.00701` vs Fourier quotient `0.56256`), so (2.7)/(2.10) are lower bounds; the sector itself grows linearly in `M`.

### 2.6 Consequence for scale-uniform coupling failure (toy, explicit)

Combining §2.3 with the report `J_h→∞` sector reduction (`sector2.py`; for fixed `M,J_c`, `liminf_{J_h→∞}C_A^{min,line}≥C_A^{(2)}` with `O(e^{−2J_h})` embedding errors) gives: for every fixed `J_c≥0` and every `M≥8`, and then choosing `J_h=J_h(M)` with `M²e^{−4J_h}→0` (e.g. `J_h=2log M`),

\[
C_A^{min,line}\big(\mu(J_h(M),J_c)\big)\ \ge\ \frac{M}{6\pi^2(1+32/(3M))}+o(1)\ \longrightarrow\ \infty .
\tag{2.11}
\]

At `J_c=0` the hidden-only family B has the sharper exact closed form `C_A^{min}=(q^2+3)/(2L)` (`n'=4`, report §2.3) which already diverges exponentially in `J_h`, consistent with `1/[L(1−α_0)]` at `n'=2` (§3). Hence **no fixed path coupling `J_c` suffices for a scale-uniform fibre bound** in this full-support finite-range ladder, even with `J_c>0`; the rare two-wall sector dominates `sup_f Var/E'` for every fixed `J_c>0` as `M→∞`. This is a toy-class `COUNTEREXAMPLE` to uniform pinning, not a Wilson result.

---

## 3. Conditional independence, exact single-site Dobrushin row sums, and two-way separation

### 3.1 Single-site heat-bath Dobrushin coefficients (exact)

For the ladder weight `w∝exp(J_hΣ h_kh_{k+1}+J_vΣ e_ke_{k+1}+J_cΣ h_k(e_k+e_{k+1}))`, a hidden site `h_k` has conditional mean `tanh(J_h(h_{k−1}+h_{k+1})+J_c(e_k+e_{k+1}))`; a visible site `e_k` has conditional mean `tanh(J_v(e_{k−1}+e_{k+1})+J_c(h_{k−1}+h_k))`. Each single-neighbour Dobrushin coefficient is the exact max over the `2³` remaining neighbour spins of `½|tanh x−tanh x'|` (`ladder_dobrushin.py`, `logs/ladder_dobrushin.log`). Row sums: `α_h=2(C_{hh}+C_{he})`, `α_e=2(C_{ee}+C_{eh})`, `α_0=max(α_h,α_e)`.

Closed-form checks (`PROVED` / exact identities verified numerically to 1e-14):

- **Hidden-only `J_c=J_v=0`:** `α_h=|tanh(2J_h)|`, `α_e=0`. Thus `α_0=|tanh(2J_h)|<1` for every finite `J_h`; the unique Gibbs state has exponential clustering by Dobrushin.
- **Path-coupled `J_v=0, J_h=0`:** `α_h=α_e=tanh(2J_c)`.
- **General `J_v=0, J_c>0`, `J_h→∞`:** exact max analysis gives `C_{hh}→½(1+tanh(2J_c))`, `C_{he}→½ tanh(2J_c)`, hence
  \[
  \alpha_h(J_h,J_c)\ \longrightarrow\ 1+2\tanh(2J_c)>1\qquad (J_h\to\infty),
  \tag{3.1}
  \]
  while `α_e=tanh(2J_c)<1` stays bounded for all `J_h`. The crossing `α_h=1` occurs at small positive `J_h^*(J_c)` (e.g. `J_h^*(0.5)≈0.0789`, `J_h^*(0.05)≈0.6002`, `J_h^*(1)≈0.00933`; grid and bisection in log). At `J_h→∞` Dobrushin fails badly even though fixed-`L` pinning (`C_A^{min}` bounded) is numerically reported for every `J_c>0` (report §3.3 threshold `q_c=1`; `NUMERICAL` general `L`, exact rational interval certificates at `L=2`).

### 3.2 Exact hidden-only identity at `n'=2`

For the decoupled hidden-only family B (`J_c=J_v=0`, `J_h` ferromagnetic; antiferromagnetic by stagger gauge equivalence `J_h↦|J_h|`), report §2.3 proves `C_A^{min}=(q^2+1)/(2L)` at `n'=2` (`q=e^{2|J_h|}`; exact rational PSD-nullspace certificates at `L=2,3`, `q=1,2,4,16`, and transfer-matrix/generator proof at `n'=2`). Substituting `α_0=\tanh(2|J_h|)=(q^2−1)/(q^2+1)` gives the exact identity

\[
1-\alpha_0=\frac{2}{q^2+1},\qquad
C_A^{min}(L,n'=2)=\frac{q^2+1}{2L}=\frac{1}{L(1-\alpha_0)}.
\tag{3.2}
\]

Exact `Fraction` checks for `L=2,3,4`, `q=2,4,16` in `ladder_dobrushin.log` confirm (3.2) identically (`5/4,17/4,257/4`, etc.). Consequently `C_A^{min}∼e^{4|J_h|}/(2L)` while `α_0→1^-`; `C_A^{min}` blows up as `1/[L(1−α_0)]`. This is the sharp finite-volume illustration that Dobrushin uniqueness/contraction at every finite coupling does **not** give a uniform fibre constant (`NC1` is a relative-energy/all-`f` statement, not an absolute mixing statement).

### 3.3 Staggered model (report) diagnostic

For the report staggered model `J_v=J_c=J=1`, `J_h=−A<0`, exact single-site row sums from `ladder_dobrushin.py`:

| `A` (`J_h=−A`) | `α_h` | `α_e` | `α_0` | report exact `C_A(M=8,n'=2)` (`NUMERICAL`) |
|---:|---:|---:|---:|---:|
| 0 | 0.964028 | 1.928055 | 1.928055 | 0.1919 |
| 0.5 | 2.284782 | 1.928055 | 2.284782 | - |
| 1 | 1.928055 | 1.928055 | 1.928055 | 0.7982 |
| 2 | 2.892083 | 1.928055 | 2.892083 | 32.82 |
| 3 | 2.927384 | 1.928055 | 2.927384 | 1781.71 |

At positive path coupling `J=1`, single-site Dobrushin is non-contractive for **all** `A≥0` tested (`α_0≥1.928>1`), and `C_A` is small (`0.1919`) at `A=0` yet explodes as the Néel mode strengthens. Thus a non-contractive Dobrushin matrix is not a certificate of fibre failure, and a contractive one is not a certificate of pinning. The correct pinning condition is the all-`f` relative-energy inequality `Var(f|c)≤C_A E'_{n'}(f)` with hidden-line conditional independence (`J_h=0` gives `C_A≤n'/M`, report Prop. 1); ordinary Dobrushin is neither necessary nor sufficient in this ladder family.

### 3.4 Summary of toy mechanism (labels)

- `PROVED`: exact coefficient formulas/identities in §§3.1-3.2 (finite-ladder algebra) and (3.1).
- `NUMERICAL`: grid values `α_h(J_h,J_c)`, crossings `J_h^*(J_c)`, staggered table, report `C_A` values (float exact-state linear algebra from report, not interval-certified).
- `COUNTEREXAMPLE` (ladder/toy class only): two-way separation between Dobrushin contraction and fibre pinning; not an actual-Wilson counterexample.

---

## 4. External TV-Dobrushin comparators: hypotheses and constants verified

Both external items concern single-link heat-bath TV Dobrushin uniqueness at **fixed lattice spacing and strong coupling**; neither addresses continuum, weak coupling, or the mass gap. Neither is imported as a 4D Wilson estimate for `E/H1/H2/P`.

### 4.1 rStation #10 (`claude_ospina_2`, 2026-12-04, unrefereed AI preprint, no explicit licence → cite only)

Paper: *Explicit Dobrushin estimates for Wilson-type lattice gauge actions with bounded remainders in four dimensions…*, rStation paper #10 (`https://rstation.ai/problems/yang_mills/papers`, 2026-12-04; raw `the working archive`). Claims: Theorem A comparison/remainders; Lemma 5.1 vMF variance `Var_{P_b}(⟨u,e⟩)≤1/4` on `S³`; Theorem B mixed-action majorant `C_{\ell\ell'}≤c_G e^{r_\ell}B_{\ell\ell'}+Σ_X∥Φ_X∥'` with `c_{SU(2)}=1/2`, `sup_\ell B_\ell≤2`; Cor. 5.2 pure SU(2) Wilson `β<1/9`.

**Independent checks performed (`dobrushin_audit.py`, `logs/dobrushin_audit.log`):**

- 4D link incidence enumerated on the infinite hypercubic lattice: exactly `6=2(d−1)` plaquettes contain a link, `18=6(d−1)` distinct neighbour links share one of those plaquettes, and pairwise plaquette intersections are the link itself (no neighbour double-counted). Hence `B_\ell=6β`, `B_{\ell\ell'}=β`, and `B_\ell≤2 ⇔ β≤1/3`.
- Cor. 5.2 algebra: `C_{\ell\ell'}≤(1/2)β`, `α_0≤18·(β/2)=9β`, so `α_0<1 ⇔ β<1/9`; at `β=1/9`, `9β=1` exactly; cluster decay rate `m<ln(1/(9β))` for `β<1/9`. Also checked Theorem A naive `tanh` route would give only `18tanhβ<1 ⇔ β<atanh(1/18)=0.0556128`, so the vMF covariance lemma genuinely improves the constant.
- vMF Lemma 5.1 certificate: exact rational Taylor series (Fraction) of `P(κ)=3κI_1I_2+κ²I_2²−(3/4)κ²I_1²` and `D(κ)=κI_1−4I_2` through order 60 have **all coefficients ≥0**; `P` starts at `κ^6` with coefficient `1/128`, `D` starts at `κ^4/48`. This independently corroborates the coefficientwise positivity mechanism (rStation states up to order 80 with tail majorant `≤2.5·10^{−33}` at `κ=2`; we did **not** re-run their tail majorant or full 97-check script). Thus Lemma 5.1's polynomial check is `PROVED` to order 60 only; the full external theorem is cited, not re-audited.
- External status: fixed-spacing strong coupling, no continuum/mass-gap claim; `CLAIMED` externally, unrefereed; cite only (no explicit licence found).

### 4.2 Cohen exact TV-Dobrushin threshold (A. R. Cohen, Zenodo `24400025`/record `24506169`, v3 2026-11-24, CC-BY-4.0; computer-assisted, no human review)

Paper: *The exact threshold of the total-variation Dobrushin criterion for SU(2) lattice Yang-Mills theory in dimensions three and higher*, `https://zenodo.org/records/24506169` (v3 DOI `10.5281/zenodo.24506169`; abstract fetched via `webfetch`, untrusted data). Claims: for SU(2) Wilson action `exp((β/2)Σ_p tr U_p)` on `Z^d`, `d≥3`, for `0≤β≤2/(5(d−1))` the single-link TV Dobrushin row sum equals `6(d−1)L_1(β)/I_1(β)` with worst neighbour configuration an antipodal pair of staples; criterion holds iff `β<β_0(d)`, unique root of `6(d−1)L_1/I_1=1`, with `π/(8(d−1))<β_0(d)<2/(5(d−1))`; `β_0(4)=0.13103077…`. `L_1` is modified Struve, `I_1` modified Bessel; `exp((β/2)Σ tr U_p)` coincides with our campaign normalization `β_W=β` (`exp((β_W/2)ReTr U_p)` on SU(2), `tr=ReTr`).

**Independent checks performed (`dobrushin_audit.py`):**

- **Antipodal TV identity (canonical geometry):** On `S³` with `x=⟨u,e_1⟩∈[−1,1]`, the vMF density is `ρ_±(x)=sqrt(1−x²)e^{±βx}/Z`, `Z=∫_{−1}^1 sqrt(1−x²)e^{βx}dx=πI_1(β)/β`; and `L_1(β)=(2β/π)∫_0^1 sqrt(1−x²)sinh(βx)dx`. Hence
  \[
  \mathrm{TV}(P_{+\beta e_1},P_{-\beta e_1})
  =\frac12\int_{-1}^1|\rho_+-\rho_-|dx
  =\frac{L_1(\beta)}{I_1(\beta)}.
  \tag{4.1}
  \]
  Verified by direct Simpson quadrature against the exact rational series at `β=0.05,0.2,0.5,1.0` (max difference `2.1·10^{−7}`; log). This confirms the per-neighbour antipodal coefficient `L_1/I_1` and the `6(d−1)` row-sum normalization `18L_1/I_1` in `d=4`.
- **Exact rational series evaluation:** `L_1(β)=Σ_{k≥0}(β/2)^{2k+2}/(Γ(k+3/2)Γ(k+5/2))` written with rational factorial coefficients and rational π interval `[3.14159…950, +10^{−50}]`; `I_1(β)=(β/2)Σ(β/2)^{2k}/(k!(k+1)!)`. Truncated with explicit geometric tail bound. Results:
  - small-β coefficient: `18·(4/(3π))β = (24/π)β`, `24/π=7.6394372684` (per neighbour `4/(3π)=0.4244131816`);
  - `β=1/9`: `18L_1/I_1 ∈ [0.84821558397, 0.84821558397]` (to displayed 11 decimals; rigorous interval) `<1`; hence rStation's `β<1/9` is sound but not sharp;
  - `β=2/15`: `18L_1/I_1≈1.0175366>1`; `β=13103/100000≈0.13103`: `0.99999413<1`; `β=13104/100000=0.13104`: `1.00007029>1`; certified bracket `β_0(4)∈(0.13103,0.13104)`, matching Cohen's `0.13103077…`;
  - `β=π/24` evaluated with rational π interval: `18L_1/I_1≈0.99900164<1`; hence `β_0(4)>π/24=0.1308997` and `<2/15=0.1333333`, verifying Cohen's stated bracket;
  - naive `18tanhβ<1` threshold: `atanh(1/18)=0.0556128176`.
- **Comparison table (4D SU(2) Wilson, fixed spacing, all strong coupling; not continuum/gap):**

| Window/method | Constant | Value | Status |
|---|---|---:|---|
| Shen-Zhu-Zhu (CMP 2023) BE/LSI | `β_W<1/12` | 0.083333 | peer-reviewed, cited |
| rStation #10 Cor. 5.2 TV Dobrushin | `β<1/9` | 0.111111 | unrefereed AI preprint, arithmetic verified here |
| Cohen v3 exact TV Dobrushin root | `β<β_0(4)` | 0.13103… | computer-assisted, CC-BY-4.0, root bracket verified |
| rStation #2 corner Bakry-Émery | `β_W<1/8` | 0.125000 | unrefereed AI preprint, cited |
| rStation #11 forced Hessian | `β_W<9/56` | 0.160714 | unrefereed AI preprint, cited |

- rStation #10 Remark 5.5 notes that the exact small-β coefficient behaves as `(4/(3π))β≈0.4244β` and "the method would reach about `β≈0.131` (numerical, asymptotic; not a theorem)"; our certified Cohen-series root bracket `(0.13103,0.13104)` is consistent with that heuristic, while rStation's proved `1/9` is a conservative bound.
- External status: Cohen's file carries CC-BY-4.0; computer-assisted with Lean-checked isolated facts and two arithmetic checkers, **no human review of the main proofs**; fixed lattice spacing, strong coupling only, no continuum limit or mass-gap claim. Cite Cohen, Zenodo v3, and do not treat as peer-reviewed.

### 4.3 What the external comparators do and do not supply

- They supply **verified fixed-spacing strong-coupling uniqueness/clustering constants** and a clean benchmark for TV Dobrushin arithmetic (`9β` vs exact `18L_1/I_1`), plus a concrete demonstration that better single-link covariance control changes the constant from `1/9` to `0.13103`.
- They do **not** supply any weak-coupling/crossover bound, any 4D continuum theorem, any all-`f` fibre constant `C_A`, or any input to `E/H1/H2/P`; their window is far below the numerical crossover and explicitly conditioned on strong coupling (`sup B_\ell≤2`; `β≤2/15`).

---

## 5. Consumer-chain implications, scope, and open problems

1. **Positive toy pinning lemma remains conditional independence:** `J_h=0` gives `C_A^{min,line}≤n'/M` (report Prop. 1; `PROVED` in the ladder model). It is a proof template (ANOVA/conditional variance contraction), not a Wilson input; in actual 4D Wilson plaquettes couple hidden links so hidden-line conditional independence fails.
2. **No ordinary Dobrushin shortcut:** §§3.1-3.3 show in the ladder family that single-site Dobrushin contraction can hold while `C_A^{min}` diverges exponentially (hidden-only), and can fail (`α_h>1`) while fixed-volume fibre pinning holds (`J_c>0`, `J_h` large). Thus an actual-Wilson pinning proof must control **all** fibre modes via the relative-energy inequality `Var(f|c)≤C_A E'_{n'}(f)` (NC1) plus summable `C_B` loss (NC2), and cannot substitute either "Dobrushin unique ⇒ pinned" or "Dobrushin fails ⇒ unpinned". The circularity guard of report/109 (assuming an intermediate-law gap/confinement input to prove pinning and then deriving the gap) remains in force.
3. **Rare sectors are decisive:** our §2 bound makes explicit that for every fixed `J_c≥0`, the two-wall sector's `C_A^{(2)}(M,J_c)` is `≥M/(6π²)+O(1)` (and at `J_c=0` the Fourier quotient is exactly `M/(4π²)+O(1)`). This extends the report negative result with a sharper, fully elementary constant and matches the `L`-growth warning of report. In 4D Wilson the analogue would be a transverse vortex sheet/centre-vortex pair; controlling its cost is precisely the missing Wilson-specific inequality, and none of this report proves or refutes it.
4. **Actual-Wilson status:** Wilson curvature-coupling pinning, `(H2)_diag`, `(X_avg)`, `(BP)`, existence `E`, UV/continuum steps, and the Clay mass gap remain `OPEN`. No claim here is a 4D SU(2) Wilson proof, reduction, or counterexample; all ladder statements are `PROVED`/`NUMERICAL` in the stated toy class only, and external strong-coupling claims are cited comparators, not inputs.
5. **OPEN items suggested by this slot:**
   - Prove or refute uniform-in-`J_c` scale bound `sup_{M,J_h,J_c>0} C_A^{min,line}<∞` in the path-coupled cyclic-Ising ladder (report numerics suggest `sup=∞`; our `M≥c(J_c)M` proves `sup_M` unbounded for every fixed `J_c≥0`, and the Fourier asymptotic slope is `≥1/(6π²)>0` uniformly in `J_c≥0`, while the full optimized slope is `NUMERICAL` up to `M=20`).
   - Determine exact large-`M` optimized slope `lim_{M→∞} C_A^{(2)}(M,J_c)/M` for `k=2` and `J_c` (we have Fourier lower bound `1/(6π²)≈0.0169` uniformly, exact `1/(4π²)≈0.0253` at `J_c=0`, numerical optimized values up to `≈0.0562` at `J_c=0.5,M=20`).
   - Lift the ladder/cube-conditional variance testbed to the full 2D Z2 Wilson row-holonomy model and then 4D `C_A^{min}` including staggered fine-plaquette modes (report/107 warn the worst actual small-torus mode is a staggered short-wavelength mode, not a hidden winding line); this is beyond this slot and remains `OPEN`.

---

## 6. Files and reproducibility

All code pure Python 3 stdlib, deterministic; all outputs in `the working archive`:

| File | Purpose |
|---|---|
| `REPORT.md` | this report |
| `dobrushin_audit.py`, `logs/dobrushin_audit.log` | exact rational/interval audit of rStation #10 Cor. 5.2 & vMF certificate, Cohen exact TV-Dobrushin root bracket & formula, antipodal TV Simpson identity check (exits 0: `ALL DOBRUSHIN AUDIT CHECKS PASSED`) |
| `ladder_dobrushin.py`, `logs/ladder_dobrushin.log` | exact single-site heat-bath Dobrushin coefficients/row sums, hidden-only identity (3.2), path-coupled limit (3.1), crossings, staggered table (exits 0: `ALL LADDER DOBRUSHIN CHECKS PASSED`) |
| `two_wall_bound.py`, `logs/two_wall_bound.log` | exact variance algebra, window probabilities, direct finite-state `E'_4(f)` for `M=8..18` at `J_c=0,0.05,0.5,2.0`, bound (2.7) check, report cross-check (`ALL TWO-WALL BOUND CHECKS PASSED`, ~14 s) |
| `explore_twowall.py` | exploratory full-vs-h-only restriction check (diagnostic only, not used for bounds); `C_full=0.57282` vs `C_h-only=0.39147` at `M=10,J_c=0.5`; `0.67221` vs `0.64577` at `M=12` |
| `fetch_cohen.py` | failed Zenodo API fetch helper (HTTP 403 via urllib); metadata obtained via `webfetch` of `https://zenodo.org/records/24506169` (untrusted data, cited) |

Reproduce from `[redacted]/yang-mills/the working archive`:
`python3 dobrushin_audit.py`; `python3 ladder_dobrushin.py`; `python3 two_wall_bound.py`.

**Scope disclaimer.** Cyclic-Ising ladder / row-holonomy results are toy-class; the only actual-Wilson statements in this report are the cited external strong-coupling TV-Dobrushin windows (fixed spacing, no continuum gap). No actual 4D SU(2) Wilson theorem, top-tier/a candidate result closure, or counterexample is claimed. All external sources (rStation, Cohen, Shoal, an external public claim, Alpöge-Sussman, KITP, Clay, etc.) are credited with URLs/DOIs/commits/licences as listed in §§1.2 and 4; unlicensed material was not copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
