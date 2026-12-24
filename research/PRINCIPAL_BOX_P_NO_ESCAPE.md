# Principal-box `(P)_s` / no-escape: atom dichotomy, 2D positive-gauge concentration no-partial-escape, finite-time non-identifiability, and the 4D obstruction

## Integrator card

| Field | Entry |
|---|---|
| **Exact claims / labels** | (1) **Atom-dichotomy theorem** (`PROVED` under inherited `(CTL)_s`): sector atom numbers `k_e ∈ {0,1,…,∞}`; `(P)_s ⇔ k_e=∞` all `e`; finite-`k_e` escape characterization; `k_e = lim_{t↓0}L_{e,∞}^{(s)}(t)`; `(B_tun)+(CTL)_s` is consistent with `k=0`, every finite `k`, and `k=∞`. (2) **2D positive-gauge concentration / no-partial-escape theorem** (`PROVED`, exact 2D gauge scope): explicit `E_j ≤ C_j E_{\rm ref}` bounds for 2D U(1) and SU(2) gauge with nonnegative character coefficients; finite nonzero atom count is impossible in the continuous groups (atoms are `0` or `∞`); 2D `Z_q` principal limit has exactly `q-1` atoms; fixed-coupling 2D Wilson is total escape `k=0`. (3) **Tensor-product finite-atom escape witness** (`PROVED`, abstract/tensor model class, exact rational; **not** a 4D local Wilson action): finite `k` atoms coexist with `(CTL)` all `t`, `(U*)`, `t_U=0`, and uniform Schatten-`p` bounds for all `p>0`. (4) **Finite-time non-identifiability of atom number** (`PROVED`, abstract positive trace-class, exact rational): identical trace at `t=1` (and at `t=1,2` with a finite-multiplicity family) for finite-`k` and infinite-atom families satisfying all ideal tightness/Schatten hypotheses. (5) **Actual 4D SU(2) principal-tuned `(P)_s`: `OPEN`** - exact obstruction map, no toy-to-Wilson promotion. |
| **Scope** | Theorems 1 and 4 are exact statements about positive spectra / positive trace-class operators under inherited `(CTL)_s` or abstract hypotheses. Theorem 2 is an exact 2D compact-gauge transfer-operator theorem (U(1), SU(2), with a finite-group comparison), **not** 4D SU(2) Wilson. Proposition 3 is a positive tensor-product transfer family built from a 2D `Z_q` factor and a fixed-coupling 2D SU(2) factor; it is **not** a 4D local gauge action. Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)` and Smith `E` remain `OPEN`. No top-tier/a candidate result/Clay claim. |
| **Constants** | `c = 1/8192 = 2^{-13} = 1.220703125×10^{-4}`; `δ = e^c−1 = 1.220777633837710765×10^{-4}`; `a_* = log(1/δ) = 9.010852311502157…`; `log 2 / c = 5678.3…`; pinning margin `(32/63)^8/64 = 6.9230179388×10^{-5} < c` (exact rational). All re-checked in `checks.py`. |
| **Files** | `REPORT.md` (this note); `checks.py` (pure Python 3 stdlib, deterministic, no file reads); `checks.log` (**89 PASS / 0 FAIL**). |
| **One-line public summary** | Atom-count dichotomy and 2D positive-gauge no-partial-escape theorems sharpen the `(P)_s`/no-escape alternatives, while finite-time and tensor-product witnesses show what cannot decide actual 4D Wilson `(P)_s`. |
| **Opening exploited** | Seed principal-box finite-group finite-atom `Z_q` principal theorem; tightness exponent `t_U` and 2D U(1)/SU(2) UV-tail counterexamples; counting-function no-escape criterion; Laplace reconstruction/atom dichotomy and arithmetic-progression/Müntz-Blaschke tightness theorems. |
| **Ledger item moved** | **C02-L2** (actual-Wilson `(P)_s` / no-escape / infinite-atom alternatives): status `OPEN → OPEN (sharpened)` - exact atom dichotomy, exact 2D no-partial-escape theorem, exact finite-time/tensor-product obstructions, and the precise missing 4D density-of-states input; actual-Wilson `(P)_s` not proved or refuted. This route is independent of the `(CTL)_s` proof lane (`C02-L1`) and does not restate it. |

---

## 0. Verdict at a glance

1. **Exact atom dichotomy for `(P)_s` under `(CTL)_s` (Theorem 1, `PROVED`).** For each centre sector `e`, `(CTL)_s` gives a unique `k_e ∈ Z_{≥0}∪{∞}` (the atom number of the limit measure `ν_e`). `(P)_s` in sector `e` holds iff `k_e=∞`; if `k_e=k<∞`, the first `k` levels converge finitely and every higher ordered level escapes to `+∞` (finite-`k` escape). Operationally `k_e = lim_{t↓0}L_{e,∞}^{(s)}(t) = lim_{M→∞}ν_e([0,M])`, with `L_{e,N}(M)→ν_e([0,M])` at continuity points. Under `(CTL)_s∧(B_tun)` at the same `s`, `θ_∞(s)≤δ` and `E_{e,j}^{∞}≥log(j/δ)/s` for `j≤k_e`, yet `k_e=0`, any finite `k_e≥1`, and `k_e=∞` are all consistent (explicit spectral families in §2). Thus `(B_tun)` does not decide the atom-number alternative.

2. **New 2D positive-gauge concentration / no-partial-escape theorem (Theorem 2, `PROVED`, 2D gauge scope).** For 2D U(1) gauge with an even nonnegative weight `w_N` having nonnegative Fourier coefficients, or 2D SU(2) gauge with a nonnegative central weight `w_N` having nonnegative character coefficients (all Wilson weights `e^{β cosθ}` qualify), on a spatial circle of length `L_N=2T_N` with `T_N→∞` and normalized character eigenvalues `q_j^{(N)}`, the energies `E_j^{(N)}=-N L_N\log q_j^{(N)}` obey:
   - U(1): `E_1^{(N)}≤M` along a tail/subsequence ⇒ `E_k^{(N)}≤2k²M` for every fixed `k≥1` (eventually); explicit constant `2k²`.
   - SU(2): `E_{1/2}^{(N)}≤M` ⇒ `E_j^{(N)}≤4d_j²M` for every fixed spin `j` (`d_j=2j+1`); neutral `E_1^{(N)}≤M` ⇒ `E_j^{(N)}≤6d_j²M` for every fixed integer spin `j≥1`.
   - Consequently, under `(CTL)_s`, **no sector of a continuous 2D positive gauge transfer operator can have finite nonzero atom count**: `k_e∈{0,∞}`. The mechanism is a character-domination inequality (Lemmas A-B, proved with elementary Taylor/trigonometric bounds and verified on grids). For 2D `Z_q`, all `q-1` modes are shallow together, recovering the exact `q-1` finite atoms; for fixed-coupling 2D U(1)/SU(2) Wilson all fixed levels escape (`k=0`). The theorem is 2D and does **not** transfer to actual 4D Wilson.

3. **What survives in higher dimensions / tensor products (Proposition 3, `PROVED`, abstract/tensor class).** A finite-atom positive transfer family tensored with a total-escape positive family keeps `(CTL)` at every `t`, finite nonzero atom count, `(U*)`/`t_U=0`, and uniform Schatten-`p` bounds for every `p>0`. We realize this exactly from two legitimate 2D gauge transfer factors: `Z_2` principal-tuned (one finite atom limit) tensor fixed-coupling 2D SU(2) Wilson total escape. Limit trace `=1+e^{-4t}` (one excited atom at `E=4`), while all other fixed levels escape. This is a positive transfer/operator witness, not a 4D local Wilson action; it proves that positivity + Schatten/tightness + 2D gauge factorization do not force `(P)`/no-escape.

4. **Finite-time traces do not determine the atom number (Theorem 4, `PROVED`, abstract exact rational).** Families `A` (one atom `E=log 2`) and `B` (infinite distinct atoms `E_j=j\log 2`, `j≥2`) have identical exact trace at `t=1`: `L_A(1)=L_B(1)=1/2`, and differ at `t=2` (`1/4` vs `1/12`). Both satisfy `(CTL)` (constant limits) at every `t>0`, `(U*)`, `t_U=0`, and uniform Schatten-`p` bounds for every `p>0`, yet have finite vs infinite atom count. For `t=1,2`, `A'` with three copies of `r=1/6` matches `B` at both times (`1/2, 1/12`) with finite vs infinite atom count. Hence no finite-time trace data package decides `(P)_s`; infinite-time/analytic or genuine density-of-states input is required.

5. **Actual 4D SU(2) Wilson `(P)_s` remains `OPEN` (sharp obstruction).** The 2D proof of Theorem 2 uses that the one-time-step transfer operator on a spatial circle is convolution on class functions of one compact holonomy; the 4D Wilson transfer operator acts on gauge-invariant functions of `O(N³)` spatial links and is not a compact-group convolution. Theorem 1 reduces actual-Wilson `(P)_s` under `(CTL)_s` to an infinite-atom/density-of-states statement (`lim_{M→∞}liminf_N n_{e,N}(M)=∞` in every sector) or equivalently to ruling out finite-`k` escape and total escape. No unconditional actual-Wilson route is known; Proposition 3/Theorem 4 show that `(B_tun)`, all-`p` Schatten bounds, `t_U=0`, and finite-time traces cannot substitute. The exact missing 4D input is named in §6.

---

## 1. Inherited setting (finite-`N` dictionary)

Fix `s>0`, lattice spacing `a_N=1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`, spatial lattice torus side `2T_N`, principal-tuned coupling `β_N`. Let `R_{N,s}=T_{N,s}/\|T_{N,s}\|` be the normalized positive trace-class Wilson transfer operator on gauge-invariant spatial wavefunctions, decomposed into centre sectors `e∈Z_2^3`, with ordered excited levels `E_{e,j}^{(N,s)}≥0` (`j≥j_e`, `j_0=1`, `j_e=0` for `e≠0`). Put
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
\theta_N(s):=\sum_e L_{e,N}^{(s)}(s_N),\qquad
X_N(s):=\log\bigl(1+\theta_N(s)\bigr).
\]
`(CTL)_s`: for every `e` and every `t>0`, `L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)<∞`.
`(P)_s`: for every `e,j`, `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` (finite ordered limit, no escape).
`(B_tun)`: `∃s>0 ∃N_0 ∀N≥N_0: X_N(s)≤c=1/8192`.

We use three inherited facts, quoted with credit: (i) under `(CTL)_s`, for each sector there is a unique purely atomic locally finite counting measure `ν_e=Σ_{j=1}^{k_e}δ_{E_{e,j}^{(\infty,s)}}` with integer multiplicities and no finite accumulation point, ordered extended-real convergence, and `L_{e,∞}^{(s)}(t)=∫e^{-tE}dν_e` (Laplace reconstruction); (ii) `L_{e,N}^{(s)}(M)→ν_e([0,M])` at continuity points `M` of `ν_e`, so `(P)_s` is equivalent to `lim_{M→∞}lim_N n_{e,N}(M)=∞` in every sector (counting criterion); (iii) `(P)_s` and `(CTL)_s` are logically independent, and `(CTL)_s` alone gives an analytic limit trace on `(0,∞)` (Müntz-Szász/Blaschke propagation). The present note does not reprove `(CTL)_s`; all uses of `(CTL)_s` below are explicit hypotheses.

**Scope warning (repeated because it is load-bearing).** For the actual 4D SU(2) Wilson family, `(CTL)_s` and `(P)_s` are both `OPEN`. Every unconditional theorem below is either (a) a conditional statement "assuming `(CTL)_s`" about positive spectra, (b) an exact 2D gauge transfer-operator theorem, or (c) an abstract positive trace-class / tensor-product witness. None is an actual 4D Wilson proof or counterexample.

---

## 2. Theorem 1 - Atom dichotomy and `(B_tun)` blindness to atom number

### Theorem 1 (`PROVED`; positive spectrum under inherited `(CTL)_s`)

Assume `(CTL)_s` for a spectral family as in §1. For each sector `e∈Z_2^3` there is a unique
\[
k_e\in\mathbb Z_{\ge0}\cup\{\infty\}
\]
such that:

1. **Limit trace and atom count.** `L_{e,\infty}^{(s)}(t)=Σ_{j=1}^{k_e}e^{-tE_{e,j}^{(\infty,s)}}` for all `t>0`, with finite multiplicities, `0≤E_{e,1}^{∞}≤E_{e,2}^{∞}≤…`, each finite when `k_e=∞`, and
   \[
   k_e=\lim_{t\downarrow0}L_{e,\infty}^{(s)}(t)\in[0,\infty],\qquad
   k_e=\lim_{M\to\infty}\nu_e([0,M]),
   \]
   with `L_{e,N}^{(s)}(M)→ν_e([0,M])` for every continuity point `M` of `ν_e`.
2. **Equivalence with `(P)_s`.** `(P)_s` holds in sector `e` iff `k_e=∞`. If `k_e=k<∞`, then `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for `j≤k` and `E_{e,j}^{(N,s)}→+∞` for every `j>k` (finite-`k` escape; `k=0` is total escape). In particular
   \[
   (P)_s\iff k_e=\infty\ \forall e,\qquad
   (FV\text{-}LIM)_s\text{ at the cubic box}\iff (CTL)_s\ \wedge\ k_e=\infty\ \forall e.
   \]
3. **Trace at the box time.** Under `(CTL)_s`, `X_N(s)→X_{\rm cont}(s)=log(1+Σ_e Σ_{j=1}^{k_e}e^{-sE_{e,j}^{(\infty,s)}})`, finite; total escape `k_e=0` gives `X_cont(s)=0`.
4. **`(B_tun)` constraints.** If `(CTL)_s` holds and `(B_tun)` holds at the same `s`, then `θ_∞(s):=Σ_e L_{e,∞}^{(s)}(s)≤δ=e^c−1`, and for every `e` and `1≤j≤k_e`:
   \[
   E_{e,j}^{(\infty,s)}\ge \frac{\log(j/\delta)}{s}>0.
   \]
   In particular no zero-energy excited atom survives in a `(B_tun)` box (already a known corollary), and `X_cont(s)≤c`.
5. **Blindness of `(B_tun)` to the atom alternative.** For every fixed `s>0` and every `m∈Z_{\ge0}∪{∞}` there is an abstract positive spectrum family satisfying `(CTL)_s` and `(B_tun)` at `s` with total excited limit atom count `m`; explicitly, with `θ=δ/2<c`:
   - `m=0`: vacuum-only escape (`L_∞=0`, `X_cont=0<c`).
   - `0<m<∞`: a constant limit with `m` atoms of energy `E_j=log(2m/δ)/s` (so `Σ_{j=1}^m e^{-sE_j}=δ/2`) plus escaping levels `j>m`; `X_cont=log(1+δ/2)<c`.
   - `m=∞`: `E_j=log(4/δ)/s+j\log 2/s` (`j=0,1,…`), so `e^{-sE_j}=(δ/4)2^{-j}`, `Σ_{j≥0}e^{-sE_j}=δ/2`, `X_cont=log(1+δ/2)<c`.
   All three satisfy `(CTL)_s` at every `t>0` (the `m=0` and finite-`m` escaping tails contribute `o(1)` to `L_N(t)`).

### Proof

Items 1-3 follow directly from the inherited Laplace reconstruction and counting criterion quoted in §1; we spell out the `k_e` limits. If `k_e<∞`, then `L_{e,∞}(t)=Σ_{j=1}^{k_e}e^{-tE_j}` and as `t↓0` each term tends to `1`, giving limit `k_e`. If `k_e=∞`, then for every `K`, `liminf_{t↓0}L_{e,∞}(t)≥lim_{t↓0}Σ_{j=1}^{K}e^{-tE_j}=K`, hence the limit is `∞`. The measure limit is immediate from `ν_e([0,M])=#\{j:E_j≤M\}↑k_e`. Item 2 is the definition of ordered finite limits plus local finiteness: if `k_e<∞`, an extended-real monotone sequence with only `k_e` finite atoms must have `E_{e,k_e+1}^{(N)}→∞`; if `k_e=∞`, every fixed `j` is below the `j`-th finite atom, so no escape. Item 3 is finite-`N` `X_N(s)=log(1+θ_N(s))` with shifted-time trace convergence. Item 4: `X_N(s)→X_cont(s)≤c` implies `θ_∞(s)≤e^c−1=δ`, and `j e^{-sE_{e,j}}≤Σ_{i=1}^j e^{-sE_{e,i}}≤θ_∞(s)≤δ`. Item 5 is verified by direct geometric sums; the escaping tails vanish because `e^{-tE_{e,j}^{(N)}}→0` for each fixed `j` and are dominated by a convergent sum (choose `E_{N,j}=\log N+j` for `j>m`; then the tail is `≤N^{-t}e^{-t}/(1-e^{-t})→0`). ∎

**Interpretation for C02-L2.** Under `(CTL)_s`, the alternatives for `(P)_s` are exactly: every sector has `k_e=∞` (`(P)` holds; no escape), or at least one sector has finite `k_e` (finite-`k` escape or total escape). `(B_tun)` alone gives only an energy floor and `θ`-budget; it is compatible with all atom counts. The remaining question for actual Wilson is therefore purely a **density-of-states / no-escape** question, not a box-time trace-budget question.

---

## 3. Theorem 2 - Positive-gauge concentration and no-partial-escape in 2D

### 3.1 Character domination lemmas (`PROVED`)

For `SU(2)` use class angle `θ∈[0,π]`, characters `χ_j(θ)=sin(d_jθ)/sinθ`, `d_j=2j+1∈Z_{\ge1}`, with continuous limits `χ_j(0)=d_j`, `χ_j(π)=d_j(-1)^{d_j+1}` (i.e. `+d_j` for odd `d_j`, `-d_j` for even). Note `|χ_j(θ)|≤d_j`, `χ_0=1`, `χ_{1/2}=2cosθ`, and `χ_1=1+2cos2θ`.

**Lemma A (`SU(2)` flux-reference domination).** For every `d∈Z_{\ge2}` and every `θ∈[0,π]`,
\[
d-\chi_j(\theta)\le d^3\bigl(2-\chi_{1/2}(\theta)\bigr)=d^3(2-2\cos\theta).
\]

*Proof.* Let `R(θ)=(d-\sin(dθ)/\sinθ)/(2-2\cosθ)` for `θ∈(0,π]`, with `θ=π` by continuity. For `θ∈[π/2,π]`, denominator `≥2` and numerator `≤2d≤2d³`, so `R≤d³`. For `θ∈(0,π/2]`, use `sinθ≥2θ/π` and the Taylor bound `|\sin x-x|≤x³/6`:
\[
|\sin(dθ)-d\sinθ|\le \frac{(dθ)^3}{6}+\frac{dθ^3}{6}=\frac{(d^3+d)θ^3}{6},
\]
so `|d-χ_j(θ)|≤(d³+d)πθ²/12`. Also `2-2cosθ=4sin²(θ/2)≥4θ²/π²` (since `sin x≥2x/π` for `x∈[0,π/2]`). Hence
\[
R(\theta)\le \frac{(d^3+d)\pi^3}{48}\le \frac{(22/7)^3}{48}\Bigl(1+\frac1{d^2}\Bigr)d^3
<0.65\cdot 1.25\,d^3<d^3.
\]
At `θ=0` the quotient is the limit `d(d²-1)/6≤d³`. ∎

**Lemma B (`SU(2)` neutral-reference domination).** For every odd `d∈Z_{\ge3}` and every `θ∈[0,π]`,
\[
d-\chi_j(\theta)\le d^3\bigl(3-\chi_1(\theta)\bigr)=4d^3\sin^2\theta.
\]

*Proof.* Let `B(θ)=4sin²θ`. For `θ∈[π/4,3π/4]`, `B≥2` and numerator `≤2d≤2d³≤d³B`. For `θ∈(0,π/4]`, `sinθ≥(2√2/π)θ`, so the same Taylor bound gives `|d-χ_j|≤(d³+d)πθ²/(12√2)`, while `B≥4(8θ²/π²)=32θ²/π²`; hence the quotient is at most `(d³+d)π³/(384√2)<0.06·(1+1/d²)d³<d³`. For `θ∈[3π/4,π)`, `d` odd gives `χ_j(π-u)=χ_j(u)` and `B(π-u)=B(u)`, reducing to `u=π-θ∈(0,π/4]`. ∎

**Lemma C (`U(1)` domination).** For every integer `k≥1` and `θ∈[0,2π]`:
\[
1-\cos(kθ)\le k^2(1-\cosθ),
\]
since `1-\cos(kθ)=2\sin²(kθ/2)≤k²·2\sin²(θ/2)`.

All three lemmas are verified numerically on dense grids in `checks.log` §2 (observed maximum quotient-to-bound ratios: Lemma A `0.166242`, Lemma B `0.041570`, U(1) ratio `1.000000`).

### 3.2 Theorem 2 - No-partial-escape for 2D positive gauge (`PROVED`, 2D gauge scope)

**Setting.** Consider 2D lattice gauge on a spatial circle of `L_N=2T_N` links with `T_N=⌊Ns⌋→∞`, time extent `T_N`, and one-step transfer operator on gauge-invariant spatial states. We consider two classes:

- **(U(1))** compact gauge group `U(1)`, plaquette weight `w_N(e^{iθ})≥0` continuous and even, with Fourier coefficients `\hat w_N(k)=∫w_N(e^{iθ})e^{-ikθ}dθ/(2π)≥0` and `\hat w_N(0)>0`. Put `q_k^{(N)}:=\hat w_N(k)/\hat w_N(0)∈[0,1]`. The normalized transfer operator on the spatial circle has eigenvalues `(q_k^{(N)})^{L_N}` (`k∈Z`, `q_{-k}=q_k`; multiplicity `2` for `k≥1`), and continuum energies
  \[
  E_k^{(N,s)}:=-N\log\bigl((q_k^{(N)})^{L_N}\bigr)=-N L_N\log q_k^{(N)}\in[0,\infty].
  \]
- **(SU(2))** compact gauge group `SU(2)`, plaquette weight `w_N(g)≥0` continuous central class function with character coefficients `c_j^{(N)}=∫w_N\overline{χ_j}dg≥0`, `c_0^{(N)}>0`; put `q_j^{(N)}:=c_j^{(N)}/(d_j c_0^{(N)})∈[0,1]` for spins `j∈½Z_{\ge0}`. The normalized transfer operator on gauge-invariant class functions has eigenvalues `(q_j^{(N)})^{L_N}` (one per spin `j`), and energies `E_j^{(N,s)}:=-N L_N\log q_j^{(N)}`. (For the Wilson weight `w_N(g)=e^{β_N\cosθ}`, `q_j^{(N)}=I_{2j+1}(β_N)/I_1(β_N)`; this is the standard 2D SU(2) principal-box transfer operator.)

**Theorem 2.** In either class:

1. **(U(1) propagation and no finite nonzero atoms).** For every fixed `k≥2` and `M<∞`, there is `N_0(k,M)` such that for all `N≥N_0`, `E_1^{(N,s)}≤M` implies `E_k^{(N,s)}≤2k^2M`. Consequently, if `(CTL)_s` holds and the spectral measure has an atom limit with `k_e=k` in `{1,2,…}`, then `E_1^{(N)}` bounded forces `E_{k+1}^{(N)}≤2(k+1)^2M` bounded for all large `N`, contradicting the finite-`k` escape requirement `E_{k+1}^{(N)}→∞`. Hence under `(CTL)_s` the U(1) atom number is `k∈{0,∞}`.
2. **(SU(2) flux/neutral propagation and no finite nonzero atoms).** For every fixed spin `j` and `M<∞` there is `N_0(j,M)` such that for `N≥N_0`:
   - if `E_{1/2}^{(N,s)}≤M`, then `E_j^{(N,s)}≤4d_j^2M` for every fixed spin `j` (both flux half-integer and neutral integer);
   - if the neutral spin-1 energy `E_1^{(N,s)}≤M`, then `E_j^{(N,s)}≤6d_j^2M` for every fixed integer spin `j≥1`.
   Hence under `(CTL)_s` neither sector can have a finite nonzero atom count: `k_e∈{0,∞}` for `e=0,1`. Moreover, if the flux sector has a finite atom (so `E_{1/2}` bounded), then all fixed spins of both sectors are bounded, so both sectors have infinitely many atoms.
3. **(Finite-group comparison).** For `Z_q` (finitely many characters `m=1,…,q-1`, all `d=1`), if the fundamental `q_1^{(N)}≥1-ε_N` with `ε_N=O(1/N²)`, Lemma C gives `1-q_m^{(N)}≤m²ε_N`, so all `q-1` modes are shallow at the same `O(1/N²)` rate. In the principal-tuned `Z_q` family this is exactly the known `q-1`-atom finite limit; no other finite atom count occurs in that family.
4. **(Fixed-coupling escape).** For 2D U(1) or SU(2) Wilson at any fixed `β>0` (not principal-tuned), every `q_k^{(N)}` is a fixed number `<1`, so `E_k^{(N)}=-N L_N\log q_k^{(N)}→∞` for every fixed `k`; all excited traces tend to `0` and `(CTL)_s` holds with `k=0` (total escape). This is an exact continuous-group 2D Wilson escape mechanism, with `(P)` failing and `(B_tun)` trivially satisfied for any `s`; it is outside principal tuning and is not 4D.

**Proof of Theorem 2.** Let `dP_N=w_N(g)dg/c_0^{(N)}` be the normalized probability measure (for U(1), `dθ/(2π)` with density `w_N/\hat w_N(0)`). Then `∫χ_j\,dP_N=q_j^{(N)}` (with `χ_k=\cos kθ` for U(1)).

*U(1):* Put `ε_N:=1-q_1^{(N)}`. Then `∫(1-\cosθ)\,dP_N=ε_N`. By Lemma C, `1-q_k^{(N)}=∫(1-\cos kθ)\,dP_N≤k²ε_N`. Also `E_1^{(N)}=-N L_N\log q_1^{(N)}≥N L_N(1-q_1^{(N)})=N L_N ε_N` because `-\log q≥1-q`. If `E_1^{(N)}≤M`, then `ε_N≤M/(N L_N)`. For fixed `k`, choose `N≥N_0` such that `k²M/(N L_N)≤1/2`. Then `1-q_k^{(N)}≤1/2`, so `-\log q_k^{(N)}≤2(1-q_k^{(N)})≤2k²ε_N`; therefore
\[
E_k^{(N)}=-N L_N\log q_k^{(N)}≤2k²N L_N ε_N≤2k² E_1^{(N)}≤2k²M.
\]
The contradiction with finite-`k` escape is as in the statement: if `k_e=k∈{1,2,…}` and `(CTL)_s` holds, then `E_1^{(N)}→E_1^∞<∞` (so bounded by some `M` for all large `N`) while `E_{k+1}^{(N)}→∞`; the propagation bound gives `limsup_N E_{k+1}^{(N)}≤2(k+1)²M<∞`, contradiction. The same argument rules out `k_e=k` with the reference level being any fixed atom? In U(1) all modes are in one chain; `E_1` is the first level and is finite for every `k_e≥1` (if `k_e≥1`, the first atom exists at finite energy), so the contradiction applies for every finite positive `k_e`. ∎

*SU(2):* Let `dP_N=w_N\,dg/c_0^{(N)}`, a central probability measure on `SU(2)`. Then `∫χ_j\,dP_N=q_j^{(N)}` and for any fixed spin `d=d_j`,
\[
d(1-q_j^{(N)})=\int\bigl(d-\chi_j(g)\bigr)\,dP_N(g).
\]
*Flux reference:* Put `ε_N:=1-q_{1/2}^{(N)}`. Then `∫(2-\chi_{1/2})\,dP_N=2(1-q_{1/2}^{(N)})=2ε_N`. By Lemma A, for every spin `j` (all `d≥2`),
\[
d(1-q_j^{(N)})\le d^3\int(2-\chi_{1/2})\,dP_N=2d^3ε_N
\quad\Longrightarrow\quad
1-q_j^{(N)}\le 2d^2ε_N.
\]
Also `E_{1/2}^{(N)}=-N L_N\log q_{1/2}^{(N)}≥N L_N ε_N`. If `E_{1/2}^{(N)}≤M`, then `ε_N≤M/(N L_N)`. For fixed `d`, for large `N`, `2d²M/(N L_N)≤1/2`, so `-\log q_j^{(N)}≤2(1-q_j^{(N)})≤4d²ε_N`, giving
\[
E_j^{(N)}≤4d² N L_N ε_N≤4d²M.
\]

*Neutral reference:* Put `ε_N^{(1)}:=1-q_1^{(N)}`. Then `∫(3-\chi_1)\,dP_N=3(1-q_1^{(N)})=3ε_N^{(1)}`. By Lemma B, for every fixed integer spin `j≥1` (odd `d≥3`),
\[
d(1-q_j^{(N)})\le d^3\cdot 3ε_N^{(1)}
\quad\Longrightarrow\quad
1-q_j^{(N)}\le 3d²ε_N^{(1)}.
\]
Also `E_1^{(N)}≥N L_N ε_N^{(1)}`; if `E_1^{(N)}≤M`, then for large `N` `3d²M/(N L_N)≤1/2` and
\[
-\log q_j^{(N)}\le 2(1-q_j^{(N)})\le 6d^2\varepsilon_N^{(1)},
\]
so `E_j^{(N)}\le 6d^2 N L_N \varepsilon_N^{(1)}\le 6d^2 M`. ∎

**No finite nonzero sector atoms.** Suppose neutral sector has `k_0=k∈{1,2,…}` finite and positive. By Theorem 1, `E_{0,1}^{(N)}` (lowest neutral excited level, spin `j=1`, `d=3`) converges finite, hence is bounded by some `M` for all large `N`. The neutral-reference propagation gives, for every fixed integer spin `j` (i.e. every fixed neutral level), `E_j^{(N)}≤6d_j²M` bounded; in particular `E_{0,k+1}^{(N)}` does not tend to `+∞`, contradicting finite-`k` escape in the neutral sector. Suppose flux sector has `k_1=k∈{1,2,…}`; then its lowest level `E_{1/2}^{(N)}` is bounded, and the flux-reference propagation bounds every fixed spin in both sectors; in particular it contradicts escape of level `k+1` in the flux sector and also yields infinite neutral atoms. Hence `k_e∈{0,∞}`. If flux `k_1` is finite positive impossible; if flux has a finite atom it is actually infinite. ∎

**Proof of Z_q comparison.** In `Z_q` the gauge-invariant class space is `q`-dimensional with characters `χ_m(g)=ω^{mg}`, `d_m=1`, `|χ_m|=1`. For nonnegative even `w_N` with positive `λ_m=\hat w_N(m)`, `q_m=\lambda_m/\lambda_0∈[0,1]`. Lemma C applied to the cyclic group (`θ=2πg/q`; the inequality `1-cos(mθ)≤m²(1-cosθ)` holds for all real `θ`) gives `1-q_m=∫(1-Reχ_m)dP_N≤m²∫(1-Reχ_1)dP_N=m²(1-q_1)`. If `1-q_1=O(1/N²)` (principal tuning `z=σ/N²`), then every `m=1,…,q-1` has `1-q_m=O(1/N²)`, hence `E_m^{(N)}=-N L_N\log q_m` bounded and convergent in the exact `Z_q` principal limit; all `q-1` atoms are finite. ∎

**Why this does not extend to 4D Wilson (exact obstruction).** The one-step 2D transfer operator on a spatial circle with one holonomy `g` is convolution by `w_N` on class functions; its eigenvalues are the scalar character coefficients `q_j` and the probability-measure domination `d-χ_j≤d^3(2-χ_{1/2})` drives the proof. For 4D SU(2) Wilson on spatial torus `T^3` of side `2T_N`, gauge-invariant wavefunctions depend on `O(T_N^3)` link variables and the transfer operator is not a convolution on one compact group; there is no single character `χ_{1/2}` whose concentration forces all `O(N^3)` spatial modes to be shallow. In particular the theorem does not assert `k_e∈{0,∞}` for actual 4D Wilson. The finite-group `Z_q` mechanism shows how finite atom numbers arise from a finite character list; in 4D the spatial representation list grows without bound with `N`, and positivity has no rank-one concentration inequality.

---

## 4. Proposition 3 - Tensor-product finite-atom witness (`PROVED`, model class; not 4D local Wilson)

**Proposition 3.** Let `(A_N)` be a positive normalized trace-class transfer family with simple top eigenvalue `1` and one-step eigenvalues `r_{A,N,i}∈[0,1]`; let continuum energies be defined by `E=-N\log r` so that `L_N(t)=Tr(R_N^{tN})-1=Σ_i r_{i,N}^{tN}`. Suppose its `t→N` (continuum) traces converge for all `t>0` to a limit with finitely many excited atoms, and `sup_N Tr(R_N^p)<∞` for all `p>0`. Let `(B_N)` be a positive normalized trace-class family with simple top eigenvalue `1` and total escape: for every `t>0`, `L_{B,N}(t):=Tr(B_N^{tN})-1→0`, with uniformly bounded Schatten-`p` norms for all `p>0`. Then `C_N:=A_N⊗B_N` has:
1. `Tr(C_N^{tN})-1=(1+L_{A,N}(t))(1+L_{B,N}(t))-1→L_{A,\infty}(t)` for every `t>0`, so `(CTL)` holds;
2. exactly the same finite excited atom count `k` in the limit as `A_N`, so `(P)` fails by finite-`k` escape (all `B`-excited and mixed states escape, since their eigenvalues are `O(r_{B,N}^{tN})→0`);
3. `sup_N Tr(C_N^p)<∞` for every `p>0` (so `(U*)` holds and `t_U=0`); and `(B_tun)` holds trivially if the limit trace at its box scale is below `c`.

**Concrete gauge-factor witness and exact checks.** Take `A_N` to be the 2D `Z_2` principal-box finite-atom transfer operator with one-step excited eigenvalue `r_A^{(N)}=(q_A^{(N)})^{2N}`, `q_A^{(N)}=(1-z)/(1+z)`, `z=1/N²`; then `E_A^{(N)}=-N\log r_A^{(N)}→4`, and `(r_A^{(N)})^{tN}→e^{-4t}`. Take `B_N` a one-mode total-escape family with one-step excited eigenvalue `r_B^{(N)}=2^{-2N}` (energy `E_B^{(N)}=2N²\log 2→∞`, `(r_B^{(N)})^{tN}→0`), or more generally the fixed-coupling 2D SU(2) Wilson transfer factor at `β=3` whose excited trace decays to `0` (`checks.log` §2-3). Then `C_N` has continuum limit excited trace `e^{-4t}` (one atom at `E=4`), while `E_B^{(N)}→∞`; `Tr(C_N^p)=(1+r_A^{(N)p})(1+r_B^{(N)p})≤4` for all `p>0`, `N≥8`; and `(CTL)` holds with `L_{C,N}(t)→e^{-4t}`, `(P)` fails. Exact rational checks of the trace identity and Schatten bound (`N=8,16,32`, `p=1,2,3,5`) and continuum-trace convergence pass in `checks.log` §3.

**Scope.** The tensor factors are legitimate 2D gauge transfer operators (`Z_2` principal; fixed-coupling `SU(2)` Wilson total escape), but `C_N=A_N⊗B_N` is an abstract positive tensor-product transfer family, **not** an actual 4D local Wilson action on a growing 3-torus. It proves that positivity, Schatten-`p` bounds for all `p>0`, `t_U=0`, `(CTL)` and 2D factorization do not exclude finite-`k` escape; it is not a counterexample to actual 4D Wilson `(P)_s`.

---

## 5. Theorem 4 - Finite-time non-identifiability of the atom number

**Theorem 4 (`PROVED`; abstract positive trace-class, exact rational).**

1. There exist two positive normalized trace-class families (constant in `N`, hence satisfying `(CTL)` for every `s>0` with full all-`t` convergence, `(U*)`, `t_U=0`, and uniform Schatten-`p` bounds for every `p>0`) with different excited atom counts `k_A=1<∞` and `k_B=∞`, identical trace at `t=1`, and different traces at `t=2`:
   \[
   \mathrm{spec}(A)=\{1,\tfrac12\},\qquad
   \mathrm{spec}(B)=\{1\}\cup\{2^{-j}:j\ge2\},
   \]
   \[
   L_A(1)=\tfrac12=L_B(1),\qquad L_A(2)=\tfrac14\ne\tfrac1{12}=L_B(2),
   \]
   where `L_B(2)=Σ_{j≥2}4^{-j}=(1/16)/(1-1/4)=1/12`.
2. At `t=1` and `t=2` simultaneously, the finite-multiplicity family `A'` with excited eigenvalue `1/6` of multiplicity `3` has `L_{A'}(1)=3/6=1/2`, `L_{A'}(2)=3/36=1/12`, matching `B` at both times with finite vs infinite atom count.

**Proof and checks.** Both families are diagonal positive trace-class operators with simple top eigenvalue `1`; all traces are geometric series converging for every `t>0`; `Tr(A^p)=1+2^{-p}`, `Tr(B^p)=1+2^{-2p}/(1-2^{-p})` are uniformly bounded (constant in `N`) for every `p>0`; `t_U=0`; the limits are achieved identically at every `N` so `(CTL)` holds. Exact `Fraction` identities are checked in `checks.log` §4 (`ft_A_B_match_t1`, `ft_A_B_differ_t2`, `ft12_match_t1/t2`, `ft_B_p*_finite`). ∎

**Consequence for `(P)_s`.** If one knows exact `(CTL)`-type trace convergence and even exact finite-time trace values at one or several times, one still cannot decide whether the limit measure has finitely or infinitely many atoms. Theorem 4 isolates the logical gap in any finite-time certification of `(P)_s`: a proof of `(P)_s` must use genuinely infinite-time/analytic structure (e.g. all `t>0` with a divergence argument such as Blaschke/Müntz-Szász) or an independent density-of-states lower bound; it cannot come from finitely many trace evaluations or from `(U*)`/Schatten bounds alone. This complements (does not duplicate) the finite-time sharpness theorem for `(CTL)` itself; here both families satisfy full `(CTL)` and the indistinguishability concerns the atom count `k` that defines `(P)_s`.

---

## 6. Actual 4D SU(2) Wilson `(P)_s`: exact obstruction map and missing input

Putting Theorems 1-4 together, the C02-L2 ledger item has the following exact state for **actual 4D SU(2) Wilson**:

1. **Conditional reduction (`PROVED` under `(CTL)_s`).** Under `(CTL)_s`, actual-Wilson `(P)_s` is equivalent to: every centre sector has infinitely many limit atoms (`k_e=∞` for all 8 sectors), equivalently `lim_{M→∞}lim_{N→∞}n_{e,N}(M)=∞` for every `e`, equivalently `lim_{t↓0}L_{e,∞}^{(s)}(t)=∞` for every `e`. It fails iff there is a sector `e` and `k=k_e<∞` with finite-`k` escape. Total escape (`k_e=0` in all sectors) is the extreme failure with `X_cont(s)=0`.
2. **`(B_tun)` does not decide it (`PROVED`).** Under `(CTL)_s∧(B_tun)`, all alternatives `k=0`, any finite `k≥1`, and `k=∞` remain consistent with the exact trace budget `θ_∞(s)≤δ` and the energy floors `E_j≥log(j/δ)/s`; no contradiction or implication follows from box-time trace data.
3. **Finite-time traces and all-`p` Schatten bounds do not decide it (`PROVED` abstract).** Theorem 4 gives identical finite-time linear statistics for finite vs infinite atom count with `(CTL)` all `t`, `t_U=0`, uniform Schatten-`p` bounds. Proposition 3 gives a positive tensor-product transfer family built from 2D gauge factors with finite nonzero atom count `k=1`, `(CTL)` all `t`, uniform Schatten-`p` bounds all `p>0`, and `(P)` failing by escape. Hence none of those packages alone implies `(P)_s`.
4. **The 2D positivity route cannot be transplanted (`PROVED` 2D theorem; obstruction in 4D).** Theorem 2 proves `k_e∈{0,∞}` for continuous 2D positive gauge transfer operators by reducing to character coefficients of one compact holonomy and a pointwise domination inequality. In 4D Wilson the spatial slice has `O(T_N^3)` link variables, the transfer operator is not a compact-group convolution, and no analogous scalar character domination exists. Thus the 2D no-partial-escape proof does not close 4D finite-`k` escape; Proposition 3 shows such escape is compatible with all abstract positivity/Schatten/tightness axioms, though not realized by any known 4D Wilson mechanism.
5. **Exact missing input for a proof of actual-Wilson `(P)_s`.** Under `(CTL)_s` (or a single-time variant if one only wants atom infinitude), one must prove a **4D density-of-states lower bound**
   \[
   \forall k\ \exists M_k<\infty\ \forall N\gg1:\quad n_{e,N}(M_k)\ge k\quad\text{in every sector }e,
   \]
   or construct infinitely many uniformly bounded finite-`N` energy levels per sector (e.g. variational multiparticle/spatial-mode test states), or otherwise rule out finite-`k` escape and total escape. This is a genuinely 4D spectral/dynamical input; it is not supplied by `(B_tun)`, finite-time trace convergence, Schaefer/Schatten bounds, positivity alone, or 2D/block-spin identities. No unconditional actual-Wilson proof or actual-Wilson counterexample of `(P)_s` is claimed here.
6. **Fixed-coupling escape and principal tuning.** At fixed `β` below the strong-coupling threshold, actual 4D Wilson is expected to show total escape (all fixed levels escape as `N→∞`, `k=0`) by gap/cluster arguments; this is outside principal tuning `β_N→∞` and is inherited-conditionally on quoted strong-coupling inputs, not a principal-box `(P)_s` counterexample. Along the principal tuning `β_N→∞`, neither `k=0` nor `k=∞` nor `(CTL)_s` has a complete actual-Wilson proof today.

**Label:** actual-Wilson `(P)_s` remains **`OPEN`**; status in C02-L2 is sharpened by exact dichotomy + 2D no-partial-escape + finite-time/tensor obstructions, with no overclaim.

---

## 7. Reproducibility and check log

From this slot directory:

```sh
python3 checks.py > checks.log
```

Pure Python 3 stdlib, deterministic, reads no files. `checks.log` = **89 PASS / 0 FAIL**, sections:

- §0 constants: exact `c`, `δ=e^c−1`, `a_*=log(1/δ)=9.010852311502157`, `log2>c`, exact rational pinning margin `(32/63)^8/64<c`.
- §1 atom-dichotomy arithmetic: finite-`k` and infinite geometric families with `θ=δ/2`, `X_cont=log(1+δ/2)<c`, energy floors `E_j≥log(j/δ)/s`, arbitrary finite `k` in `(B_tun)`.
- §2 concentration: U(1) inequality grid; SU(2) Lemmas A-B grid checks (all `d=2..20` / odd `d=3..21`); 2D U(1) principal energies `E_k/E_1≤2k²` at `N=8,16,32`; 2D SU(2) principal tuning `β_N` bisection (`N=8,16,32`) with `E_{1/2}=2`, `E_{1}=16/3`, `E_{3/2}=10` and `E_j≤4d_j²E_{1/2}`; fixed-`β=3` 2D SU(2) total escape table; `Z_q` `q=2..8` shallow-mode ratios.
- §3 tensor-product witness: exact `Fraction` trace identity, `E_A→4`, `E_B→∞`, `Tr(C_N^p)≤4` for `p=1,2,3,5`, `N=8,16,32`.
- §4 finite-time non-identifiability: exact `L_A(1)=L_B(1)=1/2`, `L_A(2)=1/4≠1/12=L_B(2)`, Schatten tails, `t=1,2` finite multiplicity match.
- §5 benchmark/inheritance spot checks: 2D U(1) `s_*=3.115124314062`; 2D SU(2) `X_cont(1)=0.131211355967372`, `s_*=2.122598950805`; 2D `Z_2` trace formula.

---

## 8. Credits, lineage, and scope guardrails

- **Internal seeds credited:** principal-box finite-group `Z_q` principal-box theorem (`(CTL)` holds, `(P)` fails with exactly `q-1` atoms); real-variable/Blaschke tightness propagation `(U)+(I)⇒(CTL)` and all-ray prime obstruction; Schatten-tail propagation lemma, tightness exponent `t_U`, sharp 2D U(1)/SU(2) UV-tail families and 2D U(1) theta benchmark; counting-function no-escape criterion, arithmetic-progression tightness theorem, and consumer constants (`c,δ,a_*`); exact 2D SU(2)/`Z_2` principal-box tables, all-`L` straight-path block-spin equivariance. No external data or unlicensed material is copied; no external source closes actual 4D Wilson `(P)_s`.
- **Novelty relative to seeds and to sibling lanes:** the atom dichotomy is assembled and completed with the `t↓0`, counting, and `(B_tun)`-blindness corollaries; the positivity-concentration/no-partial-escape theorem and explicit constants `2k²`, `4d_j²`, `6d_j²` are new; the tensor-product finite-atom witness, the exact finite-time atom-count non-identifiability, and the obstruction map for 4D `(P)_s` are new. The computational C02-L2 lane (certified interval/Sturm certificates) is complementary and not duplicated.
- **Scope guardrail:** `PROVED` results are exact within their stated scope (`(CTL)`-conditional positive-spectrum statements, 2D compact-gauge transfer operators, abstract positive trace-class/tensor families). **Actual 4D SU(2) principal-tuned `(P)_s`, `(CTL)_s`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, mass gap and Clay remain `OPEN`.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
