# report - Opening 15: Weighted coherence (W) vs M2 and compressed Schur

**Slot:** report (B1 Breach-Direct, Opening 15) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Actual-Wilson status is unchanged: `OPEN`.** No unconditional proof or refutation of `(W)` or M2 (`κ ≤ K/n'^2`) for actual 4D SU(2) Wilson or its non-Wilson intermediate tower laws is obtained. All new statements below are measure-agnostic Hilbert-space algebra (hence true for every probability law on a fine torus), exact rational/finite-dimensional checks, or non-Wilson testbeds/counterexamples. No breakthrough claim is made.

2. **Reconciled fibre-factor equivalence (`PROVED`).** With `T = n'^{-d} Σ_x (I−P'_x) = [[A,C],[C*,D]]` on `H_c ⊕ H_v`, `α_D := ||D^{-1}|| = 1/λ_min(D)`, `τ := ||D|| = λ_max(D)`, `c0 := |X'|/n'^d`, and
   \[
   W:=\sup_{g\in H_c\setminus 0}\frac{\|\sum_x w_x(g)\|^2}{n'^{2d-2}A(g)},\qquad
   \kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|,
   \]
   one has the exact two-sided inequality
   \[
   \boxed{\ \tau^{-1}W\ \le\ n'^2\kappa\ \le\ \alpha_D W\ \le\ \alpha W\ },
   \tag{0.1}
   \]
   with `τ ≤ c0` and `α_D ≤ α := ||T^{-1/2}PT^{-1/2}||`. In `d=4`, `(W)` is `||Σ_x w_x(g)||² ≤ K n'^6 A(g)`. On fixed-aspect-ratio legal tori `c0=(L/n)^d` is constant, so `M2 ⇒ W` automatically; `W + uniform α_D ⇒ M2`; on any class with uniform `(α_D, τ)` (or `(α_D,c0)`), `(W)` and M2 are quantitatively equivalent (`K_W/c0 ≤ K_M2 ≤ A0 K_W` at fixed aspect ratio), so `(W)` is **not a strictly easier target**. The factors are sharp; abstract block families S1/S2 show neither factor-free implication holds.

3. **Direct compressed-operator criterion (`PROVED`, plus refutations).** With `Λ := ||C^* A^{-1/2}||² = ||A^{-1/2}CC^*A^{-1/2}|| = ||A^{-1/2}(QT²Q−A²)A^{-1/2}||` one has `W = n'^2 Λ` (all `d`). The fibre-free direct criterion `Λ ≤ K/n'^2` is exactly `(W)`, and implies `κ ≤ α_D K/n'^2` (sharp when `C^*H_c` lies in a top eigenspace of `D`). The exact `D`-free compressed-resolvent criterion `κ ≤ ε ⇔ A^{1/2}(T^{-1})_{cc}A^{1/2} ⪯ (1−ε)^{-1}I` is also `PROVED`. Naive `κ=Λ` and both factor-free implications are **refuted** by S1/S2 (`COUNTEREXAMPLE`). An active-subspace refinement (`τ_R, α_{D,R}` on `R=cl Ran C^*`) sharpens (0.1) (`PROVED`).

4. **Wilson single-plaquette arithmetic; erratum reconciliation (`PROVED` arithmetic).** In the corpus base-in-cube convention, exhaustive planar enumeration gives `N_touch = n'^2[(n'+2)^2−1] = n'^2(n'+1)(n'+3)` (560, 2268, 6336 at `n'=4,6,8`), so `A_0(g)=(n'+1)(n'+3)/n'^2 → 1` (not `1/4`). Hence the `V_2` weighted quotient is
   `q2 = N_2/(n'^6A_0) = (2n'^2−2n'+1)/[128(n'+1)(n'+3)] ↑ 1/64`, **not `1/16`**. This resolves the report cross-report conflict (errata item 3 of report) in favour of `1/64` (earlier working reports/report); report's `1/16` came from `A→1/4`. Also `R_coh^(2) ~ n'^3` (`R2/n'^2 →∞`) and `n'^2 L_*^(2) → β_W^4/64`.

5. **Non-Wilson RP leakage (`COUNTEREXAMPLE`/`NUMERICAL`).** The report all-to-all reflection-positive Gaussian has exact constant-sector values `A=47/1472`, `D=77/1472`, `C²=675/1472²`, `κ=675/3619`, `Λ=675/69184`, `τ=77/1472`, `α_D=1472/77`; `W = n'^2·675/69184 →∞` while `κ` stays constant, so **both** M2 and `(W)` fail uniformly in `n'`; `κ(ρ)=(1−r)²/((1+r)(5+r))>0` for all `ρ∈(0,1/2)` (`r=ρ/(3−2ρ)`). By contrast, all tested **local finite-range** Gaussian block-average laws satisfy `κ=O(n'^{-2})` and `Λ=O(n'^{-2})` (1D massive all `m²≥0.001`, 1D massless `κn'^4` bounded, 2D `m²=0.01..1` and massless at `n≤4`), so locality/finite correlation length - not RP alone - is the missing separator. A **local finite-range non-Wilson Gibbs counterexample with persistent leakage** remains `OPEN` (none constructed; no proof it exists).

6. **External survey integration.** report (snapshot 2026-12-23 04:20Z) finds no external proof or estimate closing `E`, `(H1)`, `(H2)`, `P`, or `(W)`/M2; an external public claim/Shoal/Alpöge-Sussman packages are existence/statement-fidelity architecture only; purity-bootstrap/one-box results (an external public claim Haldane, Grover, rStation, Francescato 3D) are comparator templates, not 4D weak-coupling inputs. No external result changes anything in this report.

---

## 1. Setup and elementary identities

Let `d ≥ 1` (main `d=4`), `b=2`, coarse side `n`, fine cube side `n'=2n`, fine torus of linear size `2L` (anchors `x ∈ Λ_fine`, `|X'|=(2L)^d`), `c` the block map, `μ'` any probability law on fine configurations, `μ^c=c_*μ'`, `Q=E_{μ'}[·|c]`, `P=I−Q`, `P'_x=E_{μ'}[·|outside cube V'_x]`, `Jg=g∘c`, `w_x(g)=P P'_x Jg`. Define on mean-zero `H_c=Q L²_0(μ')`, `H_v=P L²_0(μ')` (assume `A,D≻0`, as holds in the nondegenerate finite-torus Wilson problem and in all testbeds below):
\[
T:=\frac1{n'^d}\sum_{x\in\Lambda_{\rm fine}}(I-P'_x)
=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\qquad
A(g):=\langle g,Ag\rangle=\langle Jg,TJg\rangle
=\frac1{n'^d}\sum_x\|(I-P'_x)Jg\|^2 .
\]
All identities below are exact Hilbert-space algebra (`PROVED`, measure-agnostic):

- **(I1) Leakage identity.** `C^*g = P T Jg = −n'^{-d} Σ_x w_x(g)`, hence `||Σ_x w_x(g)||² = n'^{2d}||C^*g||²` and
  `N(g):=||Σ_x w_x(g)||² = n'^{2d} ⟨g, CC^* g⟩`.
- **(I2) Energy/coherence inequality.** `w_x(g)` is the `P`-component of `P'_x Jg`; in the notation `N_x=U^*P'_x U` on `H_c`, `||w_x(g)||²=⟨g,(N_x−N_x²)g⟩ ≤ ⟨g,(I−N_x)g⟩` since `0≤N_x≤I`, and `Σ_x(I−N_x)=n'^d A`. Therefore
  \[
  D_{\rm coh}(g):=\sum_x\|w_x(g)\|^2\ \le\ n'^d A(g)
  \qquad(d=4:\ \le n'^4A(g)).
  \tag{1.1}
  \]
- **(I3) Volume bound.** `T` is a sum of `|X'|` orthogonal projections `I−P'_x` divided by `n'^d`, so `0≤T≤c0 I` with `c0:=|X'|/n'^d=(2L/n')^d=(L/n)^d` (for `n'=2n`). In particular `τ:=||D||≤c0`.
- **(I4) Riesz/fibre inequality.** With `α:=||T^{-1/2}PT^{-1/2}||=||(T^{-1})_{vv}||`, `T≻0` gives `(T^{-1})_{vv}=(D−C^*A^{-1}C)^{-1}⪰D^{-1}`, so `α_D:=||D^{-1}||≤α`.

**Definitions.**
\[
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|
=\|D^{-1/2}C^*A^{-1/2}\|^2,
\]
\[
\Lambda:=W_{\rm direct}:=\sup_{g\ne0}\frac{\|C^*g\|^2}{A(g)}
=\|C^*A^{-1/2}\|^2=\|A^{-1/2}CC^*A^{-1/2}\|,\qquad
W:=n'^2\Lambda,
\]
\[
R_{\rm coh}:=\sup_{g\ne0}\frac{N(g)}{D_{\rm coh}(g)},\qquad
\alpha_D:=\|D^{-1}\|=\lambda_{\min}(D)^{-1},\qquad
\tau:=\|D\|=\lambda_{\max}(D).
\]
(Some report reports write `||A^{-1/2}C^*||²`; the composable form is `||C^*A^{-1/2}||²`. Both equal `Λ`.)

**Explicit d=4 form of (W).** `W≤K` is
\[
\tag{W}
\Big\|\sum_{x\in\Lambda_{\rm fine}}w_x(g)\Big\|^2\ \le\ K\,n'^6\,A(g)
\qquad\forall g\in H_c .
\]
**M2:** `κ ≤ K_M/n'^2`.

---

## 2. Reconciled exact equivalence theorem (with `c0, α_D, τ`)

### Theorem 2.1 (two-sided fibre-factor identity) - `PROVED`

For every `d≥1`, every probability law with `A,D≻0` on the stated spaces, and every `n'`:
1. `W = n'^2 Λ`, i.e. `W = n'^2 ||C^*A^{-1/2}||² = n'^2 ||A^{-1/2}CC^*A^{-1/2}||`.
2. `τ^{-1}W ≤ n'^2 κ ≤ α_D W`, equivalently
   \[
   \boxed{\ \frac{W}{\tau n'^2}\ \le\ \kappa\ \le\ \frac{\alpha_D W}{n'^2}\ }.
   \tag{2.1}
   \]
3. `α_D ≤ α`, `τ ≤ c0`, hence also `κ ≥ W/(c0 n'^2)` and `κ ≤ α W/n'^2`.

*Proof.* (1) Insert (I1). (2) For `g∈H_c`, `κ = sup_{g≠0} ⟨C^*g,D^{-1}C^*g⟩/A(g)`. Since `τ^{-1}I ⪯ D^{-1} ⪯ α_D I`, we get `τ^{-1}Λ ≤ κ ≤ α_D Λ`; multiply by `n'^2` and use (1). (3) (I4) and (I3). ∎

### Corollary 2.2 (exact class-level equivalence) - `PROVED`

Let `𝒞` be any class of laws/tori on which `A,D≻0` and `n'≥2`.
- **(a)** `W≤K` on `𝒞` together with `sup_𝒞 α_D ≤ A0 <∞` implies M2 with `K_M = A0 K`.
- **(b)** M2 with constant `K_M` on `𝒞` together with `sup_𝒞 τ ≤ T0 <∞` implies `W ≤ T0 K_M`.
- **(c)** On any fixed-aspect-ratio legal-torus class, `c0=(L/n)^d` is constant, so `τ≤c0` is automatically uniform; `M2 ⇒ W` holds with `K=T0K_M=c0K_M` and needs **no** `α_D` assumption, while `W ⇒ M2` needs uniform `α_D`. In particular, with `K_W:=sup_𝒞 W`, `K_M2:=sup_𝒞 n'^2κ`, `A0:=sup_𝒞 α_D`, `T0:=sup_𝒞 τ`,
  \[
  \frac{K_W}{T0}\ \le\ K_{M2}\ \le\ A_0 K_W,
  \qquad\text{and if }T0=c0,\quad
  \frac{K_W}{c0}\le K_{M2}\le A_0K_W .
  \tag{2.2}
  \]
- **(d)** Equivalently `(W)` is **equivalent to M2** on every class where the fibre factors `(α_D, τ)` (or `(α_D, c0)`) are uniformly bounded, with explicit loss `(T0, A0)`; it is not a strictly weaker reformulation. On `𝒞` with uniform `α_D,τ`, the optimal exponents coincide: `K_W<∞ ⇔ K_{M2}<∞`.

*Proof.* (a),(b) immediate from (2.1); (c) from `τ≤c0` and taking suprema; (d) conjunction of (a),(b). ∎

**Remark 2.3 (active-subspace refinement) - `PROVED`.** Put `R:=cl Ran(C^*) ⊂ H_v` and let `P_R` be its orthogonal projection. Since `C^*g∈R` for every `g`, replacing `D` by its compression `D_R:=P_RDP_R` yields
\[
\tau_R^{-1}W\ \le\ n'^2\kappa\ \le\ \alpha_{D,R}W,
\qquad
\tau_R:=\|P_RDP_R\|,\quad \alpha_{D,R}:=\|(P_RDP_R)^{-1}\|,
\tag{2.3}
\]
with `τ_R≤τ≤c0` and `α_{D,R}≤α_D≤α`. Thus only the spectral window of `D` on the active leakage subspace matters; the global factors `(α_D,τ)` are conservative. All examples below with scalar/rank-one `C^*` saturate (2.3) exactly. ∎

**Remark 2.4 (raw coherence comparison) - `PROVED`/`COUNTEREXAMPLE`.** By (I2), `W = R_coh(g) D_coh(g)/(n'^{2d-2}A(g)) ≤ R_coh(g)/n'^{d-2}`. Hence raw diagonal coherence `R_coh ≤ C n'^{d-2}` (for `d=4`: `R_coh ≤ C n'^2`) implies `W≤C` i.e. `(W)` with the same constant. The converse is false: in the exact 4D product-Gaussian quadratic trial of §4.3, `R_coh=(2/3)n'^3` violates raw `n'^2` while `W = 1/(4+2/n') → 1/4`. Thus `(C2) ⇒ (W) ⇔ M2` (under uniform fibre factors); raw `(C2)` is strictly stronger and false, while `(W)` is the surviving target.

**Sharpness of the fibre factors - `COUNTEREXAMPLE` (abstract PSD blocks).** The identities (2.1) hold for every block triple `(A,C,D)` with `A,D≻0`; they are sharp and the factors cannot be dropped:

| family | `A` | `C` | `D` | `Λ=C²/A` | `W=n'^2Λ` | `κ=C²/(AD)` | `α_D=1/D` | `τ=D` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **S1** | `1` | `1/n'` | `1/n'^2` | `1/n'^2` | `1` (bounded) | `1` (persistent; M2 fails) | `n'^2` | `1/n'^2` |
| **S2** | `1` | `1` | `n'^2` | `1` | `n'^2` (unbounded) | `1/n'^2` (M2 holds `K_M=1`) | `1/n'^2` | `n'^2` |

- **S1**: `W=1` with `K=1` but `κ=1` for every `n'` - `(W)` does not imply M2 without the uniform fibre margin `α_D` (and `λ_min(D)→0`). Here `τ^{-1}W=α_DW=n'^2κ=n'^2`, saturating both inequalities.
- **S2**: `n'^2κ=1` (M2 with `K_M=1`) but `W=n'^2` unbounded - M2 does not imply `(W)` without the upper fibre factor `τ`. This is compatible with `T≤c0I` only when `c0≥n'^2` (fixed `n'`, growing aspect ratio `L/n ≥ √n'`); on a fixed-aspect-ratio class it cannot occur, which is exactly why Corollary 2.2(c) needs no `τ` bound.
- Every scalar/rank-one block saturates (2.1), so the constants `1/τ` and `α_D` are individually optimal. Whether S1/S2 are realizable by actual conditional-expectation blocks of probability measures on fixed-aspect-ratio legal tori is `OPEN`; the block algebra itself is the exact content of "equivalence up to fibre factors".

`src/checks.py §A-B` certifies all exact scalar equalities (272 rational blocks), the 2×2 compressed-resolvent identity, and 120 random rational PSD blocks (inequalities pass; max deviation `9.99×10^{-16}`). `§B` checks S1/S2 for `n'=2..256`.

---

## 3. Direct compressed-operator criterion

### Theorem 3.1 (direct criterion without `R_coh`) - `PROVED`

With `Λ=||C^*A^{-1/2}||²=||A^{-1/2}CC^*A^{-1/2}||=||A^{-1/2}(QT²Q−A²)A^{-1/2}||` (the last identity uses `QT²Q=A²+CC^*`), the following are equivalent for `K≥0`:
\[
\tag{D2}
\Lambda\le \frac{K}{n'^2}
\;\Longleftrightarrow\;
A^{-1/2}CC^*A^{-1/2}\preceq\frac{K}{n'^2}I
\;\Longleftrightarrow\;
\Big\|\sum_x w_x(g)\Big\|^2\le K\,n'^{2d-2}A(g)\ \forall g\ne0
\;\Longleftrightarrow\;
(W)\le K .
\]
Moreover `(D2)` implies `κ ≤ α_D K/n'^2 ≤ α K/n'^2` (M2), with equality in the first inequality when `C^*H_c` lies in an eigenspace of `D` of eigenvalue `τ`; no `R_coh` or `D_coh(g)` enters.

*Proof.* (I1) gives the equivalence of `Λ≤K/n'^2` with the quadratic-form bound and with `(W)`; `κ = ||D^{-1/2}C^*A^{-1/2}||² ≤ ||D^{-1}|| ||C^*A^{-1/2}||² = α_DΛ ≤ α_DK/n'^2`. ∎

### Theorem 3.2 (exact `D`-free compressed-resolvent criterion) - `PROVED`

Let `S:=A−CD^{-1}C^*` (Schur complement, `0⪯S⪯A`) and `G:=A^{1/2}(T^{-1})_{cc}A^{1/2}=A^{1/2}S^{-1}A^{1/2}` (for `0<A`). Then
\[
\kappa = 1-\lambda_{\min}\!\big(A^{-1/2}SA^{-1/2}\big)
=1-\frac{1}{\lambda_{\max}(G)},
\tag{3.1}
\]
and for `0≤ε<1`,
\[
\tag{C-res}
\kappa\le\epsilon
\;\Longleftrightarrow\;
S\succeq(1-\epsilon)A
\;\Longleftrightarrow\;
(T^{-1})_{cc}\preceq\frac{1}{1-\epsilon}A^{-1}
\;\Longleftrightarrow\;
G\preceq\frac{1}{1-\epsilon}I .
\]
This is a direct criterion on the compressed resolvent `(T^{-1})_{cc}` with no explicit `D^{-1}` factor (it is equivalent to M2 itself, `PROVED`). `src/checks.py §A` verifies (3.1) on the exact 2×2 rational family and on 120 random PSD blocks (`max |κ_res−κ|=9.99×10^{-16}`).

### Refutation of naive direct criteria - `COUNTEREXAMPLE`

1. **`κ=Λ` is false.** Missing `D^{-1}`: in S1, `Λ=1/n'^2` while `κ=1`; in S2, `Λ=1` while `κ=1/n'^2`. Correct statement is Theorem 2.1.
2. **`Λ≤K/n'^2 ⇒ M2` without fibre factor is false** (S1: `Λ=1/n'^2` passes `K=1`, `κ=1` fails for every `K`).
3. **`M2 ⇒ Λ≤K/n'^2` without upper fibre factor is false** (S2: `κ=1/n'^2` but `Λ=1 ≫ K/n'^2` for fixed `K`).
4. **Cauchy-Schwarz/two-scale split trap (`PROVED` logic).** A bound `D_coh(g) ≤ c(...)\|g\|²` converted to `A(g)` needs `λ_min(A)≥a_->0`; on the weighted target the denominator must remain `A(g)` itself. No such uniform coarse gap is proved on intermediate tower laws. (report §2.2 found the same gap in report §4.)

---

## 4. Wilson single-plaquette arithmetic and reconciliation

All arithmetic is exact `Fraction` (`src/checks.py §C-E`); the geometry uses the corpus **base-in-cube** convention (`V'_x` is the set of fine links whose base site lies in the site cube `x+[0,n'-1]^4`).

### 4.1 `A_0(g)` for the single coarse plaquette - `PROVED` arithmetic + enumeration

Let `g=χ_{1/2}(V_{∂[0,2]^2})` (`||g||²=1`). The 8 fine loop links have 7 distinct base sites: the `3×3` box `{0,1,2}²` minus `(1,1)` and `(2,2)`. A cube `V'_x` contains a loop link iff its site cube contains one of these 7 base sites. In 4D the two transverse coordinates must cover the loop plane (`n'^2` choices). On the cycle of length `2L=2n'+8`, the planar anchors whose `n'`-window contains at least one of the 7 base sites number `(n'+2)^2−1 = n'^2+4n'+3 = (n'+1)(n'+3)` (the sole excluded pair hits only the unused corner `(2,2)`). Hence
\[
N_{\rm touch}=n'^2(n'+1)(n'+3),\qquad
A_0(g)=\frac{N_{\rm touch}}{n'^4}=\frac{(n'+1)(n'+3)}{n'^2}=1+\frac4{n'}+\frac3{n'^2}\longrightarrow 1.
\tag{4.1}
\]
Exhaustive enumeration at `n'=4,6,8` gives planar counts `35,63,99`, `N_touch=560,2268,6336`, `A_0=35/16, 7/4, 99/64`, matching (4.1) and earlier working reports. **Reconciliation:** report's `A→1/4` was a factor-4 error; the correct `A_0→1`.

### 4.2 `V_2` flat-face channel - `PROVED` arithmetic

With the earlier working reports multiplicities `{n'^3, n'^3, n'^2(n'−1), n'^2(n'−1)}` (`N_2=n'^4((n'−1)^2+n'^2)/128`, `D_2=n'^2(2n'−1)/128`):
\[
R_{\rm coh}^{(2)}=\frac{N_2}{D_2}
=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}
=n'^3-\frac{n'^2}{2}+\frac{n'}{4}+\frac18+\frac{1}{8(2n'-1)},
\]
so raw `(C2)` fails (`R_coh^(2)/n'^2 ~ n' → ∞`). But
\[
q_2:=\frac{N_2}{n'^6A_0}
=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}
\;\uparrow\;\frac1{64},
\qquad
\frac1{64}-q_2=\frac{5(2n'+1)}{128(n'+1)(n'+3)}>0.
\tag{4.2}
\]
Equivalently `n'^2 L_*^(2) = N_2/n'^6 = A_0 q_2 → 1/64`, and `L_*^(2)/β_W^4 = N_2/(n'^8A_0) ~ (1/64)/n'^2`. Table: `q_2 = 0.005580, 0.008917, 0.014468, 0.015324` at `n'=4,8,64,256`. **Reconciliation:** the correct `V_2` weighted quotient limit is `1/64`, not `1/16`. Any uniform weighted constant for the `β_W^2` coefficient family must satisfy `K≥1/64`. (The exact finite-`β_W` coefficient of `(W)` at order `β_W^4` also contains cross-order pieces `2Re⟨Σw^(1),Σw^(3)⟩` and `A_β` variation; the `V_2` single-channel statement is exact coefficientwise, while the full finite-`β_W` sharpness is `PROVED-CONDITIONAL` on isolating that channel as in report.)

Odd channel: `N_1=(7n'^2+8)/(16n'^6)` with `n'^2N_1=(7n'^2+8)/(16n'^4)→0`, consistent with report's all-`g` first-order `R_coh^(1)≤36n'^2`.

### 4.3 Product-Gaussian quadratic trial (4D) - `PROVED` arithmetic / `COUNTEREXAMPLE` to raw `(C2)`

For `g(c)=c²−1`, exact `Fraction` values: `A(g)=2+1/n'`, `N(g)=n'^6/2`, `D_coh(g)=3n'^3/4`,
\[
R_{\rm coh}=\frac23n'^3,\qquad
W=\frac{N}{n'^6A}=\frac1{4+2/n'}\uparrow\frac14,\qquad
\frac14-W=\frac1{4(2n'+1)},
\]
and the quoted compressed 2×2 value `κ(g)=1/(2n'+1)²` satisfies `n'^2κ→1/4`; effective `τ_eff=Λ/κ=(2n'+1)^2/[n'(4n'+2)]→1`. Thus the same local product/RP Gaussian that refutes raw `R_coh≤Cn'^2` satisfies `(W)` with `K=1/4` and M2 at the target `1/n'^2` scale - a clean separation between the dead raw target and the surviving weighted/M2 target.

---

## 5. Non-Wilson RP leakage tests

### 5.1 All-to-all reflection-positive Gaussian - `COUNTEREXAMPLE` (exact Fractions)

report model: `2N` fine coordinates `(c_y,d_y)` with `Cov = I_{2N}+N^{-1}J_{2N}` (eigenvalues `1` and `3`; positive; RP since `C_{A,θA}=N^{-1}J⪰0`), coarse variables `c_y`, fibre `d_y`, block fraction `ρ→1/16` on legal `L=2n+4`. Constant-sector exact values at `ρ=1/16`, `γ=ρ²/(3−2ρ)=1/736`:
\[
A=\frac{\rho+\gamma}{2}=\frac{47}{1472},\quad
D=\frac{5\rho+\gamma}{6}=\frac{77}{1472},\quad
C^2=\frac{(\gamma-\rho)^2}{12}=\frac{675}{1472^2},
\]
\[
\Lambda=\frac{C^2}{A}=\frac{675}{69184},\qquad
\kappa=\frac{C^2}{AD}=\frac{675}{3619},\qquad
\tau=D=\frac{77}{1472},\quad
\alpha_D=\frac{1472}{77}.
\]
Because this sector is 1-dimensional, both inequalities in (2.1) are **equalities**: `W/τ = n'^2κ = α_DW = n'^2·675/3619`. But `W = n'^2·675/69184 →∞` while `κ=675/3619` stays constant. Hence:
- M2 fails for every fixed `K_M` at large `n'`;
- the weighted bound `(W)` also fails for every fixed `K` (contrary to any claim that `(W)` is a generic RP/positivity theorem);
- in general `ρ∈(0,1/2)`, `r=ρ/(3−2ρ)`, `κ(ρ)=(1−r)²/((1+r)(5+r))>0` (e.g. `ρ→0`: `1/5`; `ρ=1/16`: `675/3619`; `ρ→1/2`: `3/35`), so persistent leakage is robust, not fine-tuned.
This is **not** an SU(2) Wilson law (all-to-all covariance), and it does not refute actual-Wilson M2/`(W)`.

### 5.2 Local finite-range Gaussian block-average laws - `NUMERICAL`

Using the exact alias-block reduction (`P_v T a` diagonal in fine Fourier aliases `k_ν`, `r_ν=q_{n'}(k_ν)A_f(k_ν)`, coarse weights `a_ν` L²-normalized; exact 2-alias scalar identity `κ=Λ/D_v` verified to `<1e-9`), pure-stdlib computation on legal tori (`L=2n+4`, `n'=2n`) gives:

**1D massive local Gaussian (`A_f(k)=m²+4sin²(k/2)`): `κn'^2`**
| `m²` | `n=2` | `n=4` | `n=8` | `n=16` |
|---:|---:|---:|---:|---:|
| `1` | 0.046497 | 0.044243 | 0.044439 | 0.044840 |
| `0.25` | 0.044506 | 0.029384 | 0.031863 | 0.032360 |
| `0.1` | 0.042073 | 0.018258 | 0.017422 | 0.017608 |
| `0.01` | 0.046414 | 0.018892 | 0.006002 | 0.002483 |

`n=2, m²=1` gives `κ=0.0029060381`, `Λ=0.0032296651`, matching report `<2×10^{-9}`. **1D massless zero-mode-removed**: `κn'^2 = 0.046988, 0.019184, 0.005917, 0.001593, 0.000720` and `κn'^4 = 0.7518, 1.2278, 1.5148, 1.6315, 1.6584` at `n=2,4,8,16,24` (decays faster, `O(n'^{-4})`).

**2D local Gaussian (`A_f(k)=m²+4sin²(k_x/2)+4sin²(k_y/2)`, `κn'^2`):**
| `m²` | `n=2` | `n=3` | `n=4` |
|---:|---:|---:|---:|
| `1` | 0.110224 | 0.108945 | 0.108999 |
| `0.1` | 0.196196 | 0.153309 | 0.149833 |
| `0.01` | 0.210498 | 0.159384 | 0.140122 |
| `0` (massless, zero mode removed) | 0.212177 | 0.159941 | - |

All tested local finite-range Gaussians satisfy `κ=O(n'^{-2})` and `Λ=O(n'^{-2})` with bounded `α_D` (so `(W)` and M2 both hold at the target scale), including massless cases (decay is at least `n'^{-2}`, faster in 1D). They are reflection-positive nearest-neighbour Gibbs measures; hence **RP + finite-range locality passes**, while nonlocal RP fails (§5.1). Contrast: the non-gauge local massive scalar of M2_COHERENCE §5.2 violates torus-uniform raw `R_coh≤Cn'^2` (R grows with `L`: 41.4→117.9 at `n'=2`) yet still has `κn'^2` bounded here - again showing raw coherence is the wrong object while `(W)`/M2 is the right one. A **local finite-range non-Wilson Gibbs law with persistent `κ`** was not found and remains `OPEN`.

**Labelled scope.** All §5.2 values are double-precision `NUMERICAL` (no interval certificate); `q_cube` alias formula is exact Gaussian algebra (`PROVED` first-chaos/linear-Gaussian reduction) but the tabulated numbers are numerical. Gaussian scalar models are non-gauge testbeds, not 4D SU(2) Wilson.

---

## 6. External survey integration (report, 2026-12-23 04:20Z)

- report found **no external proof or theorem closing `E`, `(H1)`, `(H2)`, `P`, or `(W)`/M2**; every conditional reduction has an open seed (Smith 24094979, One Cube v7, v4, da Silva, arhancanli WIP, Agience, rStation, etc.), and all are `CLAIMED`/unrefereed.
- Shoal (`shoal/yang-mills-mass-gap`, issues #8 and #11) and an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) supply verification/statement-fidelity/coherence architectures only; no gap or weak-coupling coherence estimate. Alpöge-Sussman (cite only, no license, do not copy) is subsequential SU(2) existence only.
- Purity/one-box/bootstrap results (an external public claim Haldane, Grover arXiv:2611.07400, rStation #2/#4/#11, Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2) are comparator templates/claimed strong-coupling constants, not inputs to weighted coherence or M2.
- Therefore no external input modifies the actual-Wilson `OPEN` status or the exact algebra above.

**Credit lines required in public text** (following README): Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2), #11 (V-5); an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Alpöge-Sussman `https://github.com/ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no license, do not copy); KITP statements 3 (Nov 9) and 4 (Nov 25, 2026); earlier working reports/earlier working reports/earlier working reports and report Opening-10/15 reports for the inherited block/coherence framework and counts; T. Grover arXiv:2611.07400; an external public claim periodic spin-one Haldane gap (Sept 24, 2026); A. Francescato Hexagon 2612.00919v3, 2612.03348v2 (CC-BY-4.0); rStation AI preprints (cite URLs, no copying); Cohen one-phase equivalences; Yi Yu Zenodo 25530047 (cite only, no license); report external survey.

---

## 7. Status ledger, files, and OPEN items

| Statement | Label | Witness |
|---|---|---|
| `C^*g=−n'^{-d}Σw_x`, `||Σw||²=N`, `D_coh≤n'^dA`, `T≤c0I`, `α_D≤α` | `PROVED` | §1; report identities rechecked; `checks.py §A` |
| `W=n'^2Λ=n'^2||C^*A^{-1/2}||²=n'^2||A^{-1/2}(QT²Q−A²)A^{-1/2}||` | `PROVED` | §2-3; `checks.py §A` |
| `τ^{-1}W ≤ n'^2κ ≤ α_D W ≤ αW`; class equivalence up to `(c0,α_D,τ)`; `K_W/c0≤K_M2≤A0K_W` fixed aspect | `PROVED` | Theorem 2.1, Cor. 2.2; 272 exact + 120 random blocks PASS |
| Active-subspace `τ_R^{-1}W≤n'^2κ≤α_{D,R}W` | `PROVED` | Remark 2.3 (proof one line) |
| Direct criterion `Λ≤K/n'^2 ⇔ (W)`; `Λ` bound + `α_D` ⇒ M2 | `PROVED` | Theorem 3.1 |
| Compressed-resolvent criterion `κ≤ε ⇔ G⪯(1−ε)^{-1}I` | `PROVED` | Theorem 3.2; exact 2×2 + random blocks PASS |
| S1/S2 failures without fibre factors; scalar blocks saturate both bounds | `COUNTEREXAMPLE` / `PROVED` | §2 table; `checks.py §B` |
| `A_0(g)=(n'+1)(n'+3)/n'^2→1`; enumeration 560,2268,6336; erratum `1/16→1/64` | `PROVED` arithmetic | §4.1-4.2; `checks.py §D-E` |
| `R_coh^(2)~n'^3`; `q_2→1/64`; odd `n'^2N_1→0` | `PROVED` arithmetic | §4.2; `checks.py §E` |
| Product-Gaussian `R=(2/3)n'^3`, `W→1/4`, `κn'^2→1/4` | `PROVED`/`COUNTEREXAMPLE` (raw only) | §4.3; `checks.py §C` |
| RP all-to-all Gaussian `κ=675/3619`, `Λ=675/69184`, `W=n'^2Λ→∞`; both M2 and `(W)` fail | `COUNTEREXAMPLE` (non-Wilson) | §5.1; `checks.py §F` exact Fractions |
| Local finite-range massive/massless Gaussian `κ=O(n'^{-2})` (1D massless `O(n'^{-4})`) | `NUMERICAL` | §5.2 tables; `checks.py §G`; `logs/explore_2d.log` |
| Local finite-range non-Wilson Gibbs law with persistent leakage | `OPEN` | not found |
| `(W)`/M2 for actual 4D SU(2) Wilson (all `g`, all orders, all intermediate tower laws); uniform `α_D`, `τ_R`; two-scale split gap `λ_min(A)`; S1/S2 realizability by conditional-expectation blocks | `OPEN` | no proof; no actual-Wilson counterexample |

**Files (all under `the working archive`):**
- `REPORT.md` - this report.
- `src/checks.py` - pure-stdlib checks, `SUMMARY PASS=942 FAIL=0` (Sections A-G). Run: `python3 src/checks.py > logs/checks.log`.
- `logs/checks.log` - full output of `checks.py`.
- `src/explore_alias.py`, `src/explore_massless.py`, `src/explore_2d.py`, `src/tmp_cat.py` - alias-block exploration scripts (1D massive, 1D massless, 2D, planar count diagnostic).
- `logs/explore_2d.log` - 2D alias-block numerical table.

**Public submission status.** Submitted through `the release process/submit_public.py --wave report --slot report` (theme `block`; see final log in the submission result; `the public repository` never touched). Integrator: `ses_d61cdc912ffefxY4f4L6SYnedJ`.

**Bottom line.** The weighted coherence target `(W)` and M2 are exactly equivalent up to the explicit fibre factors `(c0,α_D,τ)` via `τ^{-1}W ≤ n'^2κ ≤ α_DW`; both factors are sharp, and `(W)` is neither strictly weaker nor universal for RP laws (nonlocal RP Gaussian violates it; local finite-range Gaussians pass numerically). The direct compressed-operator criterion is `(W)` itself (`Λ≤K/n'^2`) plus a fibre margin, with an exact `D`-free compressed-resolvent form; naive forms fail by exact S1/S2 blocks. Wilson single-plaquette arithmetic now has reconciled exact constants `A_0→1`, `q_2→1/64` (not `1/16`). Actual 4D SU(2) Wilson `(W)`/M2 remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
