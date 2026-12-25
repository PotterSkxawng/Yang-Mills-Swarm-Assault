# earlier report - Sign-coherent wrapping ceiling, sharp cumulant/activity constants, and nonnormal uniform step control (C10-L3)

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | C10-L3 - Cumulant/norm specification, wrapping lemma sharp constants (17 vs 32), and uniform step control. |
| **Opening exploited** | earlier report resolved C10-L3 only with (i) the sign-alternating sequence envelope `16(1+u)` (`u=e^{-ca n0}`) and `17` iff `u≤1/16`, `32=sup`; (ii) non-sharp conversion bounds `‖w‖_a≤e^{‖K‖_a}−1`, `‖K‖_a≤‖w‖_a/(1−‖w‖_a e^{-a})`; (iii) scalar norm-contraction affine bounds. The untouched sharp-ceiling questions: does `17/32` survive sign coherence of the torus defects? what are the exact finite-`a` optimal cumulant/activity constants and budget thresholds? is per-step spectral radius `<1` enough for uniform step control? |
| **Claims (labels)** | (1) **PROVED** sign-coherent wrapping ceiling: if `ε_{n0}ε_{2n0}≥0`, then `|16ε_{n0}−ε_{2n0}|≤16C n0^4 e^{-can0}` with sharp constant `16`; under sign-coherent proportional decay `ε_n=Cn^4e^{-can}` at `n0,2n0`, `|D|=16C n0^4u(1−u)`; only opposite-sign defects produce `16(1+u)≤32` (and `17` iff `u≤1/16`). **PROVED** certified route table: the sign-coherent `16`-route matches the exact envelope route and never loses to `17/32`. (2) **PROVED** sharp finite-`a` weighted-`l1` conversion `‖w‖_a≤e^a(e^{κe^{-a}}−1)` and `‖K‖_a≤−e^a log(1−θe^{-a})`, both attained at single-site polymers and strictly sharper than earlier report's bounds; **COUNTEREXAMPLE** at the exact sharp boundary: budget `κ=1/4` gives activity norm `0.261857>1/4` (witness `K=1/(4e)`), budget `θ=1/4` gives cumulant norm `0.262254>1/4` (witness `w=−1/(4e)`); exact thresholds `κ_c(1)=0.239164`, `θ_c(1)=0.238848`. (3) **PROVED** common-adapted-norm affine theorem with condition-number penalty `C`: `‖v_K‖≤Cρ^K‖v_0‖+Cδ(1−ρ^K)/(1−ρ)`, thresholds `‖v_0‖≤ε_*/C`, `δ≤ε_*(1−ρ)/C`; **COUNTEREXAMPLE** exact rational pair `A,B` with spectral radius `1/2` each but alternating product growing like `≥(5/4)^k`; **PROVED** monotone-variation telescope (`Σ|Δψ|≤β−α`) and arbitrary-range ceiling `K(β−α)`. |
| **Scope** | Exact algebra / rational-interval arithmetic in the stated sequence, single-polymer scalar-`l1`, and finite-matrix classes. **No actual 4D SU(2) Wilson theorem.** Actual-Wilson sign coherence, weighted-`l2/L2` cumulant bounds, common adapted norm for `A_K`, monotone RG potential, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap remain **OPEN**. |
| **Constants** | `u=e^{-ca n0}`; sign-coherent ceiling `16`; proportional same-sign `16(1−u)`; opposite-sign `16(1+u)`, `17` iff `u≤1/16`, `32=sup_{u<1}16(1+u)`; 16-route `n0^crit` table `(C,c,a)`: `(1,1,1)→19` (exact 19, 17-route 19, 32-route 20), `(1,1,2)→8`, `(1,1,1/2)→45`, `(1,1,1/4)→102` (exact 102, 17-route 103, 32-route 106), `(1,1,1/5)→133` (exact 133, 17-route 134, 32-route 137), `(10^{-4},1,1)→1` (17-route 3, 32-route 5), `(10^{-3},1,1)→9`, `(10^{-3},1,2)→1`; sharp conversion `e^a(e^{κe^{-a}}−1)`, `−e^a log(1−θe^{-a})`; at `a=1`: forward at `κ=1/4` `0.261856923`, inverse at `θ=1/4` `0.262253599`, `κ_c=0.239163342`, `θ_c=0.238848247`, old repair `log(5/4)=0.223143551`; matrix pair `A=[[1/2,1],[0,1/2]]`, `B=A^T`, `AB=[[5/4,1/2],[1/2,1/4]]`, `ρ(AB)=(3+2√2)/4≈1.4571>29/20>1`, even-step lower bound `(5/4)^k` on `(2,1)^T`. |
| **Files** | `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=119 FAIL=0`; pure Python 3 stdlib; `Fraction` exp/log intervals; no file reads; deterministic). |
| **Public one-line summary** | Sign coherence sharpens the wrapping constant from 32 to 16, exact finite-`a` cumulant/activity constants tighten the RG norm budget, and nonnormal linearized maps show spectral radius alone cannot control uniform RG-step errors. |
| **Ledger status change** | C10-L3 sharpened: `17 vs 32` classified by defect sign coherence (sharp ceiling `16`); cumulant/activity specification replaced by sharp finite-`a` constants and exact budget thresholds with boundary counterexamples; uniform step control upgraded to adapted-norm/JSR criterion with exact nonnormal counterexample. Actual-Wilson leaves remain **OPEN**. |

---

## 0. Verdict at a glance

1. **Sign coherence kills the `17 vs 32` ambiguity.** earlier report's `16(1+u)` envelope and `32=sup` are sharp only over sequences whose defects can have opposite signs at `n0` and `2n0`. If `ε_{n0}` and `ε_{2n0}` have the same sign, the sharp constant is exactly `16` for every `u∈(0,1)`; if both arise from the same positive profile `Cn^4e^{-can}`, `|D|=16Cn_0^4u(1−u)≤16Cn_0^4u`. Hence `17` is always valid and `32` is never needed under sign coherence; sign-flip is the exact mechanism producing factors above `16`.
2. **The finite-`a` cumulant/activity conversion has exact sharp constants.** `‖w‖_a≤e^a(e^{κe^{-a}}−1)` and `‖K‖_a≤−e^a log(1−θe^{-a})` (for `κ=‖K‖_a`, `θ=‖w‖_a`, `θe^{-a}<1`), attained at single-site polymers. Both strictly improve earlier report's `e^κ−1` and `θ/(1−θe^{-a})`. At the KP boundary `a/4`, the two norms cross: at `a=1`, `κ≤1/4` only gives `θ≤0.261857>1/4`, and `θ≤1/4` only gives `κ≤0.262254>1/4`. Exact safe thresholds are `κ_c(1)=0.239164` and `θ_c(1)=0.238848`, both below `1/4`.
3. **Per-step spectral radius `<1` is not a uniform step-control hypothesis.** Exact rational `2×2` maps `A,B` each with `ρ=1/2` have alternating product `AB` with `ρ(AB)=(3+2√2)/4>1`, and `(AB)^k(2,1)^T≥(5/4)^k(2,1)^T`; ill-conditioned coordinates amplify errors even though every single-step eigenvalue contracts by `1/2`. A common adapted norm (or `JSR<1`) is required; the correct affine bound carries the condition number `C`, and the threshold is `δ≤ε_*(1−ρ)/C`.
4. **Check suite:** `python3 the working archive report/checks.py` → **119 PASS / 0 FAIL**; pure Python 3 stdlib, exact `Fraction` arithmetic with rigorous `exp`/`log` enclosures, no file reads, deterministic. All statements are algebraic/model-class; actual 4D SU(2) Wilson inputs are untouched and remain `OPEN`.

---

## 1. Sign-coherent sharp wrapping lemma

### 1.1 Setup

Let `ε_n` (`n≥1`) satisfy earlier report's wrapping hypothesis

\[
|\varepsilon_n|\le C n^4 e^{-can}\qquad(C,c,a>0),
\]

and put `u:=e^{-can_0}∈(0,1)` for an integer `n0≥1`. The wrapping combination and the general envelope (earlier report Theorem 1) are

\[
D:=16\varepsilon_{n_0}-\varepsilon_{2n_0},\qquad |D|\le 16(1+u)\,C n_0^4u,
\]

with equality for the opposite-sign witness `ε_{n0}=+Cn_0^4u`, `ε_{2n0}=−C(2n_0)^4u^2`. The question left open is whether the `(1+u)` loss survives for genuine torus defects `ε_n=log Z_n−n^4f`, which need not alternate sign between `n0` and `2n0`.

### 1.2 Theorem 1 (`PROVED`): exact sign classification

> **Theorem 1 (sign-coherent wrapping ceiling).** Let `A:=Cn_0^4u` and `B:=C(2n_0)^4u^2=16Au`.
> 1. **(Same sign, ceiling `16`.)** If `ε_{n0}ε_{2n0}≥0`, then
>    \[
>    |D|=|16\varepsilon_{n_0}-\varepsilon_{2n_0}|
>    \le 16C n_0^4u=16C n_0^4 e^{-can_0}.
>    \]
>    The constant `16` is sharp at every `u∈(0,1)` (witness `ε_{n0}=+Cn_0^4u`, `ε_{2n0}=0`; with strict same-sign witness take `ε_{2n0}→0^+`).
> 2. **(Proportional sign-coherent decay.)** If `ε_{n0}=+Cn_0^4u` and `ε_{2n0}=+C(2n_0)^4u^2` (or both with the minus sign), then
>    \[
>    |D|=16C n_0^4u(1-u)\le 16C n_0^4u.
>    \]
> 3. **(Opposite signs, exact envelope.)** If `ε_{n0}ε_{2n0}<0`, then
>    \[
>    |D|=16|\varepsilon_{n_0}|+|\varepsilon_{2n_0}|
>    \le 16C n_0^4u(1+u),
>    \]
>    with equality at `ε_{n0}=+A`, `ε_{2n0}=−B` (and symmetrically for reversed signs).

**Proof.** Write `a=|ε_{n0}|≤A`, `b=|ε_{2n0}|≤B=16Au`.

(1) If both are nonnegative, `D=16a−b`; if both are nonpositive, `D=−16a+b`. In either case `|D|=|16a−b|≤max(16A,B)=16A` because `B=16Au≤16A` (as `u≤1`). At `ε_{n0}=A`, `ε_{2n0}=0`, `D=16A`, proving sharpness.

(2) Direct substitution: `D=16A−16Au=16A(1−u)`. The negative case gives the same absolute value.

(3) Opposite signs make the two terms add: `|D|=16a+b≤16A+B=16A(1+u)`, attained at the stated corner. ∎

### 1.3 Corollaries: exact status of `17` and `32`

1. **Sign-coherent route uses `16`, never `17` or `32`.** Under the hypothesis of Theorem 1(1), `|D|≤16Cn_0^4e^{-can_0}`; in particular the unqualified constant `17` is valid with slack `1`, and `32` is wasteful by a factor approaching `2`.
2. **`17` boundary unchanged in full generality.** Over arbitrary sign-changing sequences, `16(1+u)≤17⇔u≤1/16⇔can_0≥log 16`; at `u=1/8` the opposite-sign witness has factor `18>17`.
3. **`32` is exactly the sign-flip penalty.** `sup_{0<u<1}16(1+u)=32` is not attained at finite `u`; it is required only because `ε_{n0}` and `ε_{2n0}` may have opposite signs. For sign-coherent defects the sharp uniform ceiling over `u∈(0,1]` is `16` (attained in the limit `u→1` only with `ε_{2n0}=0`; for `u<1`, `16` is attained as the `ε_{2n0}=0` ceiling).
4. **Sharp `n0^crit` route.** The sign-coherent threshold is the smallest `n0` (after the last violation) with
   \[
   16C n_0^4 e^{-can_0}\le \frac{2}{137},
   \]
   which coincides with earlier report's exact-envelope route `16C n^4e^{-can}(1+e^{-can})≤2/137` on all tested points and always beats or matches the `17`/`32` routes. Certified table (`checks.py` §A, exact rational `exp` intervals; earlier report's exact/17/32 columns independently reproduced):

| `(C,c,a)` | `16`-route (new) | exact envelope (earlier report) | `17`-route | `32`-route |
|---|---:|---:|---:|---:|
| `(1,1,1)` | **19** | 19 | 19 | 20 |
| `(1,1,2)` | **8** | 8 | 8 | 9 |
| `(1,1,1/2)` | **45** | 45 | 45 | 47 |
| `(1,1,1/4)` | **102** | 102 | 103 | 106 |
| `(1,1,1/5)` | **133** | 133 | 134 | 137 |
| `(10^{-4},1,1)` | **1** | 1 | 3 | 5 |
| `(10^{-3},1,1)` | **9** | 9 | 9 | 10 |
| `(10^{-3},1,2)` | **1** | 1 | 2 | 1 |

(For `(10^{-3},1,2)`, the `32`-route is admissible at `n=1` while `17` is not yet admissible because `e^{-2}>1/16`; hence `17` and `32` routes are not ordered, while the `16`-route equals the exact route everywhere.)

5. **Actual-Wilson status.** For actual torus free energies `ε_n=log Z_n−n^4f`, sign coherence is not proved here. It would follow, for example, from a definite-sign/monotonicity theorem `log Z_n≤n^4f` (or `≥`) for all `n≥n0`. Until such a theorem or a definite sign flip is established, actual-Wilson wrapping remains **OPEN**; Theorem 1 is an exact sequence-class ceiling.

---

## 2. Sharp finite-`a` cumulant/activity norm conversion

### 2.1 Norm and setting

On finite connected supports `c` (plaquette sets, with the usual `sup_x` translation convention), let `K_c` be the scalar connected spin-network/Ursell cumulant and `w_c:=e^{K_c}−1` the cluster activity, and define earlier report's weighted `l1` norm

\[
\|z\|_a:=\sup_x\sum_{c\ni x}|z_c|\,e^{a|c|},\qquad a>0,\quad |c|\ge1.
\]

This is the scalar polymer-`l1` specification. The orthogonal basis / weighted-`l2` issues of earlier report, earlier report and earlier report are independent and not touched here.

### 2.2 Theorem 2 (`PROVED`): exact sharp constants

> **Theorem 2 (sharp cumulant↔activity conversion).** Let `κ:=‖K‖_a` and `θ:=‖w‖_a`.
> 1. If `κ<∞`, then
>    \[
>    \|w\|_a\le e^a\bigl(e^{\kappa e^{-a}}-1\bigr).
>    \]
>    The bound is attained by a translation-invariant single-site polymer system with `K_c=κe^{-a}` for every site polymer `c={x}` (all other `K_c=0`).
> 2. If `θ<∞` and `θe^{-a}<1` (so every `|w_c|<1`), then `K_c=log(1+w_c)` is well defined and
>    \[
>    \|K\|_a\le -e^a\log\bigl(1-\theta e^{-a}\bigr).
>    \]
>    The bound is attained by single-site polymers with `w_c=−θe^{-a}` for every site `x` (all other `w_c=0`).

**Proof.** (1) Put `t_c:=|K_c|`. For every `x` and every `c∋x`, the term `t_ce^{a|c|}` is part of the defining sum, so `t_ce^{a|c|}≤κ`; hence `t_c≤κe^{-a|c|}≤κe^{-a}`. Since `|e^{K_c}−1|≤e^{t_c}−1` and `t↦(e^t−1)/t` is increasing on `(0,∞)`,

\[
|w_c|\le t_c\,\frac{e^{\kappa e^{-a}}-1}{\kappa e^{-a}}
\]

(the `κ=0` case is trivial). Multiplying by `e^{a|c|}` and summing over `c∋x` gives

\[
\sum_{c\ni x}|w_c|e^{a|c|}
\le \frac{e^{\kappa e^{-a}}-1}{\kappa e^{-a}}\sum_{c\ni x}t_c e^{a|c|}
\le \kappa\,\frac{e^{\kappa e^{-a}}-1}{\kappa e^{-a}}
=e^a\bigl(e^{\kappa e^{-a}}-1\bigr).
\]

Taking `sup_x` proves the claim; the single-site choice has one polymer through each `x`, so `‖K‖_a=κ` and `‖w‖_a=e^a(e^{κe^{-a}}−1)`, proving sharpness.

(2) For each `c∋x`, `|w_c|e^{a|c|}≤θ`, so `|w_c|≤θe^{-a|c|}≤θe^{-a}<1`. For real `w_c`, `|log(1+w_c)|≤−log(1−|w_c|)`. Since `u↦−log(1−u)/u` is increasing on `(0,1)`, `|K_c|≤|w_c|\,[-\log(1-\theta e^{-a})/(\theta e^{-a})]`. Multiplying by `e^{a|c|}` and summing gives `∑_{c∋x}|K_c|e^{a|c|}≤-e^a\log(1-\theta e^{-a})`. The single-site negative choice gives equality: `‖w‖_a=θ` and `‖K‖_a=e^a[-\log(1-\theta e^{-a})]`. ∎

### 2.3 Strict domination of earlier report's bounds

Both sharp bounds strictly improve earlier report Theorem 2 for every positive `κ` or `θ`:

\[
e^a(e^{\kappa e^{-a}}-1)=\int_0^\kappa e^{se^{-a}}\,ds\le \int_0^\kappa e^s\,ds=e^\kappa-1,
\]
\[
-e^a\log(1-\theta e^{-a})\le \frac{\theta}{1-\theta e^{-a}},
\]

because `−log(1-u)≤u/(1-u)` with `u=θe^{-a}`. Equality occurs only in the degenerate limits `κ→0` or `θ→0` (or `a→∞`). `checks.py` §B certifies strict interval improvements on rational grids `a∈{1/2,1,2}`, `κ,θ∈{1/11,1/10,1/4}`.

### 2.4 Exact budget thresholds and boundary counterexamples

In the `(CF)_SN` budget language, `w` is the cluster activity entering the KP norm `θ≤a/4`; `K=log(1+w)` is the cumulant. Theorem 2 gives the exact worst-case conversions at the finite parameter `a`:

- **Cumulant-bounded implies activity-bounded.** `‖K‖_a≤κ` gives `‖w‖_a≤e^a(e^{\kappa e^{-a}}−1)`. To ensure `‖w‖_a≤a/4`, the exact threshold is
  \[
  \kappa\le \kappa_c(a):=e^a\log\!\Bigl(1+\frac{a}{4}e^{-a}\Bigr)<\frac a4.
  \]
  At `a=1`: `κ_c(1)=0.239163341656...<1/4`. The earlier report repair `κ≤log(1+a/4)=0.223143551...` is sufficient but strictly conservative by about `7%`.

- **Activity-bounded implies cumulant-bounded.** `‖w‖_a≤θ` gives `‖K‖_a≤−e^a\log(1−θe^{-a})`. To ensure `‖K‖_a≤a/4`, the exact threshold is
  \[
  \theta\le \theta_c(a):=e^a\Bigl(1-e^{-(a/4)e^{-a}}\Bigr)<\frac a4.
  \]
  At `a=1`: `θ_c(1)=0.238848246530...<1/4`.

- **Boundary counterexamples (`COUNTEREXAMPLE`).** At `a=1`, the naive budget `κ=1/4` admits the single-site polymer `K_c=1/(4e)` with `‖K‖_1=1/4` but `‖w‖_1=e(e^{1/(4e)}−1)=0.261856922902...>1/4`. Dually, `w_c=−1/(4e)` has `‖w‖_1=1/4` but `‖K‖_1=−e\log(1−1/(4e))=0.262253598936...>1/4`. Thus even at the exact `a/4` boundary neither norm bound implies the other budget at the same constant.

- **earlier report rational witnesses lie on the sharp curves.** For `K_c=1/11` at `a=1`, `κ=e/11=0.24711653<1/4`, and the sharp formula gives `e(e^{1/11}−1)=0.258697359...>1/4`, equal to the actual single-site norm; earlier report's old bound `e^{e/11}−1=0.280328...` is strictly larger. For `w_c=−1/11`, `θ=e/11<1/4`, and the sharp inverse formula gives `e\log(11/10)=0.259079930...>1/4`, equal to the actual cumulant norm; the old bound is `θ/(1−θ/e)=e/10=0.271828...`. All sharp boundary inequalities are certified by rational interval arithmetic in `checks.py` §B.

- **Repair for consumers.** State which norm `θ_W` bounds. If `θ_W` bounds the activity norm and a cumulant bound is needed at level `a/4`, require `θ_W≤θ_c(a)` (or use the exact bound `−e^a\log(1−θ_We^{-a})`); if `θ_W` bounds the cumulant norm, require `κ≤κ_c(a)` (or use `e^a(e^{κe^{-a}}−1)`). The earlier report product-rule budget `θ_0+θ_W+θ_0θ_W` and weighted-`l2` basis norms remain separate constraints.

---

## 3. Uniform step control: common adapted norm, JSR obstruction, and monotone telescope

### 3.1 Common-adapted-norm affine theorem (`PROVED`)

The `(CB1)` telescope controls `Σ_r(2ε_{r,1}+ε_{r,2})≤ε_*`. earlier report treated scalar contraction `|ψ_{r+1}−ψ_*|≤ρ|ψ_r−ψ_*|+δ`. A linearized RG step in coordinates generally has a family of maps `A_r`, and only their eigenvalues/spectral radii may be known. The correct finite-dimensional extension is:

> **Theorem 3 (affine contraction in a common adapted norm).** Let `v_{r+1}=A_rv_r+b_r` in `ℝ^d`, and suppose there is an invertible `S` and matrices `D_r` with `A_r=S^{-1}D_rS`, `‖D_r‖_2≤ρ<1` for all `r`, and `C:=‖S‖_2‖S^{-1}‖_2` (the coordinate condition number). If `‖b_r‖_2≤δ`, then
> \[
> \|v_K\|_2\le C\rho^K\|v_0\|_2+C\delta\,\frac{1-\rho^K}{1-\rho}.
> \]
> Consequently `‖v_K‖_2≤ε_*` for all `K` whenever
> \[
> \|v_0\|_2\le\frac{\varepsilon_*}{C},\qquad \delta\le\frac{\varepsilon_*(1-\rho)}{C}.
> \]

**Proof.** Put `e_r:=‖Sv_r‖_2`. Then `Sv_{r+1}=D_rSv_r+Sb_r`, so `e_{r+1}≤ρe_r+‖S‖_2δ`. Induction gives `e_K≤ρ^Ke_0+‖S‖_2δ(1−ρ^K)/(1−ρ)`. Since `v_K=S^{-1}(Sv_K)`, `e_0≤‖S‖_2‖v_0‖_2`, and `‖S^{-1}‖_2‖S‖_2=C`, the displayed bound follows. At `‖v_0‖=ε_*/C` and `δ=ε_*(1−ρ)/C` the right-hand side equals `ε_*(ρ^K+1−ρ^K)=ε_*` exactly. ∎

For `C=1` this reduces to earlier report's scalar affine theorem. The penalty `C` cannot be dropped merely from knowing each `A_r` individually has spectral radius `<1`.

### 3.2 Counterexample (`COUNTEREXAMPLE`, exact rational): spectral radius `<1` is not uniform step control

Take

\[
A=\begin{pmatrix}1/2&1\\0&1/2\end{pmatrix},\qquad
B=A^{T}=\begin{pmatrix}1/2&0\\1&1/2\end{pmatrix}.
\]

- Both have characteristic polynomial `(λ−1/2)^2`, hence spectral radius `ρ(A)=ρ(B)=1/2` (and each satisfies `A^2=A−1/4\,I`).
- Their product is
  \[
  AB=\begin{pmatrix}5/4&1/2\\1/2&1/4\end{pmatrix},\qquad
  \operatorname{tr}AB=\frac32,\quad\det AB=\frac1{16},
  \]
  with eigenvalues `λ_±=(3±2√2)/4`. Using `√2>7/5` (since `49/25<2`),
  \[
  \lambda_+=\frac{3+2\sqrt2}{4}>\frac{3+14/5}{4}=\frac{29}{20}>1,
  \]
  so `ρ(AB)>1`.
- Explicit growth: with `v_0=(2,1)^T`, `ABv_0=(3,5/4)^T≥(5/4)(2,1)^T` componentwise. Since `AB` has nonnegative entries, induction gives
  \[
  (AB)^k v_0\ge (5/4)^k v_0\qquad(k\ge1),
  \]
  so the alternating sequence `v_{2k}=(AB)^kv_0` (apply `B`, then `A`, repeatedly) grows exponentially: `v_2=(3,5/4)`, `v_4=(35/8,29/16)`, etc.

Therefore a criterion that replaces the contraction factor by the per-step spectral radius `1/2` would wrongly predict summable geometric errors, while the actual alternating nonnormal maps have joint spectral radius `>1` and amplify perturbations and accumulated drifts without bound. Uniform step control needs a common adapted norm with `sup_r‖A_r‖_*<1` (equivalently joint spectral radius `<1`, with any `ρ∈(JSR,1)` and condition constant `C` in Theorem 3).

### 3.3 Monotone-potential telescope and arbitrary-range ceiling (`PROVED`)

For comparison, a bounded Lyapunov/potential monotone along the RG flow removes per-step summability altogether:

> **Proposition 4 (variation telescope).** Let `ψ_r∈[α,β]` for `r=0,…,K`.
> 1. If `(ψ_r)` is monotone (nondecreasing or nonincreasing), then
>    `Σ_{r=0}^{K-1}|ψ_{r+1}−ψ_r|=|ψ_K−ψ_0|≤β−α`, sharp at endpoints.
> 2. With no monotonicity, `Σ_{r=0}^{K-1}|ψ_{r+1}−ψ_r|≤K(β−α)`, sharp by alternating `α,β,α,…`.

**Proof.** (1) Monotonicity makes the differences same-signed and the sum telescopes; endpoint sequence `α,α,…,α,β` attains `β−α`. (2) Each term is at most `β−α`; alternating endpoints attains it every step. ∎

This gives an alternative to geometric contraction if one proves a bounded monotone free-energy potential along the reference actions; the product-class counterexample of earlier report shows that without monotonicity or contraction a uniform range/norm bound is not summable. Actual-Wilson monotonicity and the common adapted norm for `A_K` are **OPEN**.

---

## 4. Ledger impact, scope, and consumers

- **C10-L3 - wrapping `17 vs 32`:** sharpened to the sign-coherent theorem: constant `16` whenever `ε_{n0}ε_{2n0}≥0`; `16(1−u)` for proportional same-sign profiles; opposite signs are the exact source of `16(1+u)` and `32`; `17` iff `u≤1/16` in general. Certified route table shows the `16`-route equals the exact envelope route and beats/matches `17`/`32`.
- **C10-L3 - cumulant/norm specification:** replaced earlier report's non-sharp conversion by exact sharp finite-`a` constants `e^a(e^{κe^{-a}}−1)` and `−e^a\log(1−θe^{-a})`, with single-site sharpness, strict domination, exact budget thresholds `κ_c(a)`, `θ_c(a)`, and boundary counterexamples at `a=1`. This answers "what is the optimal specification at finite `a`" within the scalar `l1` polymer class.
- **C10-L3 - uniform step control:** added the common-adapted-norm affine theorem with condition number `C` and thresholds `‖v_0‖≤ε_*/C`, `δ≤ε_*(1−ρ)/C`; exact rational nonnormal counterexample shows per-step spectral radius `<1` (even `1/2`) is insufficient and a common adapted norm/JSR condition is required; added sharp monotone-variation telescope and arbitrary-range ceiling.
- **Not changed / OPEN:** actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, global lattice sign, mass gap. In particular the actual-Wilson hypotheses of sign coherence of `log Z_n−n^4f`, weighted-`l2/L2` cumulant bounds, a uniform adapted norm for `A_K`, and a monotone RG potential are explicitly **OPEN**; none of the sequence, single-polymer, or matrix results is an actual-Wilson estimate.
- **Consumers:** earlier report/earlier report live verdict card and G10; C10-L3 lane; earlier report/E3 testbed can rerun `checks.py`; earlier report/196 consumer cards should use the exact thresholds `κ_c(a)`, `θ_c(a)` and the `C`-penalized affine bound, and record sign coherence / adapted norm as named missing hypotheses.

## 5. Reproduction and labels

- **Files:** `the working archive report/CLAIM.md`, `the working archive report/REPORT.md`, `the working archive report/checks.py`, `the working archive report/checks.log`.
- **Run:** `python3 the working archive report/checks.py > the working archive report/checks.log` → `SUMMARY: PASS=119 FAIL=0` (exit 0). Pure Python 3 stdlib; exact `Fraction` arithmetic; `exp` and `ln` enclosed by Taylor/atanh series with explicit rational remainders; no file reads; deterministic.
- **Labels:** **PROVED** - Theorem 1 sign-coherent wrapping ceiling and sharpness/classification, certified route table; Theorem 2 sharp finite-`a` cumulant/activity constants and exact thresholds; Theorem 3 adapted-norm affine bound; Proposition 4 variation telescope/ceiling. **COUNTEREXAMPLE** - opposite-sign wrapping witness to any constant `<32` and to `17` for `u>1/16` (sequence class); single-site boundary witnesses `K=1/(4e)`, `w=−1/(4e)` to same-budget preservation at `a/4`; alternating nonnormal matrices `A,B` to spectral-radius-only uniform step control (finite-matrix class). **OPEN** - actual 4D SU(2) Wilson sign coherence, weighted-`l2/L2` `(CF)_SN`, adapted norm for `A_K`, monotone RG potential, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
