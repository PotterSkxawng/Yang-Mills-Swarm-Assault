# Bessel-recurrence Wilson rigidity and explicit positive non-Wilson defect laws

**Slot:** report (E2 Exploit-Bridge) · **Opening 27:** Intermediate-law classification and Wilson rigidity
**Date:** 2026-12-23 · **Work dir / all writes:** `[redacted]/yang-mills/[internal archive]`
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `QUOTE`, `OPEN`.

---

## 0. Verdict at a glance

1. **R11 question "does `W_n(r)=0` for all `n≥1` force the Wilson curve `r_n=I_{n+1}(β)/I_1(β)`?" is answered NO, by an explicit positive rational counterexample family (`PROVED`, `COUNTEREXAMPLE`).** For every `A∈[0,1/25]` and sign `ε=±1`,
   \[
   \mu_A \;=\; A\,\nu_c\;+\;(1-A)\,\bigl(1+\varepsilon\sqrt{\tfrac{3A}{2(1-A)}}\;2\chi_1(\theta)\bigr)\,dU,
   \qquad \nu_c=\tfrac12(\delta_1+\delta_{-1}),
   \]
   is a positive central probability measure on SU(2) whose character ratios `r_n=E_{\mu_A}[\chi_n]/(n+1)` satisfy **`W_n(r)=0` for every `n≥1`**, yet `r_2=A<1` and the law is **not Wilson** for every `A>0`. At the rational corner `A=1/25`, `ε=+1`:
   \[
   \mu \;=\;\tfrac1{25}\,\nu_c+\tfrac{24}{25}\,(1+\cos\theta)\,dU,\qquad
   r_0=1,\quad r_1=\tfrac6{25},\quad r_2=\tfrac1{25},\quad r_3=0,\quad r_4=\tfrac1{25},\quad r_5=0,\ldots
   \]
   (`r_{2k}=1/25` for `k≥1`, `r_{2k+1}=0` for `k≥1`). All `W_n` vanish **exactly in rational arithmetic** for all `n` (`W_1=W_2=W_3=0` by hand, `n≥4` by the 2-periodic alternating pattern). This refutes naive Wilson-curve rigidity and refutes using the range `2/3<r_2/r_1^2<1` (report's `κ_W`) as a sufficient Wilson separator: here `κ=2/(3(1-A))∈(2/3,25/36]`.

2. **Positive rigidity theorem (`PROVED`).** If `r_0=1`, `|r_n|≤1`, `r_n≠0` for all `n≥1`, and `W_n(r)=0` for all `n≥1`, then either
   (i) `r_n = I_{n+1}(β)/I_1(β)` for a unique `β∈R\{0}` (positive Wilson weight `e^{β\cosθ}`; `β<0` is the reflected law), or
   (ii) `r_n = a+(1-a)(-1)^n` with `a≠1/2` (center-supported law `aδ_1+(1-a)δ_{-1}`, `r_even=1`).
   The remaining `a=1/2` center law has `r_odd=0`, and its Haar-like zero sequence `r_n=0` (`n≥1`) is the `β=0` (Haar) Wilson limit. **Mechanism (`PROVED`):** telescoping `W_n=0` gives the fixed-parameter Bessel recurrence `r_n-r_{n+2}=c(n+2)r_{n+1}` with `c=2/β`; boundedness kills the `K`-Bessel mode (which grows factorially), leaving only `I_{n+1}(β)`.

3. **Zero-tail structural lemma (`PROVED` for the stated no-branching class; general multi-zero orbits `OPEN`).** At the first zero `r_m=0` (`m≥2`, `r_1,…,r_{m-1}≠0`), `W_{m-1}=0` forces `r_{m+1}=r_{m-1}` and `W_m=0` is automatic. If the zero tail does not branch again (`r_{m+2j}=0`, `r_{m+2j+1}=r_{m-1}` for all `j≥0`), then positivity via the limit theorem `r_n→a+b(-1)^n` (`a=μ({1})`, `b=μ({-1})`) forces:
   - `m` **even is impossible** (`A=r_{m-1}=0` contradicting first-zero);
   - `m` **odd**: `A:=r_{m-1}>0`, `μ=Aν_c+(1-A)μ'` with `μ'` a probability measure whose character ratios vanish for `n≥m-1`, hence `μ'` has the finite trigonometric-polynomial density `1+Σ_{n=1}^{m-2}(n+1)r'_nχ_n(θ)≥0`, and only the finite equations `W_1,…,W_{m-2}` remain. This is an exact classification of the defect sector.
   - For `m=3` the system has the **exact closed-form solution** `A∈(0,1/25]`, `r'_1=±√(3A/(2(1-A)))`, positivity `|r'_1|≤1/4` equivalent to `A≤1/25`; sharp corner `A=1/25` above. `NUMERICAL` Newton continuation also finds a positive `m=5` branch born at Haar (`A≈0.0027`, `r_3≈0.017`, min density `≈0.073`; root residual `<1e-13`; not certified here).

4. **Finite truncation never suffices (`PROVED`).** For every `N≥1` and `β>0`, the positive non-Wilson density `w_β+εχ_{N+3}` with `0<|ε|<e^{-β}/(N+4)` (possible since `|χ_n|≤n+1` and `w_β≥e^{-β}>0`) has the same ratios `r_1,…,r_{N+2}` as Wilson, hence satisfies `W_1=…=W_N=0` exactly, with `W_{N+1}≠0` (since `W_{N+1}` depends linearly on `r_{N+3}` with coefficient `(N+2)r_{N+2}≠0`). So `W_n=0` for all `n` is an infinite-order condition.

5. **2D character-RG / U(1) / cyclic / UV separation (`PROVED` germs + `QUOTE`/`NUMERICAL`).** Wilson satisfies all `W_n=0`. With our normalization `W_1=2\tilde W_1` (`\tilde W_1` of report), the 2D character-RG rung-1 law `r_n^{(1)}=r_n(β)^4` violates `W_1` with `W_1=(19/884736)β^8+O(β^{10})≠0` (equivalently `\tilde W_1=(19/1769472)β^8+…`, `QUOTE` report, re-derived) and violates `W_2` first at `β^{16}` with positive coefficient `111/(64·24^8)=37/2348273369088≈1.5756×10^{-11}` (`PROVED` leading term by inspection of `r_n∼β^n/(2^n n!)`); both are non-Wilson germs. U(1) Wilson satisfies its analogue `r_{n-1}-r_{n+1}=(2n/κ)r_n`; U(1) Villain `e^{-n^2/2κ}` and cyclic `Z_q` heat laws violate it (`QUOTE`/`NUMERICAL` report). **Crucial new caveat:** vanishing of all `W_n` is not a complete Wilson separator if atoms at the center `±I` are allowed (Theorem in §2-§3). It *would* be complete for **atomless-at-center** laws if general multi-zero branching were excluded; actual blocked Wilson single-plaquette marginals are positive-density (atomless) so the obstruction is invisible to them, but this classification still cannot close `(H2)` (it constrains only the single-plaquette marginal, not multi-plaquette couplings).

6. **UV positivity boundary re-read.** The fixed-cutoff character density `q_N(θ;β)` first loses positivity at finite `β_fail(N)` (report/151: `β_fail(4)=3.0381, 8=4.6284, 12=6.3257, 20=9.8048, 32=15.0929`; `N_pos(β)∼2.24β`) because the infinite Wilson ratios tend to `1`, the `δ_1` center boundary. The new defect family shows a second, **measure-positivity** boundary: the `m=3` branch emerges from Haar at `A→0` (`r_1∼±√(3A/2)`) and terminates at `A=1/25` where the residual density `1+4s_1\cosθ` touches zero at `θ=π` (or `0`). Beyond `1/25` `W_n=0` still has formal sequences but positivity of `μ'` fails. This is the exact positivity boundary of the `W_n`-defect variety.

---

## 1. Setup, conventions, and exact identity

Central class function on SU(2): `χ_n(\cosθ)=U_n(\cosθ)=\sin((n+1)θ)/\sinθ`, `d_n=n+1`, orthonormal `∫_0^π χ_n² (2/π)\sin²θ\,dθ=1`. For a central probability measure `μ`, let `c_n=∫χ_n\,dμ/(n+1)` (`c_0=1`) and `r_n=c_n= E_μ[χ_n]/(n+1)`, `r_0=1` (`QUOTE` report/149 conventions). Then `|r_n|≤1`.

Define (`QUOTE` report, eq. (2.2); our `W_n` has the same zero locus):
\[
W_n(r) := (n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}),\qquad n\ge1.
\]
For Wilson `r_n=I_{n+1}(β)/I_1(β)`, the Bessel recurrence `I_{ν-1}-I_{ν+1}=(2ν/β)I_ν` (`ν=n+1`) gives `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` and hence `W_n=0` identically for all `n≥1,β` (`PROVED`). Note `W_1=2[r_1(r_1-r_3)-(3/2)r_2(1-r_2)]`.

---

## 2. Rigidity theorem for zero-free sequences (`PROVED`)

**Theorem 1.** Let `(r_n)_{n≥0}` be real with `r_0=1`, `|r_n|≤1`, `r_n≠0` for all `n≥1`, and `W_n(r)=0` for all `n≥1`. Then exactly one of:
(a) `r_n=I_{n+1}(β)/I_1(β)` for a unique `β∈R\{0}`;
(b) `r_n=a+(1-a)(-1)^n` for a unique `a∈[0,1]\{1/2}`.

*Proof.* Put `Δ_n=r_n-r_{n+2}`. `W_n=0` is `(n+1)r_nΔ_n=(n+2)r_{n+1}Δ_{n-1}`. Since `r_n≠0` for all `n≥1`, define `c:=Δ_0/(2r_1)` (if `r_1=0`, see below). Induction on `n` gives `Δ_n=c(n+2)r_{n+1}` for every `n≥0`: base `n=0`; if true for `n-1`, `W_n` divides by `(n+1)r_n≠0` and yields it for `n`. If `r_1=0`, `W_1=-(3/2)r_2(1-r_2)=0`, so `r_2∈{0,1}`; `r_2=1` (with `r_1=0`) forces `a=1/2`, whose `r_odd≡0` contradicts `r_n≠0`; `r_2=0` together with `W_2,W_3,…` forces `r_n=0` for all `n≥1` by induction (`W_n` reduces to `-(n+2)r_{n+1}^2=0`), again contradicting zero-freeness. Hence `r_1≠0`.

If `c=0`, then `r_{n+2}=r_n` for all `n≥0`, so `r_{2k}=r_0=1` and `r_{2k+1}=r_1`, which is (b) with `a=(1+r_1)/2≠1/2`. If `c≠0`, set `β=2/c`. Then `r_n-r_{n+2}=(2(n+2)/β)r_{n+1}` for all `n≥0`. The two-dimensional solution space in `n` is spanned by `I_{n+1}(β)` and `g_n(β)` where for `β>0`, `g_n(β)=(-1)^nK_{n+1}(β)` satisfies the same recurrence (and for `β<0` use the sign-reflection symmetry `r_n↦(-1)^nr_n`, under which every `W_n` is invariant). Indeed `I` satisfies it by the Bessel recurrence with `ν=n+2`; `K` satisfies `K_{ν-1}-K_{ν+1}=-(2ν/β)K_ν`, and the `(-1)^n` flips the sign. As `n→∞` for fixed `β>0`, `|g_n(β)|=K_{n+1}(β)∼\tfrac12\Gamma(n+1)(β/2)^{-(n+1)}→∞`, while `|r_n|≤1`; hence the `g`-coefficient is `0`. Thus `r_n=A I_{n+1}(β)`; `r_0=1` gives `A=1/I_1(β)`, so (a). Uniqueness of `β`: `β>0` gives `r_1>0`, `β<0` gives `r_1<0`, and `I_2/I_1` is strictly increasing on `(0,∞)` (ratio `I_{n+1}/I_n` increases; standard Bessel ratio monotonicity, or direct from `I_2/I_1=(I_2/I_1)` series positivity). ∎

*(Remark: if `r_1=0,r_2=0` zero-freeness fails and the all-zero sequence is Haar, the `β→0` limit of (a); it satisfies all `W_n=0`.)*

---

## 3. The zero branch and explicit positive counterexamples (`PROVED` / `COUNTEREXAMPLE`)

### 3.1 First-zero structural lemma

Let `m≥2` be the smallest index with `r_m=0` (`r_1,…,r_{m-1}≠0`; `r_1=0` was handled in Theorem 1). Then:
- From `W_{m-1}=0`: `m r_{m-1}Δ_{m-1}=(m+1)r_mΔ_{m-2}=0`, hence `Δ_{m-1}=0` and **`r_{m+1}=r_{m-1}`**. (`W_m=0` is then `0=0`.)
- `W_{m+1}=0` reads `(m+2)r_{m+1}(r_{m+1}-r_{m+3})=(m+3)r_{m+2}(r_m-r_{m+2})=-(m+3)r_{m+2}^2`.
- **No-branching tail:** suppose `r_{m+2j}=0` and `r_{m+2j+1}=r_{m-1}` for all `j≥0` (one checks inductively that `W_n=0` for all `n≥m` then holds automatically for the alternating `0,A` pattern, `A=r_{m-1}`). Positivity plus `r_n→a+b(-1)^n` (`a=μ({1}), b=μ({-1})`, limit theorem by dominated convergence since `|χ_n|/(n+1)≤1` and `χ_n(θ)/(n+1)→0` on `(0,π)`) gives:
  - if `m` is even, the even-ratio limit is `0=a+b` and odd limit `A=a-b`; `a,b≥0` forces `A=0`, contradicting `r_{m-1}≠0`;
  - if `m` is odd, even limit `A=a+b`, odd limit `0=a-b`, so `a=b=A/2`, `A>0`; subtracting the center measure `Aν_c=(A/2)(δ_1+δ_{-1})` leaves a positive probability `μ'=(μ-Aν_c)/(1-A)` whose character ratios vanish for all `n≥m-1` (since `ν_c` has ratios `1` even, `0` odd). Completeness of characters then gives `μ'` the density `f'(θ)=1+Σ_{n=1}^{m-2}(n+1)r'_nχ_n(θ)≥0` w.r.t. Haar; only `W_1,…,W_{m-2}` remain, and `r_n=A{\bf1}_{n\ even}+(1-A)r'_n` for `n≥1` with `r'_{m-1}=r'_{m}=…=0`.
- **Status of general non-branching/all bounded solutions:** if `r_{m+2}≠0`, the segment until the next zero satisfies a Bessel recurrence with parameter `β'=-2(m+2)r_{m-1}/r_{m+2}`; a zero-free infinite tail is impossible by the sign argument `x=r_{m+2}/r_{m-1}=I_{m+3}(β')/I_{m+2}(β')` (the two sides have opposite signs for every `x≠0`). Multi-zero branching orbits with infinitely many resets were not classified here (`OPEN`); they are irrelevant to the explicit counterexample and to Theorem 1.

### 3.2 Exact `m=3` defect family (`PROVED`)

For `m=3`, `m-2=1`. Unknowns `A∈(0,1)`, `s:=r'_1`; `r_1=(1-A)s`, `r_2=A`, `r_3=0`, `r_n=A` even / `0` odd for `n≥2`. `W_1=0` is
\[
r_1^2=\tfrac32 A(1-A)\iff s^2=\frac{3A}{2(1-A)}.
\]
The residual density is `f'=1+2sχ_1=1+4s\cosθ≥0` for all `θ` iff `|s|≤1/4`. Hence
\[
\frac{3A}{2(1-A)}\le\frac1{16}\iff 24A\le1-A\iff A\le\frac1{25}.
\]
At `A=1/25`, `s=±1/4`, `r_1=±6/25`; the density `1±cosθ` vanishes at `θ=π` (resp. `0`). For every `A∈(0,1/25]`, `W_n=0` for all `n≥1` (verified exactly at the rational corner, and algebraically for all `n≥4` by the alternating tail). This is a **positive rational family of non-Wilson solutions** of the all-order Bessel-recurrence system. `κ=r_2/r_1^2=2/(3(1-A))∈(2/3,25/36]` lies strictly inside the Wilson range `(2/3,1)` of report, so neither `W_n≡0` nor `κ` in the Wilson interval is sufficient for Wilsonness on general central laws.

### 3.3 Higher odd zero `m=5` (`NUMERICAL`)

Unknowns `A`, `s_1,s_2,s_3` (`r_n=A{\bf1}_{n even}+(1-A)s_n`, `n=1,2,3`; `r_4=A`, `r_5=0`, `r_6=A`, …). Solving `W_1=W_2=W_3=0` by Newton continuation from Haar (`A↓0`, `r_n∼A^{n/4}`) gives a positive branch with `s_2,s_3≠0`: e.g. at `A=0.0027`, `s≈(0.35910,0.08698,0.01711)`, `r_2≈0.08943`, `r_3≈0.01706`, sampled `min f'≈0.073>0`, residual `<1e-13`. This supports a proliferation of defect branches for odd `m≥3`; only `m=3` is certified here.

---

## 4. Finite truncation, 2D character-RG, and separation from Wilson tails

1. **Finite truncation (`PROVED`).** For any `N≥1`, `β>0`, `f=w_β+εχ_{N+3}` is strictly positive for `|ε|<e^{-β}/(N+4)` because `|χ_{N+3}|≤N+4`, `w_β≥e^{-β}`. Since `{χ_n}` are orthonormal for `dU`, `c_n(f)=c_n^W` for `n≤N+2` and `c_{N+3}(f)=c_{N+3}^W+ε`, while `c_0` is unchanged (`∫χ_{N+3}=0`). Hence `r_1,…,r_{N+2}` equal Wilson ratios: `W_1=…=W_N=0`. But `W_{N+1}` is affine-linear in `r_{N+3}` with coefficient `(N+2)r_{N+2}≠0` (all other terms involve `r_1..r_{N+2}`), while `r_{N+3}` changes by `ε/c_0`; so `W_{N+1}≠0`. Thus every finite truncation admits non-Wilson positive solutions; infinite order is necessary. (Echoes the UV truncation obstruction of report §4: finite-character closures are not uniform; here the mechanism is moment perturbation at high character.)
2. **2D character-RG rung 1 (`PROVED` germ leading orders + `QUOTE` report).** `r_n^{(1)}=r_n(β)^4` is a positive central law (4-fold convolution). `W_1=(19/884736)β^8+O(β^{10})` (`\tilde W_1=W_1/2=(19/1769472)β^8+…`, `QUOTE` report; leading check `r_1∼β/4`, `r_2∼β^2/24`: `1/4^8-3/(2·24^4)=19/1769472` for `\tilde W_1`). Leading `W_2`: with `r_n∼β^n/(2^n n!)`, `3r_2^8-4r_3^4r_1^4` gives
   \[
   W_2(r^{(1)})=\frac{111}{64\cdot24^8}\beta^{16}+O(\beta^{18})
   =\frac{37}{2348273369088}\beta^{16}+O(\beta^{18})>0
   \]
   (`PROVED` leading coefficient; sign positive). Hence the rung-1 law violates `W_1` and `W_2` and is non-Wilson as a formal germ; `W_n(r^{(1)})` nonzero already at `β^8`.
3. **U(1)/cyclic (`QUOTE`/`NUMERICAL` report).** U(1) Wilson `r_n=I_n(κ)/I_0(κ)` satisfies `r_{n-1}-r_{n+1}=(2n/κ)r_n`; U(1) Villain `r_n=e^{-n^2/(2κ)}` and cyclic `Z_q` heat kernels violate the `n=1` recurrence (`R_1(κ)=1-e^{-2/κ}-(2/κ)e^{-1/(2κ)}≠0`; table in report §2.3). The SU(2) and U(1) recurrences have different coefficients (`n+1` vs `n`), reflecting `χ_n(center)`/dimension `n+1`; no cross-group transfer of the rigidity proof without adapting the weight.
4. **Non-Wilson tail separation.** Limit theorem `r_n→a+b(-1)^n`: Wilson (`0<|β|<∞`) has `a=b=0` and super-exponential decay `I_{n+1}/I_1`; center-supported laws have `a+b=1` (`r_even=1`); the `W_n`-defect family has `b=0, a=A/2>0`, i.e. exactly the center atomic sector. Thus the tail of a positive `W_n`-solution is either zero (Wilson/Haar) or the center-atom signature `(A,0)` on even/odd indices. For actual blocked Wilson single-plaquette marginals (positive smooth density, no central atoms) this defect does not occur.

---

## 5. Bridge to adjacent openings / consumer chains (what downstream target moves)

| Downstream target | What this report establishes | What it does **not** do |
|---|---|---|
| **R11 / Opening 27 target P1** ("prove or refute `W_n=0 ∀n ⇒ Wilson`") | **Refuted in general** by explicit rational positive `m=3` family §3.2; **proved** on zero-free sequences (Theorem 1) and structurally classified for no-branching zero tails §3.1. `W_n` is an infinite-order invariant; finite truncations always admit non-Wilson positive solutions §4.1. | General multi-zero bounded orbits `OPEN`; no claim of full classification of all positive solutions. |
| **Opening 17 / 12 intermediate-law `(H2)` classification** (report/150/151/154; report R11) | Corrects any reading of `W_1=0`/`κ∈(2/3,1)` as a complete Wilson discriminator on arbitrary central laws; gives exact defect template `Aν_c+(1-A)μ'` and sharp constant budget `0<A≤1/25`, `|r_1|≤6/25`, center atom mass `A/2≤1/50`, residual density floor `1-4|s|≥0`. Actual blocked single-plaquette marginals are atomless positive-density, so *if* a bounded-lattice law is known to be atomless at center and satisfies `W_n=0` all `n`, its single-plaquette marginal is Wilson (modulo multi-zero caveat). | Does not prove `(H2)`, does not control multi-plaquette couplings or intermediate laws `μ^{(j)}` in `S(n_j,n_{j-1};C_A,C_B)`, does not touch the mass-gap routeI inputs `(F),(X),(D),(P)` or the crossover. |
| **Opening 27 UV positivity boundary** | Two distinct boundaries: fixed-`N` character truncation `β_fail(N)` (`N_pos∼2.24β`, quoted report/151) and the exact `W_n`-defect measure-positivity boundary `A=1/25` where `1±cosθ` hits zero. Sharp rational corner `A=1/25` (`μ=(1/25)ν_c+(24/25)(1+\cosθ)dU`) is an exact test vector. | Not a 4D lattice UV cutoff theorem; no continuum claim. |
| **report `κ_W` invariant** | Explicit `W_n`-defect laws have `κ∈(2/3,25/36]⊂(2/3,1)`, so `κ` alone (or together with all `W_n`) does not separate Wilson from positive center-atomic laws. | Does not affect report's proof that actual Wilson `κ∈(2/3,1)` nor its P-family classification (`κ_j→0`, certified rungs). |
| **Pinning / hidden-holonomy sector (Opening 12/17/27)** | The `W_n` defect requires a **central atom** (`Aν_c`); this is an exact, extremal "hidden center" mode with explicit mass budget. Blocked Wilson has no such atom; pinning of non-path holonomies remains the real Wilson-specific requirement. | Does not prove pinning for actual 4D SU(2) or any uniform fibre margin. |
| **2D character-RG / external comparisons** | Rung-1 `W_1,W_2` exact leading germs (`19/884736 β^8`, `37/2348273369088 β^{16}`; `W_1=2\tilde W_1`), positivity of rung laws exact. External 2D SU(N) all-coupling LSI (Piazza-Shen arXiv:2610.35286, `CLAIMED` external), Francescato 3D SU(2) certified seeds (Hexagon `2612.00919v3`/`2612.03348v2`, `CLAIMED` unrefereed, not 4D), Misumi `2612.00849` R²×T² flux, Shen `2611.39042` anisotropic, Nissim `2510.22788` U(N) large-N are analogues only; none supplies a 4D `W_n` rigidity or intermediate-law theorem. | No external result is promoted to actual 4D SU(2) Wilson input. |

**Transferable lemma (usable by other slots).** *Bessel-recurrence rigidity lemma.* Let `μ` be a central probability measure on SU(2) with `r_n=E_μ[χ_n]/(n+1)`. If `r_n≠0` for all `n≥1` and `W_n(r)=0` for all `n≥1`, then `μ` is either a Wilson single-plaquette law `e^{β\cosθ}dU/Z_1(β)` (`β∈R\{0}`) or is supported on the center `{±I}`. Consequently, for any central law with no zero character ratio and no mass at `±I`, the single-plaquette Bessel-recurrence identities determine the law completely. The hypothesis `r_n≠0` is sharp: explicit positive laws with `r_3=0` satisfy all `W_n=0` (`§3.2`).

---

## 6. Reproducible checks and files (all in `[internal archive]`)

| file | content |
|---|---|
| `REPORT.md` | this report |
| `checks_rigidity.py` | pure-stdlib exact `Fraction` + interval checks: Wilson `W_1..W_20` identically zero through β²⁰ series; exact rational defect corner `A=1/25` `W_n=0` for `n=1..200` and positivity moment-matrix PSD; `W_2(r^4)` leading coefficient; finite-truncation perturbation verification; κ ranges; U(1) Villain/cyclic residual table |
| `psd.py` | pure-stdlib Chebyshev-U moment conversion and Jacobi PSD check used for independent positivity certificates |
| `verify_defect_m3.py`, `explore_m5.py`, `m5rand.py`, `explore_rigidity.py`, `explore2.py` | exploratory/verification scripts (m=3 rational family checks and m=5 Newton probe; exploratory m=5 script had long loops, run `m5rand.py` for fast probe) |
| `logs/` (if present) | captured outputs; regenerate by `python3 checks_rigidity.py` |

**Hand-verifiable certificates.**
- Wilson identity: Bessel recurrence §1 (`PROVED`).
- Rational defect corner: `r=(1,6/25,1/25,0,1/25,0,…)`. `W_1=2[(6/25)^2-(3/2)(1/25)(24/25)]=2[36/625-36/625]=0`; `W_2=W_3=0` directly; `n≥4` by period-2 tail; `μ=(1/25)\nu_c+(24/25)(1+\cosθ)dU≥0` gives `E[χ_1]=(24/25)(1/2)`, `E[χ_{2k}]=(1/25)(2k+1)`, `E[χ_{2k+1}]=0` (`k≥1`) hence `r_n` as displayed. `PROVED` / `COUNTEREXAMPLE`.
- `m=3` family: `s^2=3A/(2(1-A))`, positivity iff `A≤1/25`; `PROVED`.
- `W_2(r^4)` leading coefficient: `37/2348273369088=111/(64·24^8)>0`; `PROVED` leading order. `W_1(r^4)=19/884736 β^8+…`.
- `m=5` positive branch: `NUMERICAL` (`A≈0.0027`, min density `≈0.073`, residual `<1e-13`; not interval-certified).

---

## 7. OPEN items / blockers

1. **Full classification of bounded positive solutions with multiple zero resets** (`r_{m+2}≠0` branches with further zeros) remains `OPEN`; our theorem covers zero-free sequences and the no-branching 2-periodic zero tail (which contains all explicit examples).
2. **Rigorous interval certification of the `m=5` (and higher odd `m`) defect branches** and their maximal `A` positivity thresholds: `OPEN` (numerical only here).
3. **Actual 4D SU(2) Wilson `(H2)_diag`, intermediate-law all-`f` bounds, pinning/curvature lemmas, mass-gap route `E`, continuum mass gap:** unchanged `OPEN`. Nothing here is a 4D Wilson proof or counterexample; the defect law is a central single-plaquette measure, not shown to arise as a blocked 4D Wilson marginal and has atoms (actual blocked marginals are atomless positive densities).
4. **Tooling note:** the shell/REA environment restarted several times during this slot; the numerical outputs quoted above (`verify_defect_m3.py`, `m5rand.py`) were obtained before the final restart. `checks_rigidity.py` is written for deterministic regeneration; logs may be missing if shell was unavailable at close.

---

## 8. Credit ledger (external, quoted/adapted only)

- Internal predecessors: report (`W_n` definition, Wilson identities, 2D rung `19/1769472`, U(1)/cyclic table), report (`κ_W∈(2/3,1)`, P-family classification, UV thresholds), report (strict `N_pos`, `C_B` trial bounds), report (errata/opening map), report (R11 card), report (consumer-chain audit); report intermediate-laws character RG; report.
- External (via report survey, `[internal archive]`, snapshot 2026-12-23): Francescato 3D SU(2) Wilson Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0, unrefereed `CLAIMED`); Misumi arXiv:2612.00849 (SU(2) on R²×T² with 't Hooft flux, `CLAIMED`); Shen arXiv:2611.39042 (anisotropic semi-strong couplings, `CLAIMED`); Nissim arXiv:2510.22788 (U(N) 't Hooft large-N, `CLAIMED`); Piazza-Shen arXiv:2610.35286 (2D SU(N) volume-uniform LSI all couplings, `CLAIMED`); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0, 3D abelian Higgs, not pure 4D YM); OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; context only, no gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11. None of these external results is independently replayed here; all are `CLAIMED` context only and not used as 4D inputs.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
