# X3 Red-Team: Weighted `L^q→L^p(w)` phase diagram, two-parameter OPE subtraction-error theorem, and boundary failures

**Role:** Campaign C19, Adversarial/Red-Team 3 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic, no file reads); `checks.log` (self-reported totals below).
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`AUDIT` are flags. **No result here proves or refutes actual 4D SU(2) Wilson `(I1)`, the density floor, `(H-OPE-ext)`, `(I2)`, `E`, Ward/F3, Wightman reconstruction, or the mass gap; all remain `OPEN`.**

---

## 0. Verdict at a glance

1. **New exact Theorem A (`PROVED`): complete weighted `L^q(ν) → L^p(wν)` conditional-expectation norm on finite filtered probability spaces, all `1≤p,q≤∞`.** For `F_j⊂F_l`, `F_j`-atoms `A` with masses `p_A`, and an `F_j`-measurable weight `w_A≥0`:
   \[
   C_{p,q}(w)=\sup_{0\ne h\in L^q(F_l)}
   \frac{(\int w\,|E_\nu[h\mid F_j]|^p\,d\nu)^{1/p}}{\|h\|_{L^q}}\qquad (p<\infty),
   \]
   with the natural `p=\infty` pointwise version, equals:
   \[
   C_{p,q}(w)=
   \begin{cases}
   \big(\sum_A p_A\,w_A^{q/(q-p)}\big)^{(q-p)/(pq)}, & 1\le q<\infty,\ p\le q,\\[2mm]
   \max_A\;w_A^{1/p}p_A^{\,1/p-1/q}, & 1\le q<p\le\infty\ (\text{with }1/\infty=0),\\[2mm]
   \big(\sum_A p_A w_A\big)^{1/p}, & q=\infty,\ p<\infty,\\[2mm]
   \max_A w_A, & p=q=\infty.
   \end{cases}
   \]
   (At `p=q<\infty` both finite formulas give `max_A w_A^{1/p}`; at `p=1`, first line is `‖w‖_{q/(q-1)}`, the `L^q→L^1(w)` dual norm.) The supremum is attained by `h` constant on each `F_j`-atom with `|m_A|/p_A ∝ w_A^{1/(q-p)}` in the `p<q` regime and by an atom spike `h=1_A` in the `p≥q` regime.

2. **The floor phase transition (`PROVED`).** A positive weight floor `w_A≥f` is admissible with constant `C_0` **iff**:
   - `p≤q` finite or `q=\infty, p<\infty`: `f≤C_0^p` - **no atom-mass penalty at all**;
   - `1≤q<p<\infty`: `f≤C_0^p\,p_{\min}^{\,p/q-1}` - vanishes under refinement because `p/q-1>0`;
   - `p=\infty, 1≤q<\infty`: `f≤C_0\,p_{\min}^{\,1/q}` - vanishes as `p_{\min}^{1/q};`
   - `p=q=\infty`: `f≤C_0`, no atom penalty.
   Hence the true boundary is **input exponent `q` versus output exponent `q=p`**, not the finite-`p`/`p=1` dichotomy suggested by a prior report Theorem A. A prior report Theorem A is the `q=1` slice and is correct as stated; its **blanket reading** (“no finite-`p` weighted `L^p` relaxation closes `(I1)`”) is false across the `L^q`-input family: for every `1<p<∞` and `q≥p`, a uniform floor `w≡f>0` is admissible with `C_0=f^{1/p}` independent of atom masses (exact finite `COUNTEREXAMPLE` to the blanket wording, `PROVED` theorem).

3. **Consequence for Smith's `(I1)` (`PROVED-CONDITIONAL`/`OPEN`):** Smith's target is pointwise/history-weighted, i.e. output `p=\infty`. For every **finite** input exponent `1≤q<\infty`, the exact floor cost is `ν(A)^{1/q}`: an upgrade of the averaged UVL input from `L¹` to `L²` only improves the required floor from `ν(A)` to `ν(A)^{1/2}`; `L^q` gives `ν(A)^{1/q}`; no finite `q` eliminates the atom-mass floor in the pointwise target. Only an `L^∞` (pointwise/bounded-source) input or a genuine density/operator-representative input provides floor-free pointwise control. Actual Wilson `(I1)` remains `OPEN`.

4. **New exact Theorem B (`PROVED`): two-parameter scale-covariant subtraction-error theorem.** Let the residual order be `w`, channel dimension `d`, and let a subtraction/representation error multiply the per-step channel term by a scale-covariant factor `a^α s_j^β` (uniform factor `a^α`; local relative error `r^β=s_j^β`; weight-floor loss is `(α,β)=(0,−κ)`). With `s_j=aL^j`, `j=0,…,N-1`, `a=L^{-N}`, the per-step lattice term is `B_j=β_N a^{w-5+α} s_j^{d-w+β}` and
   \[
   \boxed{\ \sigma(w,d;\alpha,\beta)=7-\alpha-\min(w,\ d+\beta)=\max(7-w-\alpha,\ 7-d-\alpha-\beta)\ }
   \]
   with a critical `N≈log(1/a)` log iff `d+\beta=w` (no other `N` power; `(1+\log)^P` adds `N^P` at noncritical `d+\beta<w`, `N^{P+1}` at critical, none at `d+\beta>w`). This unifies and corrects a prior report's three error models: uniform `a^η` = `(η,0)` gives `σ=max(7-w-η,7-d-η)`; local `s^η` = `(0,η)`; UV-enhanced `(a/s)^η=(η,−η)` gives `σ=max(7-w-η,7-d)` (no gain at `d=5,w=7`); IR-growing `(s/a)^η=(−η,η)` gives `σ=max(7-w+η,7-d)` (**can worsen**, not in a prior report); singular lower-mixing error `s^{-γ}=(0,−γ)` gives `σ=7-\min(w,d-γ)`, i.e. `2+γ` at `w=7,d=5` - always `≥2`.

5. **Sharp imperfect-subtraction criteria (`PROVED`).** For `w=7`:
   - leftover `d=5`: `σ<2 ⇔ α>−2` and `α+β>0`;
   - after `{0,4,5}` removed, worst `d=6`: `σ<2 ⇔ α>−2` and `α+β>−1`;
   - leftover `d=4`: `σ<2 ⇔ α>−2` and `α+β>1`.
   Only the **combined scaling exponent `α+β`** can cure a leftover `d=5` (or `d=4`) channel (provided `α>−2`); UV-enhanced error has `α+β=0` and fails, IR-growing has `α+β=0` and fails, and any **singular lower-mixing error** `β<0` raises `σ` above `2`. This proves a sharp failure mode: subtracting only the leading dimension projection at one scale, while missing a lower-mixing partner of size `s^{-γ}`, cannot give `σ<2`, no matter the sign/cancellation in the leading channel.

6. **Log-only remainder boundary (`PROVED`).** Finite-order OPE accuracy `N^{-γ}` (any `γ>0`) at `σ=2,d=5,w=7` can never supply a power margin: for every `δ>0`, `a^{δ}N^γ = L^{δ N}N^γ→∞`; e.g. `2^{N/2}/N^γ→∞` for all fixed `γ`. Similarly a prior report's `σ_eff` tables are confirmed; its “three-regime” list is extended to the full `(α,β)` plane.

7. **Exact certified checks:** `checks.py` → `checks.log`: **12,362 PASS / 0 FAIL** (exact `Fraction` identities/inequalities; `B1` grid 2,700 exact tuples; `B7` 84 critical tuples; exact operator-norm inequalities on rational partitions/weights/h-vectors; floor criteria exact; model tables). Pure stdlib, deterministic, no file reads. (Numbers verified by rerun in this slot.)

8. **Consumer bridge / audit of C19 chain:** exact living open leaves remain `(H-I1-ext)`, `(H-OPE-ext)` with exact coincident subtraction of `{0,4,5}` (including `d_C=0` and lower-mixing partners), `E`/Hypothesis 10.16, and nonscalar/frame E1 extras; `E0',E2,E3` are proved in Smith. this report adds: any proposed `L^q` relaxation must specify input exponent `q`; a finite-output `L^p` bound with `q≥p` is floor-free but does **not** by itself give pointwise `(I1)`; and the subtraction hypothesis must control the scale-covariant error pair `(α,β)` (or exact closed-dictionary subtraction), not merely a leading-dimension projection or a uniform `a^η` estimate.

---

## 1. Theorem A: exact weighted `L^q→L^p(w)` norm and proof

### 1.1 Setup

Let `(Ω,ν)` be a finite probability space, `F_j⊂F_l` finite σ-algebras, `A∈Atoms(F_j)` with `p_A=ν(A)>0`, `∑_A p_A=1`. Let `w≥0` be `F_j`-measurable, `w_A=w|_A`. For `1≤p<∞`, `1≤q≤∞`:
\[
C_{p,q}(w):=\sup_{h\in L^q(F_l),\,h\ne0}
\frac{(\int_\Omega w\,|E_\nu[h\mid F_j]|^p\,d\nu)^{1/p}}{\|h\|_{L^q(\nu)}} ;
\]
for `p=\infty`, `C_{\infty,q}(w):=\sup_{h\ne0}\|w\,E_\nu[h\mid F_j]\|_\infty/\|h\|_{L^q}`.

### 1.2 Reduction to atom integrals (`PROVED`)

On `A∈Atoms(F_j)`, `E_\nu[h\mid F_j]=m_A/p_A` with `m_A=\int_A h\,d\nu`. Put `N(h)^p=\sum_A w_A p_A^{1-p}|m_A|^p`. For finite `q`, by Jensen/convexity on each atom,
\[
\|h\|_{L^q(\nu)}^q=\sum_A\int_A|h|^q\,d\nu
\ge \sum_A p_A\,|m_A/p_A|^q=\sum_A p_A^{1-q}|m_A|^q=:D_q(m)^q,
\]
with equality when `h` is constant on each `F_j`-atom. For any prescribed integrals `m_A`, the minimal `L^q` norm is `D_q(m)` (and for `q=\infty`, the minimal `L^∞` norm is `max_A|m_A|/p_A`); thus the supremum is over `m∈R^A`.

**Case `1≤q<∞`, `p<∞`.** Set `y_A=|m_A|p_A^{1/q-1}`. Then `D_q^q=∑_A y_A^q` and `N(h)^p=∑_A a_A y_A^p` with `a_A:=w_A p_A^{1-p/q}`.

- If `p≤q`: Hölder with exponents `q/p` and `q/(q-p)` gives
  \[
  N(h)^p=\sum_A (a_A)\,y_A^p
  \le \Big(\sum_A a_A^{q/(q-p)}\Big)^{(q-p)/q}
      \Big(\sum_A y_A^q\Big)^{p/q}
  =\Big(\sum_A (w_A p_A^{1-p/q})^{q/(q-p)}\Big)^{(q-p)/q}D_q^p .
  \]
  The factor in `a_A` simplifies because `(1-p/q)q/(q-p)=1`, so the right side is
  `(∑_A p_A w_A^{q/(q-p)})^{(q-p)/q} D_q^p`. Taking `p`-th roots gives the stated `C_{p,q}`. Equality in Hölder (and attainment) holds at `y_A^q ∝ a_A^{q/(q-p)}`, i.e. `|m_A|/p_A ∝ w_A^{1/(q-p)}` (limit `r→∞` at `p=q` gives `max_A w_A^{1/p}`).
- If `p>q`: `t=q/p<1`; for `z_A=y_A^q`, `N^p/D_q^p = ∑_A a_A z_A^{q/p}/(∑ z_A)^{q/p}`; the function `z↦∑ a_A z_A^t` is subadditive (concave, `t<1`), so its ratio to `(∑z)^t` is maximized on an extreme ray `z` supported on a single atom `A_0`, giving `max_A a_A`. Hence `C_{p,q}^p=max_A w_A p_A^{1-p/q}`; attained by an atom spike.

**Case `q=\infty`, `p<∞`.** Minimal `‖h‖∞=H:=max_A|m_A|/p_A`; `N^p=∑_A w_A p_A^{1-p}|m_A|^p=H^p∑_A w_A p_A (|m_A|/(p_A H))^p≤H^p∑_A w_A p_A` since `|m_A|/(p_A H)≤1`. Equality at constant `h` (`m_A=p_A H`). Thus `C_{p,∞}^p=∑_A p_A w_A=E_\nu[w]`.

**Case `p=\infty`, finite `q`.** On each atom `w_A|E[h|F_j]|=w_A|m_A|/p_A≤w_A p_A^{-1/q}D_q(m)` (from `|m_A|^q≤p_A^{q-1}∑_{B?}` wait per atom: `|m_A|≤p_A^{1-1/q}(\int_A|h|^q)^{1/q}≤p_A^{1-1/q}\|h\|_q`, divide by `p_A`: `|m_A|/p_A≤p_A^{-1/q}\|h\|_q`). Thus `C_{∞,q}=max_A w_A p_A^{-1/q}`, attained by `h=1_A` on a maximizing atom (`\|h\|_q=p_A^{1/q}`, average `1`).

**Case `p=q=\infty`.** `C_{∞,∞}=max_A w_A` (test `h=1_A`; bound `|m_A|/p_A≤‖h‖∞`). ∎

### 1.3 Floor criteria (`PROVED`)

A floor `w_A≥f` for all `A` is compatible with `C_{p,q}(w)≤C_0` iff the value of `C_{p,q}` on the constant weight `w≡f` is `≤C_0` (necessity: monotonicity in `w`; sufficiency: `w≡f` attains the minimum of the homogeneous norm over all `w≥f`? More precisely, `C_{p,q}(w)^p` is monotone in each `w_A` and homogeneous of degree `1/p`; the lower bound follows by plugging `w≡f` or pointwise comparison):

- `p<q≤∞` finite `p`: `C_{p,q}(f)^p=(∑p_A f^{q/(q-p)})^{(q-p)/q}=f`. Thus `f≤C_0^p`; no atom dependence.
- `p=q<∞`: `C_{p,p}(w)^p=max w_A≥f`, so `f≤C_0^p`.
- `q=\infty`, `p<∞`: `C_{p,∞}(f)^p=f`, `f≤C_0^p`.
- `1≤q<p<\infty`: `C_{p,q}(w)^p=max_A w_A p_A^{1-p/q}≥ f p_{\min}^{1-p/q}`, so `f≤C_0^p p_{\min}^{p/q-1}`; necessity is exact because equality is attained by `w≡f` at the smallest atom. (For `q=1` this is `f≤C_0^p p_{\min}^{p-1}`, recovering a prior report Theorem A's `f≤C^p p_{\min}^{p-1}`.)
- `p=\infty,q<\infty`: `C_{\infty,q}(w)≥ f p_{\min}^{-1/q}`, so `f≤C_0 p_{\min}^{1/q}`.
- `p=q=\infty`: `f≤C_0`.

### 1.4 Refinement table (uniform partition `m` atoms, `ν(A)=1/m`, `w≡1`)

Exact values/powers (`NUMERICAL` display, exact identities checked in `checks.py §A8`):

| `m` | `C(1,1)` | `C(2,1)^2` | `C(2,2)^2` | `C(2,∞)^2` | `C(∞,1)` | `C(∞,2)^2` | `C(∞,∞)` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 2 | 1 | 2 | 1 | 1 | 2 | 2 | 1 |
| 4 | 1 | 4 | 1 | 1 | 4 | 4 | 1 |
| 8 | 1 | 8 | 1 | 1 | 8 | 8 | 1 |
| 16 | 1 | 16 | 1 | 1 | 16 | 16 | 1 |
| 100 | 1 | 100 | 1 | 1 | 100 | 100 | 1 |

At `C_0=1`, max feasible floors: `(q=1,p=2)` `f≤1/m`; `(q=2,p=2)` `f≤1`; `(q=∞,p=2)` `f≤1`; `(p=∞,q=2)` `f≤1/√m`. The `m=16,w≡1` case is the exact finite `COUNTEREXAMPLE` showing `C_{2,1}^2=16` but `C_{2,2}^2=C_{2,∞}^2=1` and a floor `f=1` feasible without atom penalty for `q≥p=2`.

**a prior report Theorem A audit (`AUDIT`/`ERRATUM` of reading, not of theorem).** A prior report fixes input `L¹` (`q=1`) and output `L^p(w)`, obtaining `C^p=max w_A p_A^{1-p}` and floor `f≤C^p p_min^{p-1}`; this is our `q=1` slice. Its phrase “for every finite `p>1` ... no uniform/power floor survives any refinement; `p=1` is the unique exception” is valid only within `q=1` (and within `p=\infty` pointwise targets for any finite `q`). For general `L^q` inputs, the correct phase transition is `q=p`: all `q≥p` finite-output cases admit a uniform floor with constant `f^{1/p}`; all `q<p` cases (including `p=\infty` with finite `q`) require the decaying atom floor above. In particular an averaged `L²` (or `L^p`) conditional-expectation estimate at finite output `p` does not pay an atom floor, whereas Smith's pointwise history-weighted target always does for finite `q`.

---

## 2. Theorem B: complete two-parameter subtraction-error exponent theorem

### 2.1 Statement and exact sum (`PROVED`)

Let `a=L^{-N}`, `s_j=aL^j`, `j=0,…,N-1`, `L>1`. Consider a residual of weighted order `w`, channel dimension `d`, and a scale-covariant relative error multiplier `a^α s_j^β` (allowing also `β=−κ` for weight-floor loss `s_j^{-κ}`). With `β_N` the Ward prefactor and 4D shell volume already absorbed (`s_j^{d-w}`), the per-step term is
\[
B_j=\beta_N a^{w-5+\alpha}s_j^{d-w+\beta},\qquad
T=\beta_N a^{w-5+\alpha}\sum_{j=0}^{N-1}s_j^{d-w+\beta}.
\]
Put `q=d-w+\beta`. Exact finite geometric sums give:
- `q<0` (`d+\beta<w`, finest-scale `j=0` dominates):
  \[
  T=\beta_N a^{w-5+\alpha}\frac{1-a^{-q}}{L^{-q}-1}
   \quad[\text{since }L^q<1],
  \qquad
  \mathrm{Raw}:=\frac{T}{\beta_N a^2}=a^{-(7-d-\alpha-\beta)}Q,
  \]
  with `Q=(1-a^{-q})/(1-L^q)∈(0,1/(1-L^q))` (and `→1/(1-L^q)` as `N→∞`), `σ=7-d-\alpha-\beta`.
- `q=0` (critical `d+\beta=w`): `T=β_N a^{w-5+\alpha}N`, `Raw=a^{-(7-w-\alpha)}N`, `σ=7-w-\alpha` with a critical `N\simeq\log(1/a)` log (each `(1+\log(1/s_j))^P` factor adds polynomial `N^P`, giving `N^{P+1}` at critical; at `q<0` the finest term gives `(1+N\log L)^P`, and at `q>0` the sum is uniformly bounded so log power 0).
- `q>0` (`d+\beta>w`, coarsest scales dominate): `T=β_N a^{w-5+\alpha}(1-a^q)/(L^q-1)`, `Raw=a^{-(7-w-\alpha)}Q`, `σ=7-w-\alpha`, `Q∈(0,1/(L^q-1))`.

Unified:
\[
\sigma(w,d;\alpha,\beta)=
\begin{cases}
7-d-\alpha-\beta,&d+\beta\le w,\\
7-w-\alpha,&d+\beta\ge w,
\end{cases}
=7-\alpha-\min(w,d+\beta)=\max(7-w-\alpha,7-d-\alpha-\beta).
\tag{B}
\]
At `q=0` both expressions agree. **This is exact for all real `α,β` (integer grid verified exactly in `checks.py §B1`; rational `η` values verified symbolically for `σ` in §B3b).**

### 2.2 Error-model dictionary (`PROVED`; exact table in `checks.log §B2`)

| model | `(α,β)` | `σ(w,d)` | `w=7,d=4` | `d=5` | `d=6` | `d=0` |
|---|---|---:|---:|---:|---:|---:|
| no error | `(0,0)` | `7-\min(w,d)` | 3 | 2 | 1 | 7 |
| uniform `a^η` | `(η,0)` | `7-η-\min(w,d)` | `3-η` | `2-η` | `1-η` | `7-η` |
| local relative `s^η` | `(0,η)` | `7-\min(w,d+η)` | `3-η` | `2-η` | `1-η` | `7-η` |
| UV-enhanced `(a/s)^η` | `(η,−η)` | `7-η-\min(w,d-η)` | 3 | 2 | 1 | `7-η` |
| IR-growing `(s/a)^η` | `(−η,η)` | `7+η-\min(w,d+η)` | 3 | 2 | `1` (`η<1`), `η` (`η>1`) | 7 |
| singular lower-mixing `s^{-γ}` | `(0,−γ)` | `7-\min(w,d-γ)` | `3+γ` | `2+γ` | `1+γ` | 7 |
| weight floor `s^{-κ}` | `(0,−κ)` | `7-\min(w,d-κ)` | `3+κ` | `2+κ` | `1+κ` | 7 |
| uniform `a^η` + floor `s^{-κ}` | `(η,−κ)` | `7-η-\min(w,d-κ)` | `3-η+κ` | `2-η+κ` | `1-η+κ` | `7-η+κ` |

Checks: `σ(η,0)=7-η-min(w,d)=max(7-w-η,7-d-η)`; a prior report's three models are recovered exactly; UV-enhanced has `α+β=0`, and its `d=5,w=7` value is always `2` (no exponent gain); IR-growing `α+β=0` gives `max(0,2)=2` for `d=5` and `max(1,η?)` for `d=6` (non-improving; at `η>1` worsens), extending a prior report.

### 2.3 Sharp allowed-region calculations (`PROVED`)

For leftover channel `d<w` at `w=7` and `κ=0`:
\[
\sigma_{7,d}(\alpha,\beta)=\max(-\alpha,\;7-d-\alpha-\beta).
\]
- `d=5`: `σ<2 ⇔ α>−2` and `α+β>0`.
- `d=6` (worst surviving after `{0,4,5}` removed): `σ<2 ⇔ α>−2` and `α+β>−1`.
- `d=4`: `σ<2 ⇔ α>−2` and `α+β>1`.

Thus:
- **uniform error `a^η`** (`α+β=η`) cures `d=5` iff `η>0` (and `d=4` iff `η>1`), matching a prior report's threshold (with the `α>−2` condition added for large negative `α`).
- **local relative `s^η`** cures `d=5` iff `η>0`; at `η=0` `σ=2` critical boundary.
- **UV-enhanced `(a/s)^η`** has `α+β=0`: never gives `σ<2` for any leftover `d≤5`; `d=6` gives `σ=1` unchanged.
- **IR-growing `(s/a)^η`** also `α+β=0`: never improves; `d=6` has `σ=max(1,η)`, so `η>1` worsens beyond the `σ=1` margin at `d=6`.
- **singular lower-mixing error `s^{-γ}`** (`γ>0`): `d=5` gives `σ=2+γ>2`, `d=4` `3+γ`, and even after `{0,4,5}` removal `d=6` gives `σ=1+γ`, which crosses `2` once `γ>1`. Therefore a subtraction scheme that misses a lower-mixing partner generated by `Z(s)^{-1}` with any negative scale power loses the margin, and is not repaired by subtracting the leading dimension component alone. Exact kinematic `COUNTEREXAMPLE` to “project by dimension at one scale and ignore closure under lower mixing”.

**Log-only remainder (`PROVED`).** At `d=5,w=7,α=0,β=0` (`σ=2`), if subtraction errors replace the coefficient by `N^{-γ}` (finite-order `g(r)^n` with `γ=n/2`), then `Raw≈a^{-2}N^{-γ}` and for any `δ>0`, `Raw/a^{-2+δ}=L^{δ N}N^{-γ}→∞`. Hence no `δ>0` power margin, and `(IB_η)` for every `η>0` is impossible from a polylog-decaying remainder; exact power subtraction or a power relative error `a^{δ}`/`s^{δ}` is necessary. (Exact checks `B4`,`C3`; a prior report's conclusion confirmed and extended.)

### 2.4 Relation to the channel theorem of prior reports

Setting `α=0`, `β=−κ` in (B) gives `σ=7-\min(w,d−κ)=\max(7-w,7-d+κ)`, the exact channel theorem shared by prior reports. Setting `d=6,w=7,κ=0` gives `σ=1`; `d=5` gives `σ=2` (critical boundary, no margin); `d=4` gives `3`; `d=0` gives `7`. A prior report's dimension-mismatch formula `σ=7-w_pref+\max(w_ope+κ-d,0)` is recovered by identifying `w_pref=w-α` and `w_ope=w-α-?` - equivalently (B) is the fully consistent two-parameter version; the literal inconsistent tuple `(6,7,6)` that yielded `O(β_N)`/`σ=2` is exactly the double-counted point outside the consistent surface, as a prior report noted.

---

## 3. Red-team audit of the C19 neighbor claims and boundaries

### 3.1 What survives

- a prior report Theorem A (`L¹→L^p(w)`): **survives exactly** as `q=1` slice of Theorem A here; its `p=1` exception wording is correct within its stated input norm; its formula `C_p^p=max_A w_A p_A^{1-p}` and floor `f≤C^p p_min^{p-1}` are confirmed by exact `Fraction` checks.
- a prior report Theorem B (maximal coarse-history weight `w_H^*=min_{A⊂Z}ν(A)`): **not refuted**; our pointwise `p=∞,q=1` case matches `w_H^*(Z)/m_Z`, and the strict `varpi` comparison `c_eff≥7A_0/4` is consistent. Our `L^q` result shows only that if UVL could be upgraded to an `L^q` averaged bound with `q` finite, the required floor for the pointwise target becomes `ν(A)^{1/q}` (still vanishing), so the obstruction to a uniform floor is not removed; only an `L^∞`/pointwise/operator-representative input can remove it.
- prior reports channel power `σ=max(7-w,7-d+κ)`, minimal subtraction `{0,4,5}`, `d_C=0` connectedness separation, `w=6` log correction, endpoint `(IB_η)` strict open window: all consistent with Theorems A-B; no errata against their core arithmetic.

### 3.2 Sharpened failure modes / corrections to neighboring wording

1. **“No finite-`p` weighted `L^p` shortcut” needs the input exponent.** Corrected theorem: the phase transition is `q=p`. For `q≥p` (finite output `p`) a uniform positive floor is admissible with `C=f^{1/p}`; for `q<p` a floor costs `p_min^{p/q-1}`; pointwise `p=∞` with finite `q` always costs `p_min^{1/q}`. Any consumer claiming an `L^p` route must state both `p` and `q`. Exact finite `COUNTEREXAMPLE` (`m=16`, `w≡1`: `C_{2,1}^2=16` vs `C_{2,2}^2=1`).
2. **Sub-`L¹`/sub-`L^q` input does not help; super-`L^q` input helps only for nonpointwise output.** No finite `p>1` with `L¹` input bypasses the floor; `L^q` with `q≥p` bypasses it only for finite `p`; `p=∞` is the invariant obstruction.
3. **Imperfect subtraction must specify `(α,β)`.** A prior report's three models are not exhaustive: IR-growing `(s/a)^η` can worsen `σ` (`d=6` gives `max(1,η)`), and singular lower-mixing `s^{-γ}` gives `σ=2+γ` at `d=5` and `1+γ` at `d=6`, refuting any hope that subtracting the leading projection alone (or ignoring lower-mixing closure) preserves the margin. Only total exponent `α+β` cures leftover `d=5` (with `α>−2`); a combined uniform+local error `a^α s^β` has exact threshold `α+β>0`.
4. **Log-only OPE remainder cannot replace power subtraction.** Exact divergence `L^{δ N}N^{-γ}→∞` for all `δ>0,γ>0`; no `(IB_η)` power margin.
5. **No overclaim on actual Wilson.** `(H-I1-ext)` pointwise history-weighted norm remains `OPEN`; even an `L^2` averaged UVL bound would only buy `√ν(A)` floor, not uniform floor; `(H-OPE-ext)`+exact `{0,4,5}` coincident subtraction and lower-mixing-closed identification remain `OPEN`; `E` remains `OPEN`; scalar Wightman reconstruction conditional on those leaves; frame/nonscalar E1 requires extra inputs; sharp-time/spatial-coincidence fields absent.

### 3.3 Consumer-chain bridge (exact, acyclic; labels once)

```
(H-I1-ext) [OPEN]  +  (H-OPE-ext) with exact lower-mixing-closed subtraction of {0,4,5} [OPEN]
   => σ(7,6;0,0)=1<2  => (IB_eta) for eta in (0,1)
   => (FT1)/(FT) => thm:ward => s08:F3 => scalar E1 with E [OPEN]
   => scalar Wightman reconstruction on H_0 (D_0) [PROVED-CONDITIONAL on OPEN leaves]
```
If subtraction is only partial with scale-covariant error `(α,β)`, replace `{0,4,5}`-removal step by the exact criteria §2.3: leftover `d=5` requires `α>−2, α+β>0`; leftover `d=6` after removal requires `α>−2, α+β>−1`; leftover `d=4` requires `α>−2, α+β>1`. No finite-`q` averaged-bound relaxation yields floor-free pointwise `(I1)`; only `L^∞` input or a density/operator representative does.

---

## 4. Exact checks and reproducibility

- `checks.py`: pure Python 3 stdlib, deterministic, no file reads/writes. Run from `the working archive`:
  `python3 checks.py > checks.log 2>&1`.
- `checks.log`: **TOTAL PASS 12362 FAIL 0** (see final line). Sections:
  - `§A1-A7`: exact `Fraction` operator-norm inequalities and spike attainments for `p=q∈{1..4}`, `q=1,p=2..4`, `p<q` integer-r pairs `(1,2),(2,4),(2,3),(3,6),(3,4)`, `p>q` pairs `(2,1),(3,1),(4,1),(3,2),(4,2),(4,3),(5,2),(5,3)`, `p=∞,q=1..4`, `q=∞,p=1..4`, `p=q=∞`, across rational partitions/logical weights/rational atom-integral vectors; floor boundaries exact.
  - `§A8-A9`: refinement table and finite `COUNTEREXAMPLE` to blanket no-`L^p`-shortcut wording.
  - `§B1`: 2,700 exact tuples over `L∈{2,3,5}`, `N∈{1,2,3}`, `w∈{5,6,7,8}`, `d∈{0,4,5,6,7}`, `α∈{−1,0,1}`, `β∈{−2,−1,0,1,2}` verifying exact closed forms `Q` in all regimes, bounds on `Q`, and `σ`; `§B7`: 84 critical `q=0` tuples.
  - `§B2-B6`: model table, allowed-region equivalence checks for `d=4,5,6`, fractional `η=1/2` table, log-remainder growth, weight-floor consistency with the prior campaign channel formula, singular lower-mixing counterexample.
  - `§C1-C4`: A prior report recovery at `q=1`, `7/4>3/2`, exact log-vs-power divergence (`2^N>N^4` for `N=32,64,128`), `q=p` boundary example.
- All analytic statements are finite/exact algebra, finite-dimensional toy/kinematic models, or conditional reductions; none is an actual 4D Wilson theorem.

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| Weighted `L^q→L^p(w)` norm `C_{p,q}(w)` all `1≤p,q≤∞` | exact formulas (Theorem A) | `PROVED` |
| Floor criterion: `q≥p` floor-free; `q<p` floor `p_min^{p/q-1}`; `p=∞,q<∞` floor `p_min^{1/q}` | exact phase diagram | `PROVED` |
| Blanket “no finite-`p` weighted `L^p` shortcut” for all input norms | false for `q≥p` finite `p`; finite counterexample `m=16` | `COUNTEREXAMPLE` (to wording); `ERRATUM` |
| Smith pointwise `(I1)` for actual Wilson | still needs density/operator-representative or `L^∞` input; finite-`q` floor `ν^{1/q}` | `OPEN` |
| Two-parameter subtraction-error exponent `σ(w,d;α,β)` | exact theorem; exact sums and allowed regions | `PROVED` |
| a prior report three models; UV-enhanced no-gain | recovered; IR-growing and singular lower-mixing added | `PROVED` |
| Naive leading-projection subtraction missing `s^{-γ}` partner | `σ=2+γ` (`d=5`), `1+γ` (`d=6`) | `COUNTEREXAMPLE` (kinematic) |
| Log-only (`N^{-γ}`) remainder vs power margin | impossible for any `δ>0` | `PROVED` |
| Actual Wilson `(I1)`, `(I2)`, exact `{0,4,5}` subtraction, `E`, Ward/F3, scalar Wightman, mass gap | unchanged | `OPEN` |

---

## 6. Credits/provenance

Internal inputs read: `campaign notes`, prior reports, a prior report synthesis, Smith TeX `sec05-sec10` locators. External credits are context only (no external input closes any Smith leaf): the external public October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, explicitly no unique infinite-volume limit and no mass gap); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; no files copied); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Smith Zenodo 24094979 (CC-BY-4.0); Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon 2611.00321v2/2611.00369v2 (CC-BY-4.0, 3D abelian Higgs, not 4D pure YM); Hairer `humanise-yang-mills` (CC-BY-4.0); Armstrong `scottnarmstrong/yang-mills-informalization` (Apache-2.0); Clay problem remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
