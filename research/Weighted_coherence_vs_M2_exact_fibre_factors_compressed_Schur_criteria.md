# report - B3 Breach-Constructive/Adversarial: Weighted coherence (W) vs M2 and compressed Schur

**Slot:** report (Opening 15, role B3 Breach-Constructive/Adversarial) · **Wave:** report · **Date:** 2026-12-23

**Labels:** `PROVED` (measure-agnostic Hilbert-space algebra or exact finite algebra), `PROVED-CONDITIONAL` (explicit named hypotheses), `NUMERICAL`, `COUNTEREXAMPLE` (scope-stated), `QUOTE`, `OPEN`. No claim below is a proof or disproof of actual 4D SU(2) Wilson `(W)`/M2 or of the Clay mass gap.

---

## 0. Bottom line

1. **Actual 4D SU(2) Wilson status: `OPEN`.** Neither the weighted coherence bound `(W)`, nor direct M2 `κ ≤ K/n'^2`, nor a uniform fibre margin `α_D` is proved or refuted for actual Wilson or its intermediate non-Wilson tower laws. Every result here is exact Hilbert-space algebra, exact rational block arithmetic, or a non-Wilson/Gaussian/1D testbed. Clay remains `OPEN`.
2. **Exact fibre-factor equivalence, sharpened and de-collided (`PROVED`).** For any positive block operator `T=[[A,C],[C*,D]]` with `A,D≻0`, `Λ:=||A^{-1/2}C*||²`, `κ:=||D^{-1/2}C*A^{-1/2}||²`, the sharp comparison uses the spectrum of `D` **restricted to `K=closure(Ran C*)`**:
   `(d_max*)^{-1} Λ ≤ κ ≤ (d_min*)^{-1} Λ`, where `d_min*=λ_min(D|_K)`, `d_max*=λ_max(D|_K)`.
   With global bounds this yields
   `c0^{-1}Λ ≤ τ_T^{-1}Λ ≤ τ_D^{-1}Λ ≤ d_max^{-1}Λ ≤ κ ≤ d_min^{-1}Λ = α_DΛ ≤ αΛ`,
   where `τ_D:=||D||=λ_max(D)`, `τ_T:=||T||`, `c0:=|X'|/n'^4=(L/n)^4`, `α_D:=||D^{-1}||`, `α:=||T^{-1/2}PT^{-1/2}||`. The sharp lower factor is `τ_D^{-1}=λ_max(D)^{-1}`; replacing it by `τ_T^{-1}` (report) or `c0^{-1}` is valid but conservative, and replacing `α_D` by `α` is valid but strictly looser (`α=∞` possible while `α_D<∞`). Full constant dictionary and collision warnings are in §1.
3. **(W) ↔ M2 is exactly equivalent up to `(α_D, τ_D≤τ_T≤c0)` (`PROVED`).** Let `C_W:=n'^2Λ=sup_g ||Σ_x w_x(g)||²/(n'^6 A(g))` in 4D. Then
   `κ ≤ α_D C_W/n'^2` and `C_W ≤ τ_D n'^2 κ ≤ τ_T n'^2 κ ≤ c0 n'^2 κ`.
   Hence `(W)_K ⇒ M2_{α_DK}` and `M2_{K'} ⇒ (W)_{τ_DK'} ⇒ (W)_{c0K'}`. Under uniform `0<m_0≤λ_min(D)` and `λ_max(D)≤M_0<∞`, the two are equivalent with exact best-constant conversion; without the lower bound the forward implication fails (S1 family), without the upper bound the reverse fails (S2 family, which has `τ_D=n'^2→∞` and is excluded on a fixed-aspect tower once `n'^2>c0`). This settles the report “S2 objection” and makes all earlier working reports constants explicit.
4. **Direct compressed-operator criteria: exact iff criterion proved; naive criteria refuted (`PROVED`/`COUNTEREXAMPLE`).** `κ≤ε` is equivalent to each of: `C D^{-1}C*≼εA`; `C*A^{-1}C≼εD`; `D≽ε^{-1}C*A^{-1}C`; block positivity `[[εA,C],[C*,D]]≽0`; `S:=A−CD^{-1}C*≽(1−ε)A`; `S_v:=D−C*A^{-1}C≽(1−ε)D`; the coarse-only resolvent compression `G:=U*T^{-1}U=S^{-1}≼(1−ε)^{-1}A^{-1}`; and the off-diagonal angle inequality `|<C*g,h>|²≤ε<g,Ag><h,Dh>`. In contrast, `C*C=QT²Q−A²` shows weighted coherence is exactly `Λ≤K/n'^2`, but `||QT²Q−A²||_A≤K/n'^2` alone does **not** imply M2: the rank-one PSD family S1 has compression defect `1/n'^2`, `C_W=1`, yet `κ=1` for every `n'`. The S2 block gives the converse failure (`κ=1/n'^2` but `C_W=n'^2`). Knowing only `A` and `QT²Q` cannot decide M2 (family `T_t=[[1,1],[1,t]]`, rechecked). Exact criteria require the full dressed/resolvent compression or `D`, not just the undressed defect.
5. **Non-Wilson RP leakage tested.** The exact all-to-all reflection-positive Gaussian constant sector has `τ_T=||T||=1/16` (eigenvalues `1/16,1/46`), `τ_D=77/1472`, `α_D=1472/77`, `α=47/2`, `Λ=675/69184`, `κ=675/3619`; both fibre-factor equalities hold (`κ=α_DΛ=Λ/τ_D`), `α=α_D/(1−κ)`, and `C_W=n'^2·675/69184→∞` so both `(W)` and M2 fail persistently. The product-Gaussian `V₂` subspace saturates the **subspace** equality with `d=1+1/(2n')`, `κ=1/(2n'+1)²`, `Λ=1/(2n'(2n'+1))`, `C_W→1/4`. New 4D massless/massive local scalar Gaussian alias scans (`explore_massless.py`) give `κ n'^2` bounded (`0.52→0.63` for massless 4D, `n=2,3`) and no persistent leakage; a local finite-range non-Wilson model with persistent `κ` remains `OPEN`. A local non-Gaussian 1D Ising product-block computation is reported in §3.4 with explicit numerical caveats.
6. **Reproducible checks:** `checks.py` → `checks.log`, **164 PASS / 0 FAIL**, exact `Fraction` arithmetic only (no floating point in checks). `explore_massless.py` gives the local-Gaussian alias table; `ising_kappa.py` is the local Ising testbed.

---

## 1. Exact fibre-factor equivalence: sharp theorem and constant dictionary

### 1.1 Definitions (`PROVED`)

Let `H=H_c⊕H_v` be finite-dimensional real Hilbert space (the algebra extends verbatim to bounded operators on Hilbert space). Write
\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix}\succeq0,
\qquad A\succ0\text{ on }H_c,\quad D\succ0\text{ on }H_v,
\]
and define
\[
\Lambda:=\|A^{-1/2}C^*\|^2=\|A^{-1/2}CC^*A^{-1/2}\|
=\sup_{g\ne0}\frac{\|C^*g\|^2}{\langle g,Ag\rangle},\qquad
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|
=\|D^{-1/2}C^*A^{-1/2}\|^2.
\]
For the cube-average setting: `T=n'^{-d}Σ_{x∈Λ_{2L}}(I−P'_x)` (d=4 in the target; `|X'|=(2L)^d` anchors), `C*g=PTJg=−n'^{-4}Σ_x w_x(g)`, `A(g)=<g,Ag>=E'_{n'}(g∘c)=n'^{-4}Σ_x||(I−P'_x)Jg||²`. The weighted coherence constant is
\[
C_W:=n'^2\Lambda=\sup_{g\in H_c\setminus0}\frac{\|\sum_x w_x(g)\|^2}{n'^6 A(g)}
=\sup_{g\ne0}\frac{\|\sum_x w_x(g)\|^2}{n'^2\sum_x\|R_xJg\|^2}\quad(d=4,\ R_x=I-P'_x).
\]
Thus `(W)_K` is `C_W≤K` (equivalently `||Σ_x w_x(g)||²≤K n'^6 A(g)` for all coarse mean-zero gauge-invariant `g`), and `M2_{K'}` is `κ≤K'/n'^2`.

Fibre/operator constants (keep the two `c0`'s apart):
- `d_min:=λ_min(D)`, `d_max:=λ_max(D)=||D||=:τ_D`, `α_D:=d_min^{-1}=||D^{-1}||`.
- `τ_T:=||T||`; in the cube-average family `0≼T≼c0I` with `c0:=|X'|/n'^4=(2L/n')^4=(L/n)^4` (d=4), so `d_max≤τ_D≤τ_T≤c0`.
- `α:=||T^{-1/2}PT^{-1/2}||=||(T^{-1})_{vv}||=1/λ_min(D−C^*A^{-1}C)` when `T≻0` (vertical Schur complement), with `α_D≤α≤α_D/(1−κ)`. `α` is **not** sharp for `κ`; `α_D` is.
- `c0^{cmp}`: the *separate* comparability constant in report `B_c⪰c0^{cmp}A` (coarse generator vs coarse energy). It is **not** the geometric ceiling `c0=(L/n)^4`. Any public formula combining `c0` with `δ²` must say which one.

### 1.2 Sharp subspace theorem (`PROVED`, new refinement)

Let `K:=closure(Ran C*)⊆H_v`; if `C*=0` then `Λ=κ=0`. Otherwise let
`d_min^*:=λ_min(D|_K)`, `d_max^*:=λ_max(D|_K)` (in finite dimensions min/max over unit vectors of `K`). Then
\[
\boxed{\ (d_{\max}^*)^{-1}\Lambda\ \le\ \kappa\ \le\ (d_{\min}^*)^{-1}\Lambda\ } \tag{1.1}
\]
and both constants are optimal over all positive blocks with `Ran C*=K`.

**Pointwise proof.** For `g≠0` put `v:=C^*g∈K`. Then
\[
\Lambda(g):=\frac{\|v\|^2}{\langle g,Ag\rangle},\qquad
\kappa(g):=\frac{\langle v,D^{-1}v\rangle}{\langle g,Ag\rangle}=r(v)\Lambda(g),
\qquad r(v):=\frac{\langle v,D^{-1}v\rangle}{\|v\|^2}.
\]
Since `r(v)` ranges over `[(d_max^*)^{-1},(d_min^*)^{-1}]` on `K`, taking the supremum over `g` gives (1.1); equality is attained by taking `C*g` entirely along the top or bottom eigenvector in `K` (scalar block). ∎

**Global corollary.** Since `d_min≤d_min^*` and `d_max^*≤d_max`,
\[
\boxed{\ \frac{\Lambda}{c_0}\ \le\ \frac{\Lambda}{\tau_T}\ \le\ \frac{\Lambda}{\tau_D}\ \le\ \frac{\Lambda}{d_{\max}}\ \le\ \frac{\Lambda}{d_{\max}^*}\ \le\ \kappa\
\le\ \frac{\Lambda}{d_{\min}^*}\ \le\ \frac{\Lambda}{d_{\min}}
=\alpha_D\Lambda\ \le\ \alpha\Lambda\ } \tag{1.2}
\]
(showing only the informative direction: the exact sharp lower coefficient on `K` is `d_max*^{-1}`; replacing it by `τ_D^{-1}` is exact only when `D` has no larger eigenvalue outside `K`, and replacing by `τ_T^{-1}` or `c0^{-1}` adds the explicit loss factors `τ_T/τ_D`, `c0/τ_D`). `κ≤1` because `T≽0` gives `CD^{-1}C*≼A`.

**Why the subspace refinement matters.** Take `A=1`, `C*= (1,0)` (`C=[1,0]`), `D=diag(1,100)`. Then `Λ=1`, `κ=1`; the global lower bound `Λ/d_max=1/100` is off by 100×, while `d_max^*=d_min^*=1` gives `κ=Λ` exactly (`checks.py §A`). Thus “equivalence up to `λ_max(D)`” is not sharp if `Ran C*` avoids the top of `D`; the exact statement uses `D|_K`.

### 1.3 Exact (W) ↔ M2 conversion and sharpness

From (1.2):
\[
\boxed{\ (W)_K\Longrightarrow \mathrm{M2}_{\alpha_DK};\qquad
\mathrm{M2}_{K'}\Longrightarrow (W)_{\tau_DK'}\Longrightarrow(W)_{\tau_TK'}\Longrightarrow(W)_{c_0K'}.\ } \tag{1.3}
\]
So if `α_D≤a_0<∞` and `τ_D≤M_0<∞` uniformly on a class, `(W)` and M2 are equivalent with exact constants `a_0` and `M_0` (not `α` or `c0` unless those are the available bounds). On a fixed-aspect-ratio legal dyadic tower `c0=(L_0/n_0)^4` is fixed; then `M2 ⇒ (W)` automatically (`C_W≤c0 n'^2 κ`), and the sole additional non-automatic input for `(W)⇒M2` is the uniform lower fibre gap `d_min≥m_0>0` (equivalently `α_D≤1/m_0`). This is **not** a strict weakening of M2 (it is equivalent under the same margin the dyadic consumer already needs), agreeing with report.

**Sharp abstract counterexamples (`PROVED`, exact tables in `checks.py §A`).**
- **S1 (weighted holds, M2 fails; `α_D→∞`).** `A=1`, `C=1/n'`, `D=n'^{-2}`: `T` is rank one with `det T=0`, `||T||=1+n'^{-2}≤2≤c0`, `Λ=n'^{-2}`, `C_W=n'^2Λ=1` for every `n'`, but `κ=1`. S1_spd (`A=2, C=1/n', D=n'^{-2}`, Schur `S=1>0`): `C_W=1/2` bounded, `κ=1/2`, `α_D=n'^2→∞`. Hence `(W)` with uniform `K` does **not** imply M2 without a lower fibre bound; the compression defect `QT²Q−A²=C C*=n'^{-2}` is also uniformly `O(n'^{-2})` while `κ=1` (or `1/2`). This is the decisive refutation of the naive direct compressed-defect criterion.
- **S2 (M2 holds, weighted fails; `τ_D→∞`).** `A=1`, `C=1`, `D=n'^2`: `κ=n'^{-2}` (so `M2_{K'=1}` holds for all `n'`), but `Λ=1`, `C_W=n'^2→∞`, `τ_D=n'^2`. Since `τ_D≤c0` on legal fixed-aspect tori, S2 is excluded on that class once `n'^2>c0`; it refutes only the fibre-upper-bound-free implication `M2⇒(W)`.
- **α versus α_D (`PROVED`).** Scalar block `A=D=1,C=1/2`: `Λ=1/4`, `κ=1/4`, `α_D=1`, `α=4/3`, so `αΛ=1/3>κ=α_DΛ`. At the other extreme S1 has `S=0`, `α=∞`, while `α_D=n'^2<∞`. The exact bound is `α_D≤α≤α_D/(1−κ)` (sharp scalar equality; verified exactly in `checks.py §A,C`): `α` is valid only as a lossier upper factor.
- **Crossover with δ² (`PROVED`, quoting earlier working reports plus our constant check).** With `δ²=||D^{-1}C^*S^{-1}B_c^{1/2}||²`, `β0=||A^{-1/2}B_cA^{-1/2}||`, `β=||B_c^{1/2}S^{-1}B_c^{1/2}||`, and `B_c⪰c0^{cmp}A`,
  \[
  \frac{c_0^{cmp}}{\tau_D}\,\kappa\le \frac{c_0^{cmp}}{\tau_T}\,\kappa\le \delta^2
  \le \frac{\alpha_D\beta_0\kappa}{(1-\kappa)^2}\le \frac{\alpha_D\beta\kappa}{1-\kappa},
  \]
  and combining with `Λ≤τ_D κ`, `κ≤α_DΛ`:
  \[
  \frac{c_0^{cmp}}{\tau_D^2}\,\Lambda\ \le\ \delta^2\ \le\ \frac{\alpha_D^2\beta_0}{(1-\kappa)^2}\,\Lambda
  \quad\Bigl(\text{or }\le\frac{\alpha_D^2\beta}{1-\kappa}\,\Lambda\Bigr). \tag{1.4}
  \]
  Thus all three objects `C_W`, `n'^2κ`, and `n'^2δ²` are equivalent up to explicit `(c0^{cmp},α_D,τ_D/τ_T)` factors on fixed-aspect towers with bounded `α_D,β0,κ<1`; the scalar upper bound is an exact equality and RP Gaussian attains the report upper equality (`checks.py §C`). Note the `c0^{cmp}` vs `c0^{geom}` distinction in (1.4).

---

## 2. Direct compressed-operator criterion: exact iff theorem and refutations

### 2.1 Exact criterion family (`PROVED`)

For `0≤ε<1` (and `A,D≻0`), the following are equivalent; this is the exact "direct compressed-operator criterion" and each form has a distinct use:
1. `κ≤ε`.
2. `C D^{-1}C^*≼εA` (dressed Schur form).
3. `C^*A^{-1}C≼εD` (vertical form; equivalently `S_v=D−C^*A^{-1}C≽(1−ε)D`).
4. `D≽ε^{-1}C^*A^{-1}C` for `ε>0` (no `D^{-1}` on the left; directly checkable by rational LDL).
5. Block positivity `[[εA,C],[C^*,D]]≽0` (Schur complement of `D≻0` is (2); a single PSD test).
6. `S:=A−CD^{-1}C^*≽(1−ε)A` (positive Schur complement).
7. If `T≻0`: with `G:=U^*T^{-1}U=S^{-1}`, `G≼(1−ε)^{-1}A^{-1}` and `κ=1−1/λ_max(A^{1/2}GA^{1/2})`; equivalently `||A^{1/2}(G−A^{-1})A^{1/2}||=κ/(1−κ)` (report/134; exact check §B). The additive variant `G≼(1+ε)A^{-1}` is **not** equivalent in general (`κ=ε` gives defect `ε/(1−ε)>ε`).
8. Off-diagonal angle test: `κ=||A^{-1/2}CD^{-1/2}||²≤ε` iff `|<C^*g,h>|²≤ε<g,Ag><h,Dh>` for all `g∈H_c,h∈H_v`.

All eight are pure Hilbert-space identities valid for every probability law; `checks.py §B` verifies them exactly on rational blocks, including `κ=1−1/(aG)` and the additive-defect identity. Criterion 5/4 is the practical rational-certificate form; criterion 7 is the only “coarse-only compression” exact form (uses the compression of `T^{-1}`, not of `T`).

### 2.2 What fails (`COUNTEREXAMPLE`; adversarial breach)

- **Compression defect alone.** In the cube-average setting `C^*C=Q T²Q−A²` (report; rechecked §E). Hence `(W)_K` is exactly `A^{-1/2}(QT²Q−A²)A^{-1/2}≼(K/n'^2)I`. But S1 (`A=1,C=1/n',D=n'^{-2}`) has `QT²Q−A²=C C^*=n'^{-2}` and `(QT²Q−A²)≼(n'^{-2})A`, i.e. `(W)_{K=1}` holds, while `κ=1`. So **bounded compression defect is not a criterion for M2**; the missing factor is exactly `α_D` (`κ≤α_DΛ`), and the pair `(W)_K+α_D≤a_0 ⇒ κ≤a_0K/n'^2` is sharp.
- **Only `A` and `QT²Q` cannot decide M2.** Family `T_t=[[1,1],[1,t]]` (`t≥1`) has `A=1` and `(T²)_{cc'}=2` for every `t`, while `κ=1/t` ranges over `(0,1]` (`checks.py §B`). Even with exact `Λ=1` fixed, the undressed criterion cannot distinguish M2-true from M2-false blocks. (By contrast, all moments `Q T^k Q, k≥0` determine the compression of the resolvent and hence `S^{-1}`, so an infinite-moment criterion is possible but needs full `T`-spectral information, not just `T²`.)
- **M2 without upper fibre factor.** S2: `A=1,C=1,D=n'^2` gives `κ=n'^{-2}`, `Λ=1`, `C_W=n'^2`. On fixed-aspect legal tori `τ_D≤c0` excludes S2; on an abstract class with unbounded `τ_D` it refutes `M2⇒(W)`. This resolves report's S2 against earlier working reports: both are right once the uniform upper ceiling `τ_D≤c0` (automatic for cube geometry) is displayed.
- **`α` is not the sharp fibre factor.** S1 with `A=1`: `α=∞` but `α_D=n'^2<∞`; scalar `A=D=1,C=1/2`: `α=4/3>α_D=1` gives `αΛ=1/3>κ=1/4=α_DΛ`. The exact sharp upper factor is `α_D=d_min^{-1}` (or `d_min*^{-1}` on `Ran C*`), not `α` and not `c0`.

---

## 3. Non-Wilson reflection-positive leakage tests

### 3.1 Exact all-to-all RP Gaussian (`PROVED`/`COUNTEREXAMPLE`, scope-stated)

earlier working reports constant-sector block at `ρ=1/16`:
\[
A=\frac{47}{1472},\quad D=\frac{77}{1472},\quad C^2=\frac{675}{1472^2},\quad
\alpha_D=\frac{1472}{77},\quad \alpha=\frac{47}{2},\quad
\Lambda=\frac{675}{69184},\quad \kappa=\frac{675}{3619}.
\]
New exact spectral bookkeeping verified in `checks.py §C`: `tr T=31/368`, `det T=1/736`, so the eigenvalues of `T` are exactly `1/16` and `1/46`; hence
\[
\tau_T=\|T\|=\frac1{16},\qquad \tau_D=\|D\|=\frac{77}{1472},\qquad d_{\max}=\frac{77}{1472}\le\frac1{16}=\tau_T.
\]
Both fibre-factor equalities hold in this scalar vertical sector: `κ=α_DΛ=Λ/τ_D`; moreover `α=α_D/(1−κ)` is exact, and `τ_T=1/16` is strictly larger than `d_max=77/1472` (the conservative τ_T bound loses `τ_T/τ_D=92/77`). Since `C_W=n'^2Λ=(675/69184)n'^2→∞`, both `(W)` and M2 fail for every fixed `K` as `n'→∞`; this is persistent reflection-positive leakage, but the covariance `I_{2N}+N^{-1}J_{2N}` is all-to-all/nonlocal, so it refutes positivity/RP/coarse-law-only proofs, not actual Wilson. `δ²=675/124`, `β=77/62`, `β0=1472/1457`, and the report sharpened upper equality `δ²=α_Dβ0κ/(1−κ)²` is exact (`checks.py §C`).

### 3.2 Product-Gaussian subspace saturation (`PROVED` algebra)

In the 4D product-Gaussian `V₂` flat-face sector (report/135/136), the exact localized block has `A=D=1+1/(2n')`, `|C|=1/(2n')`, hence
\[
\kappa=\frac{1}{(2n'+1)^2},\quad \Lambda=\frac{1}{2n'(2n'+1)},\quad
C_W=\frac{n'}{2(2n'+1)}\uparrow\frac14,
\]
and the **subspace** sharp constant `d^*=1+1/(2n')` satisfies `κ=Λ/d^*` exactly, while the global product-Gaussian `D` eigenvalues need not be scalar. This gives a non-trivial exact instance where the subspace refinement (1.1) is saturated and where the exact obstruction `R_coh=(2/3)n'^3` leaves both `Λ` and `C_W` bounded.

### 3.3 Local finite-range scalar Gaussian alias scans (`NUMERICAL`)

Using the exact first-chaos alias formula of report (`gauss_alias.py`: `κ_K=1−1/[(Σa_ν²r_ν)(Σa_ν²/r_ν)]`, `r_ν=q_{n'}(k_ν)/C_f(k_ν)`), we scanned massless (`m²=0`) and small-mass local scalar Gaussians in `d=1,2,3,4` (`explore_massless.py`; full local copies in slot). Selected maxima over coarse momenta (`n'=2n`, `L=2n+4`; `κ n'^2` shown):

| d | m² | n=2 (`n'=4`) | n=3 (`n'=6`) | trend |
|---:|---:|---:|---:|---|
| 1 | 0 | 0.04699 | 0.02907 | decays (faster than `n'^{-2}`) |
| 2 | 0 | 0.21218 | 0.15994 | decays/near-constant small |
| 3 | 0 | 0.37870 | 0.38486 | flat small |
| 4 | 0 | 0.52102 | 0.62565 | slowly increasing, not persistent by n=3 |
| 4 | 0.01 | 0.51635 | 0.61932 | similar |
| 4 | 0.1 | 0.47694 | 0.56588 | massive local decays slowly |

All local finite-range Gaussian channels tested remain `O(1/n'^2)`-scale (no persistent `κ` found); the 4D massless rise is a `NUMERICAL` warning that uniformity in the infrared/aspect has not been proved - a local finite-range non-Wilson model with persistent `κ` remains `OPEN` (same status as report; our data extends the scan to massless 4D).

### 3.4 Local non-Gaussian 1D Ising product-block probe (`NUMERICAL`/partial)

To test locality beyond Gaussianity we implemented the exact finite-state block-average operator for the periodic 1D Ising chain `M=2L` spins with block-product coarse map `c_y=σ_{2y}σ_{2y+1}` (`ising_kappa.py`, whitened coordinates, full coarse projection `Q` so the constant mode stays in `H_c`, generalized eigenproblem restricted to mean-zero coarse space, dense Cholesky/Jacobi). Reliable double-precision rows (`ising_kappa3.log`; all satisfy `κ≤1`):

| L (M=2L) | n (`n'=2n`) | β | `κ` | `Λ` | `n'^2κ` | `C_W=n'^2Λ` |
|---:|---:|---:|---:|---:|---:|---:|
| 2 (4) | 1 (2) | 0.25 | 0.080748 | 0.124869 | 0.32299 | 0.49948 |
| 3 (6) | 1 (2) | 0.25 | 0.169519 | 0.238224 | 0.67808 | 0.95290 |
| 4 (8) | 1 (2) | 0.25 | 0.219092 | 0.280442 | 0.87637 | 1.12177 |
| 2 (4) | 1 (2) | 0.50 | 0.233292 | 0.376274 | 0.93317 | 1.50509 |
| 3 (6) | 1 (2) | 0.50 | 0.599721 | 0.683615 | 2.39888 | 2.73446 |
| 3 (6) | 2 (4) | 0.25 | 0.240350 | 0.304797 | 3.84560 | 4.87675 |
| 3 (6) | 2 (4) | 0.50 | 0.887459 | 1.110141 | 14.19934 | 17.76226 |
| 4 (8) | 2 (4) | 0.25 | 0.289959 | 0.349605 | 4.63934 | 5.59368 |

At fixed `n` (fixed `n'`) `κ` and `C_W` both increase with the torus length `L` (`L=2→3→4`: `κ=0.081→0.170→0.219` at `β=0.25,n=1`; `L=2→3`: `0.233→0.600` at `β=0.50`), and at fixed `L,n` they increase with `β`. The `L=4,β=0.5` runs hit Cholesky `not SPD` (ill-conditioning as the Ising coarse law becomes concentrated) and are reported as failures, not values. Interpretation: this local positive/reflection-positive non-Gaussian testbed shows **volume/aspect growth** of `κ` at fixed `n'` (analogous to the 1D Ising BL aspect divergence of report, where uniform-in-`L` bounds fail at fixed `n`), not a fixed-aspect persistent counterexample; it is `NUMERICAL`, 1D, non-gauge, and no actual-Wilson conclusion follows. `OPEN`: higher-precision/eigen-based extension to `L≥5` and proof of the aspect scaling.

---

## 4. Cross-checks / sibling reconciliation (report..138, report)

- **Constant names.** report defines `τ=||D||` (sharp lower factor); report defines `λ_+:=λ_max(D)≤τ:=||T||` (conservative); report defined `τ=λ_max(D|_{H_v})`. Our §1 separates `τ_D:=||D||`, `τ_T:=||T||`, `c0:=|X'|/n'^4`; all agree after this relabeling. report's skeleton line says `τ=||D||=λ_max(D)`, consistent with τ_D. `c0=(L/n)^4` in report equals `(2L/n')^4`; its `c0` is geometric, not the report comparability `c0^{cmp}` - flag in any public text.
- **α identity.** report's `α=||T^{-1/2}PT^{-1/2}||=1/λ_min(D−B*A^{-1}B)` and `α_D≤α≤α_D/(1−κ)` are correct; our exact checks confirm both and sharpness (scalar equality; RP Gaussian equality `47/2=(1472/77)/(1−675/3619)`). report's `κ≤αW` is valid but strictly weaker than `κ≤α_DΛ` (scalar `1/4` vs `1/3`).
- **S2 reconciliation.** report's S2 (`D=n'^2`) violates uniform `τ_D≤c0` once `n'^2>c0`; on fixed-aspect legal tori earlier working reports's `M2⇒(W)` is restored with `K_W=τ_DK'`, and our S1/S2 exact families show both fibre bounds are genuinely needed in the abstract class.
- **report lower bound.** Its `δ²≥(c0^{cmp}/λ_+)κ` is at least as strong as report's `(c0^{cmp}/τ_T)κ` (since `λ_+=τ_D≤τ_T`); our scalar/RP checks agree and yield the `Λ` form (1.4). Use explicit `c0^{cmp}` when quoting.
- **`V₂` arithmetic.** Single-plaquette `A_0(g)=(n'+1)(n'+3)/n'^2→1` and weighted quotient `→1/64` (earlier working reports; report's earlier `1/4,1/16` were factor-4 slips). Our `checks.py §D` independently verifies the product-Gaussian subspace constants (not the Wilson plaquette `A_0`; that exact formula is unchanged from report/134).

---

## 5. Status ledger and OPEN items

| Statement | Label | Witness |
|---|---|---|
| Subspace sharp sandwich `Λ/d_max*≤κ≤Λ/d_min*`; global chain (1.2) | `PROVED` | §1.2; `checks.py §A` |
| Exact `(W)↔M2` conversions `(W)_K⇒M2_{α_DK}`, `M2_{K'}⇒(W)_{τ_DK'}≤(W)_{τ_TK'}≤(W)_{c0K'}` | `PROVED` | §1.3; `checks.py §A` |
| `α_D≤α≤α_D/(1−κ)` sharp; `α` looser than `α_D`; S1 α=∞ | `PROVED` | §1.3; `checks.py §A,B,C` |
| `δ²` chain (1.4) | `PROVED` (quote/algebra) | §1.3; `checks.py §C` scalar/RP |
| 8 equivalent direct criteria (`κ≤ε`) | `PROVED` | §2.1; `checks.py §B` |
| Compression-defect-only criterion refuted (S1: defect `1/n'^2`, κ=1); `A,QT²Q` insufficient (`T_t`) | `COUNTEREXAMPLE` | §2.2; `checks.py §A,B` |
| S2 M2-without-upper-fibre refutation; excluded by `τ_D≤c0` on legal fixed-aspect tori | `PROVED`/`COUNTEREXAMPLE` | §2.2; `checks.py §A` |
| RP Gaussian exact `τ_T=1/16`, eigenvalues `1/16,1/46`, `α=47/2`, `κ=α_DΛ=Λ/τ_D=675/3619`, `C_W→∞` | `PROVED`/`COUNTEREXAMPLE` | §3.1; `checks.py §C` |
| Product-Gaussian `V₂` subspace exact κ,Λ,C_W and saturation | `PROVED` | §3.2; `checks.py §D` |
| Local scalar Gaussian aliases (massless/massive d≤4) κ=O(1/n'^2)-scale; no persistent leakage found | `NUMERICAL` | §3.3; `explore_massless.py` |
| 1D Ising product-block low-β κ grows with L at fixed n' (aspect effect); high-β/L=4 runs ill-conditioned | `NUMERICAL` (partial) | §3.4; `ising_kappa.py`, `ising_kappa3.log` |
| Actual 4D SU(2) Wilson `(W)`, M2, uniform `α_D`, all-order/all-tower bounds | **`OPEN`** | no proof/no counterexample; Clay `OPEN` |

**OPEN blockers.**
1. Actual-Wilson all-`g`, all-order `(W)` or M2 at weak coupling and along intermediate non-Wilson tower laws - nothing here changes it.
2. Uniform lower fibre gap `d_min(D)≥m_0` along towers (`α_D≤a_0`), equivalently `C_A^{min}≤a_0`; S1 shows it is load-bearing. Uniform `τ_D≤c0` is automatic on fixed-aspect legal tori.
3. Local finite-range non-Wilson model with persistent `κ` (or a theorem that locality excludes it): still `OPEN`; our massless 4D scan is only `n≤3`.
4. Stable high-`L`/high-`β` 1D Ising κ computation and proof of its aspect scaling: `OPEN`; current high-β dense basis lose positivity due ill-conditioning and must not be cited.
5. `c0^{geom}` vs `c0^{cmp}` and `τ_D` vs `τ_T` notation cleanup in public summaries (recommended for integrator).

---

## 6. Files and reproducibility

All files in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib, no third-party imports, no shared-file edits.

- `REPORT.md` - this report.
- `checks.py` - exact `Fraction` checks (164 PASS / 0 FAIL): §A sharp block sandwich, S1/S2, subspace strictness, α gap; §B all 8 direct criterion equivalences + `T_t` family + additive defect + 2×2 matrix block positivity; §C RP Gaussian exact eigenvalues/equalities/δ²; §D product-Gaussian `V₂` subspace saturation; §E compression identity `QT²Q−A²=C C*`. Run `/usr/bin/python3 checks.py`; output in `checks.log` (`SUMMARY PASS=164 FAIL=0`).
- `explore_massless.py` - local scalar Gaussian alias scans (`NUMERICAL`; output shown §3.3; pure stdlib, uses report formula structure with credit).
- `ising_kappa.py` - 1D Ising product-block dense κ probe (`NUMERICAL`; reliable rows in `ising_kappa3.log`; `ising_kappa.log`/`ising_kappa2.log` are superseded pre-mean-zero-fix runs and must not be cited).
- `explore_massless.log` - captured scan output.
- Submission (public inbox) attempted via `the release process/submit_public.py --wave report --slot report --theme block --src the working archive --dest research/WEIGHTED_COHERENCE_FIBRE_FACTORS_W37-132.md` (status recorded in final reply; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push).

**Limitations.** No actual 4D SU(2) Wilson theorem is claimed; S1/S2/T_t/RP Gaussian are abstract block or non-Wilson scalar Gaussian models; 1D Ising values are double-precision finite-size numerics with documented ill-conditioning at high β.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
