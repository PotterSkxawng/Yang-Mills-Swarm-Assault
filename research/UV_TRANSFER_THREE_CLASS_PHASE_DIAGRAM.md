# earlier report - Sharp UV-transfer phase diagram for C13-L4: three trajectory classes, critical exponent ν=2, exact n₀ criterion, and SU(2) Wilson instantiation

## Integrator card

| Field | Content |
|---|---|
| **Ledger item moved** | **C13-L4** - critical exponent `ν > 2`, sharp `n0` criteria, trajectory thresholds, actual-Wilson instantiation. Status change: `OPEN →` **closed at the trajectory-class algebra level** (`PROVED` for band/floor/step-invariant classes, with exact rational necessity witnesses), **`PROVED-CONDITIONAL`** for the step-invariant class (`STEP_INV` of the 2026-12-23 trajectory audit), **`COUNTEREXAMPLE`** for the unqualified all-prefix terminal-`h` claim, and **actual 4D SU(2) Wilson instantiation reduced to named `OPEN` roots** (not proved). |
| **Exact claims / labels** | `PROVED`: Theorem 1 (sharp `G`-criterion `D'G² ≤ R1(β)`), Theorem 2 (exact sharp thresholds in `T0/T1/T2`), Theorem 3 (`ν>2` power-sum bound; `ν=2` exact logarithmic divergence slope `2/A_L`), Theorem 4 (sharp `n0=⌈8E/A_L⌉` and general `m_c=2E/(A_L/2−c)` in `T0/T1`; `n0=1` in `T2`). `COUNTEREXAMPLE`: exact rational witnesses proving every threshold sharp and the all-prefix terminal-`h` failure. `PROVED-CONDITIONAL`: `T2` membership of the Wilson exact-shooting trajectory under `STEP_INV`. `OPEN`: actual Wilson existence/mass gap, `E` (Hyp. 10.16 clustering), `(I1)`, `(I2)`, Remark 4.7 source reading. |
| **Scope** | Internal band/class algebra of the Smith admitted-history system (Lemma 4.3, Prop. 4.30, Prop. 4.38) and exact rational arithmetic; `T2` is the conditional step-invariant interval supplied by earlier report. **No 4D SU(2) Wilson existence, continuum, or mass-gap theorem is claimed.** |
| **Constants** | `A_L=c_G log L`, `D'=3A_L/2+2E`, `E₂=ρ=max(2E−A_L/2,0)≤D'`, `R1(β)=β(2+β)`, `R2(β)=R1/(1+β)²`; at `β=1/7`: `R1=15/49`, `R2=15/64`; `C_ν=2^{ν/2+1}/(A_L(ν−2))`, `C_6=4/A_L`, `C_8=16/(3A_L)` (`C_8=16/3` at `A_L=1`); `n0=⌈8E/A_L⌉`; SU(2) fundamental `c_G=11/(3π²)`, `A_L=(11/(3π²))log L`; `T2` threshold `h ≥ (49/10)A_L=(539/(30π²))log L`; sufficient block-factor bound `log L ≤ (30π²/539)e^{20} > 2.6×10^8`. |
| **Files** | `the working archive report/CLAIM.md`, `REPORT.md`, `checks.py` (SHA-256 `fd0ef722…af131f`), `checks.log` (SHA-256 `b2b82eda…fde0e`); `python3 checks.py` → **157 PASS / 0 FAIL**, pure stdlib, deterministic. |
| **One-line public summary** | A three-class phase diagram for Balaban-Smith UV transfer: the single sharp criterion is `D'G²≤R1(β)`; the terminal-`h` form needs exactly the terminal-floor datum `G≤g_N`, automatic under step-invariance, which also sharpens the threshold to `(3A_L/2)/h≤R1` and removes `E` and `n0`; `ν=2` is the exact critical exponent in every class. |
| **Opening exploited** | earlier report Theorem B (`ν>2`) and Theorem C (`n0` sharpness); earlier report Theorem 2 (terminal-`h` trajectory thresholds, conditional step-independence closure); earlier report (step-invariance `b_j≡b=A_L` ⇒ per-step `[A_L/2,3A_L/2]`); earlier report Theorems 1/3 (single sharp band criterion; `n0` threshold); earlier report item 5 (adjudication that the terminal-`h` criterion holds for `n=N` and all prefixes only under positive increments). |
| **Repro** | `python3 the working archive report/checks.py > the working archive report/checks.log`; Smith TeX snapshot SHA-256 `513bc045c79119860537e0510b38d0267fb1f45a98c001970b0c36ad8fbb5142`. |

---

## 1. Setup and the three nested trajectory classes

Let `A:=A_L=c_G log L>0`, let `E≥0` be the **one-loop transient** of Smith's Theorem 4.24 (`|B_n−nA|≤E` for every `n≥0`), `D':=3A/2+2E`, `E₂:=max(2E−A/2,0)`, `R1(β):=β(2+β)=(1+β)²−1`, `R2(β):=1−(1+β)^{−2}=R1(β)/(1+β)²`, `β:=β_B∈(0,1/7]`, `u_k:=g_k^{−2}>0`, terminal `h:=u_N=g_N^{−2}`, `g:=h^{−1/2}`. An **admitted** history has `g_j∈(0,γ]`, i.e. `u_j≥γ^{−2}`, for all `0≤j≤N`. Define the history's actual coupling envelope
\[
G:=G(u):=\max_{0\le j\le N} g_j=\bigl(\min_{0\le j\le N} u_j\bigr)^{-1/2},\qquad U:=G^{-2}=\min_{0\le j\le N}u_j .
\]
Smith's window band (Lemma 4.3, `sec03.tex:2495-2517`) for every admitted history and every `0≤k≤n≤N` reads
\[
\tfrac12A(n-k)-2E\le u_k-u_n\le\tfrac32A(n-k)+2E,\qquad |u_{k+1}-u_k|\le D',\qquad u_k\ge\tfrac12\bigl(u_n+A(n-k)\bigr). \tag{B}
\]

Define three algebraic trajectory classes (all with `g_j≤γ` admitted):

- **`T0` (printed band):** (B) holds.
- **`T1` (terminal floor / pointwise minimal coupling):** (B) holds and `u_k≥h=u_N` for all `k≤N`, equivalently `g_k≤g_N=g` for all `k≤N`, i.e. **`G=g`** (or `G≤g` with `u_N=h`). This is exactly the datum that the maximum coupling is attained at the terminal step.
- **`T2` (step-invariant interval):** `u_N=h` and `A/2≤u_k−u_{k+1}≤3A/2` for all `k<N`. This is the per-step bound proved conditionally in earlier report from Smith Prop. 4.15 (`|\mathcal B_{j+1}−b_j|≤C_1φ(g_j)≤A/2`) together with step-invariance `b_j≡b=A`. Algebraically `T2` implies the two-sided band with constants `(A/2,3A/2)` (and `T2 ⊂ T1 ⊂ T0`); both inclusions are strict (witnesses in §3, §6; `T1\T2: u=(18,18)` at `A=E=1,γ=1/4`; `T0\T1: u=(31,51/2,29)`).

**Source locks (read-only checks in `checks.py` §6).** `sec03.tex` SHA-256 `513bc045…5142`: Lemma 4.3 `\label{s03:lem:band}` (line 2495); Prop. 4.30 `\label{s03:prop:uv}` (line 2679), `(4.28)` lines 2681-2683; `β_B∈(0,1/7]`, `κ_*>6` lines 2673-2674; `h_1=γ^{−2}+2E` and `D'` lines 617-618; `0<γ≤min(γ_B,e^{−10})` lines 607-609; Prop. 4.38 `\label{s03:prop:powers}` line 2579; `c_G=11N_ρC_A/(24π²T_ρ)` line 48; `A_L:=c_G log L` line 49.

---

## 2. Theorem 1 (sharp `G`-criterion; `PROVED`)

Fix `0<G≤γ`. For every `T0` history with `G(u)≤G` and every `0≤m<n≤N`, putting `t=n−m`:
\[
\frac{g_n^2}{g_m^2}=\frac{u_m}{u_n}=1+\frac{u_m-u_n}{u_n}\le 1+D't\,g_n^2\le 1+D'G^2t, \tag{1}
\]
\[
\frac{g_m^2}{g_n^2}=\frac{u_n}{u_m}\le 1+E_2G^2\quad\text{(or }g_m\le g_n\text{ when }u_m\ge u_n\text{)}. \tag{2}
\]
Consequently, if
\[
D'G^2\le R1(\beta),\qquad (G^2+C_\nu)G^4\le\theta_B, \tag{G-crit}
\]
then for all `0≤m<n≤N`
\[
g_n\le\bigl(1+D'g_n^2(n-m)\bigr)^{1/2}g_m\le\bigl(1+D'G^2t\bigr)^{1/2}g_m\le(1+\beta)\sqrt t\,g_m,\qquad g_m\le(1+\beta)g_n, \tag{3}
\]
\[
\sum_{j=0}^{n}g_j^\nu\le g_n^\nu+C_\nu g_n^{\nu-2}=g_n^{\nu-6}\bigl(g_n^6+C_\nu g_n^4\bigr)\le(G^2+C_\nu)G^4 g_n^{\nu-6}\le\theta_B g_n^{\nu-6}\quad(\nu>2). \tag{4}
\]
Here (3) uses `1+D'G²t ≤ 1+R1(β)t ≤ (1+β)²t` for `t≥1`; (2) uses `E₂≤D'` so `1+E₂G²≤1+D'G²≤1+R1=(1+β)²`; (4) is Prop. 4.38 (`sec03.tex:2579-2596`) and `g_n≤G`.

**Sharpness (`COUNTEREXAMPLE`).** If `D'G²>R1(β)`, the two-point `T0` history `N=1`, `u_1=U=G^{−2}`, `u_0=U+D'` satisfies all of (B) (increment `D'` attains the upper band; envelope `u_0≥(u_1+A)/2` since `D'≥A/2`) and has `G(u)=G`, yet
\[
\frac{g_1^2}{g_0^2}=\frac{u_0}{u_1}=1+D'G^2>(1+\beta)^2,
\]
so the first comparison in (3) fails at `(m,n)=(0,1)`. Hence `D'G²≤R1(β)` is **necessary and sufficient** for both comparisons on every class of `T0` histories with a known envelope bound `G` containing this two-point witness; `(4)`'s allowance is a separate sufficient smallness condition.

---

## 3. Theorem 2 (three-class phase diagram; `PROVED` / `PROVED-CONDITIONAL` for `T2`)

Specialising `G` in Theorem 1 and adding the `T2` increment cap gives the complete sharp table:

| Class | Sharp first-comparison condition | Second comparison | Third summation | Proposed exponent | `n0` |
|---|---|---|---|---|---|
| **`T0` band** (`G≤γ` known) | `D'γ²≤R1(β)` (sharp; witness `u_1=γ^{−2}, u_0=γ^{−2}+D'`) | automatic from `D'γ²≤R1`; `2Eγ²≤R2` is **redundant** | `(γ²+C_ν)γ⁴≤θ_B` | `ν>2` sharp | `⌈8E/A⌉` sharp |
| **`T1` terminal floor** (`G=g=h^{−1/2}`) | `D'/h≤R1(β)` (sharp; witness `u_1=h, u_0=h+D'`) | automatic from `1+E₂/h≤1+D'/h≤(1+β)²`; the `ρ/h≤R2` form is not needed and is not sharp | `(1/h+C_ν)/h²≤θ_B` | `ν>2` sharp | `⌈8E/A⌉` sharp |
| **`T2` step-invariant** (`G=g`, increments `≤3A/2`) | **`(3A/2)/h≤R1(β)`** (sharp; witness `u_1=h, u_0=h+3A/2`) | automatic (`u_m≥u_n ⇒ g_m≤g_n`) | `(1/h+C_ν)/h²≤θ_B` | `ν>2` sharp | **`1`** (all windows) |

**`T0` (band).** This is earlier report Theorem 1 / earlier report Theorem A: the single condition `D'γ²≤R1(β)` suffices and is sharp on admitted band histories; `(U2) 2Eγ²≤R2` is not necessary. At `β=1/7`: `D'γ²≤15/49`.

**`T1` (terminal floor).** `T1 ⊂ T0` has `G=g`, so Theorem 1 gives `D'/h≤R1(β)` and `(1/h+C_ν)/h²≤θ_B` for all `0≤m<n≤N`; sharpness witness `N=1,u=(h+D',h)` lies in `T1`, satisfies `G=g` and violates the first comparison whenever `D'/h>R1`. Since `h≥h_1=γ^{−2}+2E≥γ^{−2}` and `g<h`, `D'/h<D'γ²` whenever `γ>g` (strict for every history with `u_k>h` somewhere), so the `T1` threshold strictly dominates the `T0` threshold. **Exact rational separation** (`checks.log` §2, report): `A=1,E=2,β=1/10,γ=1/5,h=29`: `D'γ²=11/50>21/100=R1` (`T0` fails), `D'/h=11/58≤21/100` (`T1` holds), `u=(65/2,29)` is `T1` and satisfies both comparisons. Second comparison needs no `ρ/h≤R2` condition in the `G`-proof; the non-sharp `(1−ρ/h)^{−1}` bound in earlier report is valid but not needed.

**`T2` (step-invariant).** For `T2`, `u_m−u_n≤(3A/2)t` for `m<n` and `u_n≥h`, so (1) sharpens to
\[
\frac{g_n^2}{g_m^2}\le 1+\frac{3A}{2}\,t\,g_n^2\le 1+\frac{3A}{2}\frac{t}{h}\le (1+\beta)^2t\quad\Longleftrightarrow\quad \frac{3A}{2h}\le R1(\beta). \tag{5}
\]
The witness `N=1, u_1=h, u_0=h+3A/2` lies in `T2` and violates the comparison if `(3A/2)/h>R1(β)`; hence the condition is exact in `T2`. At `β=1/7` this is
\[
h\ge \frac{(3A/2)}{15/49}=\frac{49}{10}A_L=\frac{539}{30\pi^2}\log L\quad\text{for SU(2)}. \tag{6}
\]
Since `3A/2 < D'=3A/2+2E` for `E>0`, `T2` is strictly sharper than `T1` and the unknown transient `E` **drops out of the comparison threshold**. **Exact separation witness** (`checks.log` §2): `γ=10^{−5}, E=2.5×10^9, A=10^9, h=h_1=1.5×10^{10}, β=1/7`: `4Eγ²=1`, `D'γ²=0.65>15/49` (`T0` fails), `D'/h=13/30>15/49` (`T1` fails), `(3A/2)/h=1/10≤15/49` (`T2` holds), and the slope-`A/2` history `(h+A,h+A/2,h)` is `T2` and satisfies all comparisons. Conversely `A=3.2×10^9` gives `(3A/2)/h=0.32>15/49`, and the `T2` witness `(h+3A/2,h)` violates `u_0/u_1=1.32>64/49`.

**Conditional premise for `T2`.** The actual Wilson exact-shooting trajectory is in `T2` **conditional on `STEP_INV`** - earlier report's step-invariance `b_j≡b` from `(B3)(c)`/`lem:secondmoment` plus the step-uniform constants clause, which yields `b=A_L` via `|B_n−nA_L|≤E` and then `|\mathcal B_{j+1}−A_L|≤C_1φ(γ)≤A_L/2`, i.e. `A_L/2≤\mathcal B_{j+1}≤3A_L/2`. That identification is `PROVED-CONDITIONAL` on the canonical unit-lattice rescaling; without it only `T0` (and any independently proved `T1` floor) applies.

---

## 4. Theorem 3 (critical exponent: `ν=2` in every class; `PROVED`)

**Power sums.** By Prop. 4.38 (`sec03.tex:2579-2596`), for every admitted history through `n` and every **`ν>2`**,
\[
\sum_{j=0}^{n}g_j^\nu\le g_n^\nu+\frac{2^{\nu/2+1}}{A(\nu-2)}\,g_n^{\nu-2}=g_n^\nu+C_\nu g_n^{\nu-2}, \tag{7}
\]
using `g_j^\nu=u_j^{−ν/2}≤(\tfrac12u_n+\tfrac12A(n−j))^{−ν/2}=f(n−j)` with `f` decreasing, `f(i)≤∫_{i-1}^{i}f`, and `∫_0^\infty f=(2/A)(ν/2−1)^{−1}2^{ν/2−1}u_n^{1−ν/2}=C_\nu g_n^{ν−2}`. Combined with `g_n≤G` it gives the converted bound (4); it holds in all of `T0,T1,T2` with the same constant `C_ν`.

**Sharpness at `ν=2`.** In `T2` (hence in `T1⊂T0` as well, since `T2⊂T1⊂T0`) take the admissible slope-`A/2` history `u_{n−j}=h+(A/2)j` (`0≤j≤n`; increments exactly `A/2`). Then
\[
\sum_{j=0}^{n-1}g_{n-j}^2=\sum_{j=1}^{n}\frac{1}{h+\tfrac12Aj}\ \ge\ \int_0^n\frac{dx}{h+\tfrac12Ax}=\frac{2}{A}\log\Bigl(1+\frac{An}{2h}\Bigr)\longrightarrow\infty, \tag{8}
\]
while Prop. 4.38's second display (with terminal `n`, `g_n^2=1/h`, `k=0`) gives the matching upper bound `\sum_{j=0}^{n-1}g_j^2≤(2/A)\log(1+An/h)`, so the divergence has **exact logarithmic slope `2/A`**. For `ν<2`, `∫_0^\infty(h+\tfrac12Ay)^{−ν/2}dy=∞` (power divergence). In `T0\T1`, the clamped extremal of §5 differs from the slope-`A/2` profile only in the finitely many terms `j≤4E/A`, so the same `(2/A)\log n` divergence holds in `T0` and `T1`; in the negative-increment band witness (below) the terminal jump changes only `O(1)` terms. Hence **`ν=2` is the exact critical exponent in all three classes**.

**On `κ_*`.** The `g_n^{κ_*−6}` form (Smith's `(4.30)`) is a rewriting of (7): for every `ν>2`, `g_n^\nu+C_\nu g_n^{ν−2}=g_n^{ν−6}(g_n^6+C_\nu g_n^4)`. Uniform-in-`h` control via an allowance `θ_B g_n^{κ−6}` for arbitrary small `g_n` needs `κ≥6` (then `g_n^{κ−6}≤g^{κ−6}≤1` for `κ≥6`, with `κ=6` giving the constant `θ_B` and `κ>6` a decaying factor); Smith's `κ_*>6` and CRE/Lean `κ_*≥7` are **convenient sufficient integer choices, not sharp**. The only critical power-sum exponent is `ν=2`.

---

## 5. Theorem 4 (sharp `n0` criterion; `PROVED`)

Fix `A,E>0`, `γ>0` with `4Eγ²≤1`, and `h≥h_1=γ^{−2}+2E`.

**`T0` and `T1`.** For `m=N−k≥1`, the band lower half and the `T1` floor give
\[
u_k-h\ \ge\ \max\bigl(0,\ \tfrac12Am-2E\bigr). \tag{9}
\]
Hence for every `0<c<A/2`,
\[
u_k\ge h+cAm\quad\text{for all }m\ge m_c:=\frac{2E}{A/2-c}, \tag{10}
\]
because `\max(0,\tfrac12Am-2E)\ge cAm \Leftrightarrow (\tfrac12A-c)m\ge 2E`. At `c=1/4`: `m≥8E/A`, i.e.
\[
n_0=\lceil 8E/A\rceil. \tag{11}
\]
**Sharpness (`COUNTEREXAMPLE`, clamped extremal in `T1⊂T0`).** For every integer `m≥1`, set
\[
w_j:=h+\max\bigl(0,\ \tfrac12Aj-2E\bigr)\quad(0\le j\le m),\qquad u_k:=w_{m-k}. \tag{12}
\]
Then `u` is `T1` (hence `T0`): `w_j−h≥0`; for `j_2>j_1` the difference `w_{j_2}−w_{j_1}` is either `0` in the clamped region `j≤4E/A` (where `j_2−j_1≤4E/A`, so `0≥\tfrac12A(j_2−j_1)−2E`), or at least `\tfrac12A(j_2−j_1)−2E` when one/both are unclamped; upper band holds since `w_{j_2}−w_{j_1}≤\tfrac12A(j_2−j_1)≤\tfrac32A(j_2−j_1)+2E`; increments are `0` or `A/2≤D'`; envelope `w_j≥\tfrac12(h+Aj)` holds because `h≥h_1≥6E≥4E` makes `h≥Aj` in the clamped region `j≤4E/A` and `h+\tfrac12Aj−2E≥\tfrac12h+\tfrac12Aj` (`h≥4E`) in the unclamped region; admittedness holds since `w_j≥h≥γ^{−2}`. Its endpoint gap is `w_m−h=\max(0,\tfrac12Am−2E)`, so for every `m<m_c` this is **strictly less than `cAm`**, violating the desired bound at `m`; at `m=m_c` it is `≥cAm`. Thus (10) is exact for every `0<c<A/2` and `n0=⌈8E/A⌉` cannot be lowered from the band or from `T1`.
At `c=1/4` in `T0` this reproduces earlier report Theorem 3/earlier report Theorem C; when `A<4E`, the older unclamped extremal `u=h+\tfrac12Aj−2E` has a negative final increment (`u_{N−1}<h`, e.g. `A=E=1`: `(9,17/2,8,15/2,7,13/2,6,11/2,5,9/2,6)` with `u_9−u_{10}=−3/2`), leaves `T1`, and is the Remark 4.7 obstruction; the clamped witness (12) stays in `T1` and proves the same threshold there.

**`T2`.** Since `u_{N−m}≥h+\tfrac12Am` for all `m≥1` (increments `≥A/2`), (10) holds for `c=1/4` at **`m_c=1`**: the third bound `u_k≥h+\tfrac14Am` holds on **every** window and `n0=1`. The coefficient `1/4` can be raised to any `c<A/2` (with `m≥1`); `c=A/2` is attained on the slope-`A/2` history and no `c>A/2` follows from the `T2` increment bound. Thus `STEP_INV` removes the `n0` caveat and the unknown transient `E` from the window restriction.

---

## 6. Minimal missing lemma and cross-thread adjudication

1. **All-prefix terminal-`h` claim.** earlier report Theorem 2 asserted the terminal-`h` thresholds `D'/h≤R1`, `ρ/h≤R2` "for all `0≤m<n≤N`". Our classification shows this is true in **`T1`** (hence in `T2`), and **false in `T0\T1`**. Exact witness (`checks.log` §2): `A=1,E=2,β=1/10,γ=1/5,h=29`, `u=(31,51/2,29)` is `T0` and admitted, `D'/h=(11/2)/29=11/58≤21/100=R1`, yet `u_1=51/2<h` (floor fails), `G²=2/51>1/h=1/29`, `D'G²=11/51>21/100`, and at `(m,n)=(0,1)` `u_0/u_1=62/51>121/100=(1+β)²`. The `G`-criterion (Theorem 1) flags the failure through the true envelope `G=1/\sqrt{51/2}`.
2. **Minimal missing lemma.** The exact datum making the terminal-`h` form valid for all `0≤m<n≤N` is the **terminal floor**
   \[
   u_k\ge h=u_N\quad\text{for all }k\le N\quad\Longleftrightarrow\quad G=g_N=h^{-1/2}\quad(\text{equivalently }g_k\le g_N\ \forall k).
   \tag{F}
   \]
   It is strictly weaker than step-invariance: `u=(18,18)` at `A=E=1, γ=1/4, h=18, β=1/7` is `T1` with `D'/h=7/36≤15/49` and `(1/h+C_8)/h²≤1` (comparisons hold) but increment `0∉[1/2,3/2]`, so it is not `T2`. Without (F) one must either use the `T0` envelope `γ` (Smith/earlier report single condition `D'γ²≤R1`) or assume the stronger `T2` interval.
3. **Cross-thread consistency note.** earlier report item 5 describes earlier report's pair `(C1) D'γ²≤R1`, `(C2) E₂γ²≤R2` as the sharp band-only criterion. earlier report Theorem 1 and earlier report Theorem A prove the **single** condition `D'γ²≤R1` is necessary and sufficient on the admitted band class; `(C2)` is a sufficient, non-sharp bound (the second comparison follows directly from `1+E₂γ²≤1+D'γ²≤(1+β)²`, not from `(1−E₂γ²)^{−1}`). Exact check: at `A=1,E=2,β=1/10,γ=1/5`, `(C2)` holds (`E₂γ²=7/50≤21/121`) while `(C1)` fails (`11/50>21/100`); the single `(C1)` is the sharp statement. Our classification uses the single condition throughout.
4. **Notation caution.** The transient `E` of Smith Theorem 4.24 (`|B_n−nA_L|≤E`) is a different constant from the consumer-ledger `E` (Hypothesis 10.16 terminal clustering / mass-gap seed). They must not be identified when quoting `n0=⌈8E/A_L⌉` or `D'=3A_L/2+2E`; under `T2` the transient `E` cancels from (6), which is one reason the `T2` form is the clean actual-Wilson consumer statement.

---

## 7. Actual-Wilson instantiating constants (4D SU(2))

For SU(2) in the fundamental representation, `N_ρ=2`, `C_A=2`, `T_ρ=1/2` gives
\[
c_G=\frac{11N_\rho C_A}{24\pi^2T_\rho}=\frac{11}{3\pi^2}=0.371511\ldots,\qquad A_L=\frac{11}{3\pi^2}\log L, \tag{13}
\]
with certified rational bounds `0.369<c_G<0.372` (`3.14<π<3.15`; `checks.log` §5). `β_B=1/7` is optimal (`R1` strictly increasing). Take `γ≤e^{−10}`, so `h≥h_1=γ^{−2}+2E≥e^{20}` (`e^{20}>4.85×10^8` by exact partial sum; `e^{10}<10^5`, so `γ=10^{−5}<e^{−10}`).

- **`T2` threshold (conditional on `STEP_INV`).** (6) holds automatically whenever `h≥(49/10)A_L`. Since `h≥e^{20}`, it holds for every block factor `L` with
  \[
  \log L\le \frac{30\pi^2}{539}e^{20},
  \]
  certified `>2.6×10^8` (so all `L` up to `exp(2.6×10^8)`), and for larger `L` one simply takes `γ` smaller so that `h_1≥(49/10)A_L`. The transient `E` does not appear in (6); it only raises `h_1`, which strengthens the inequality. Thus under `STEP_INV`, the sharp comparison threshold is numerically satisfied for SU(2) for all realistic block factors without needing an explicit value of the unprinted transient `E`.
- **Third summation allowance.** `(1/h+C_ν)/h^2≤\theta_B` holds for every `h≥\max(e^{20},\sqrt{(1+C_\nu)/\theta_B})` (since for `h≥1`, `1/h+C_\nu≤1+C_\nu`). At `L=2`, `0.25<A_L<0.26`; for `ν=8`, `C_8=16/(3A_L)∈(20,21)` (`checks.log` §5). `θ_B>0` is a printed allowance; the threshold is explicit in it.
- **`T0` threshold.** `D'γ²≤15/49` with `D'=3A_L/2+2E` depends on the unprinted transient `E`; it is satisfiable for sufficiently small `γ` because `E` is finite for fixed data (Smith's existence of admissible `γ`), but no explicit numeric `γ` follows without a numerical bound on `E`. `(U2) 2Eγ²≤15/64` is unnecessary.
- **`n0`.** In `T0/T1`, `n0=⌈8E/A_L⌉` involves the same unprinted transient `E` and cannot be evaluated numerically for actual Wilson from printed data; under `T2` it disappears (`n0=1`, all-window bound `u_k≥h+(A_L/2)(N−k)≥h+(A_L/4)(N−k)`).
- **Critical exponent.** Every `ν>2` works with explicit `C_ν=2^{ν/2+1}/(A_L(ν−2))`; `κ_*>6`/`κ_*≥7` are sufficient integer choices for the `g_n^{κ−6}` form (`κ=6` already gives a uniform constant); `ν=2` diverges logarithmically with exact slope `2/A_L=6π²/(11 log L)` (`≈7.77` at `L=2`).

**Scope and OPEN roots.** `T0` membership of the actual Wilson exact-shooting trajectory is Smith Theorem 4.8(ii), `PROVED-CONDITIONAL` on Balaban's printed package `(B1)-(B4)` with the Remark 4.7 reading `R47` (`PROOF SKETCH WITH GAPS`) and `(B5)/(B6)`; `T2` membership additionally requires `STEP_INV` (earlier report's canonical unit-lattice identification, `PROVED-CONDITIONAL`). Actual 4D SU(2) Wilson existence, continuum limit, the clustering input `E` (Hyp. 10.16), `(I1)`, `(I2)`, literal L10, all-field E1/E4/Wightman, uniqueness and mass gap remain **`OPEN`**; Clay remains open. No toy, finite-model, or conditional band statement here is an actual-Wilson theorem.

---

## 8. Reproduction, checks, and credits

`python3 the working archive report/checks.py > the working archive report/checks.log` → **157 PASS / 0 FAIL** with the read-only Smith TeX snapshot present (143 exact-arithmetic checks plus 14 source-anchor checks; §6 skips cleanly when the snapshot is unavailable, leaving 143 PASS / 0 FAIL). Pure Python stdlib, exact `Fraction` arithmetic except one labelled floating-point sanity ratio in §3:
1. base algebra `R1,R2`, `β=1/7` values, `E₂≤D'`, `C_6,C_8,C_10`;
2. `G`-criterion and sharpness witnesses: `T0` witness `(61/2,25)`, mid-step `(31,51/2,29)`, `T1` an earlier working report and sharpness at `γ=10^{−5},E=2.3×10^9`, `T2` strict improvement and sharpness, `T1\T2`, affine histories;
3. `ν=4,6,8,10` power sums, `ν=6` uniform conversion, exact `ν=2` dyadic increment lower bounds and numerical sanity;
4. clamped extremal and `n0` sharpness for `(A,E)=(1,1),(2,1),(3,1),(1,1/8),(2,3/4)`, general `c=1/8,3/16`, negative-increment band witness, `T2 n0=1`;
5. SU(2) constants `c_G=11/(3π²)`, exact `e^{20}>4.85×10^8`, `(30π²/539)e^{20}>2.6×10^8`, block-factor checks, `L=2` `C_8` bounds, third-condition threshold, `E` cancellation;
6. read-only Smith TeX anchors (SHA-256 and 14 exact substrings).

**Credits.** A. T. Smith, Zenodo 24094979 (CC-BY-4.0), `paper_src/gen/sec03.tex` snapshot (SHA-256 `513bc045…5142`); T. Bałaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher-OCR extracts, cited only); campaign seed threads earlier report, earlier report, earlier report, earlier report, earlier report (reports/scripts in the internal archive; not copied). No external code copied; checks read the local TeX snapshot read-only.

**Final labels.** `PROVED`: Theorems 1-4 on the trajectory classes `T0,T1,T2`; exact rational witnesses and SU(2) rational bounds. `COUNTEREXAMPLE`: exact `T0\T1` witness `(31,51/2,29)`, `T0/T1/T2` sharpness witnesses, negative-increment band witness, `ν=2` divergence. `PROVED-CONDITIONAL`: `T2` realisation via earlier report `STEP_INV` (canonical unit-lattice identification). `OPEN`: actual 4D SU(2) Wilson existence, continuation, mass gap, `E` (Hyp. 10.16), `(I1)`, `(I2)`, full Remark 4.7 source reading, all-field E1/E4/Wightman. Clay Yang-Mills `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
