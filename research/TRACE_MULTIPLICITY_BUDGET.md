# Exact trace-multiplicity budget for the repaired FT-W bridge

**Slot:** report (S Scout, Opening 38) · **Wave:** report · **Snapshot:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (as in report rules). Constrained pure-link statements are never actual 4D SU(2) Wilson claims.

---

## 0. Bottom line for Opening 38

1. **Actual finite-β 4D SU(2) Wilson:** both cross-wall bridges remain **`OPEN`**. `SC-W` (`E/FVC ⇒ (H2)/BP_loc`) and `FT-W` (`(H2)+BP_loc ⇒ E/FVC`) are untouched for actual tuned Wilson; Clay mass gap remains **`OPEN`**. No report or report result in this opening closes an actual-Wilson input.
2. **report state is stronger than the literal report opening card suggests.** The literal `FT-W` statement is **false** as a bridge (`COUNTEREXAMPLE`, report/287/288: missing quantitative budget; `z_i` zero-flux trace misses flux sectors). Repaired `FT-W*` (`gap ≥ m`, **total** trace `θ_i(t*) ≤ Θ`, explicit budget) is `PROVED` sufficient (report; independently verified report). The forward separator (`E+FVC+(H1)+RP/rank-one transfer ⇏ (H2)_diag`) is `PROVED`/`COUNTEREXAMPLE` for every compact group with a nontrivial character (report), and sharpened to exact `E'=0`, `C_A=+∞` at one step (report/288). The reverse separator (`(H2)_diag+BP_loc ⇏ E`) is `PROVED` for every finite group `G` with `D = 15 log(N_G/|G|)` (report, report for `Z_N`); `Q_8, 2T ⊂ SU(2)` give `D=67.826829, 82.457523`.
3. **New exact refinement delivered here (`PROVED` + `NUMERICAL` table): exact gap + total-trace multiplicity budget `B_*(m,ℓ_0,t_*,Θ)` and closed-form sharp threshold.** Let `α=t_*/ℓ_0∈(0,1)`, `τ=ℓ_0−t_*`, `u_j=λ_j=e^{-ℓ_0E_j}∈(0,e^{-mℓ_0}]`, `x=Σu_j=θ(ℓ_0)`, `y=Σu_j²=θ(2ℓ_0)`, `C=Σu_j^α=θ(t_*)≤Θ`. Hölder gives `y^{1-α}C ≥ x^{2-α}`, so `y ≥ x^β Θ^{-1/(1-α)}` with `β=(2-α)/(1-α)>2`. The exact feasible maximum of `x` is
   \[
   X_{\max}=\min\bigl(\Theta^{1/\alpha},\ \Theta e^{-m(\ell_0-t_*)}\bigr),
   \]
   (the first cap is the trace bound `u_j≤Θ^{1/α}`, the second the gap bound `u_j≤e^{-mℓ_0}`). Hence the exact worst-case single-torus bracket is
   \[
   B_*(m,\ell_0,t_*,\Theta)=\max_{0\le x\le X_{\max}}\Bigl[2\log(1+x)-\log\!\bigl(1+x^{\beta}\Theta^{-1/(1-\alpha)}\bigr)\Bigr],
   \]
   and the **sharp gap + total-trace budget** is `Σ_i w_i B_*(m,ℓ_0,t_*,Θ_i) ≤ 2/137` (uniform `Θ_i≡Θ`: `15 B_*≤2/137`). For the `E`-threshold (`B_*=2/2055` tiny) the maximizer is always the endpoint `x=X_{\max}`, giving the closed-form sharp threshold (`PROVED`):
   \[
   \Theta_E^*(m,\ell_0,t_*)=\max\bigl(x_*^{\alpha},\ e^{m\tau}x_m\bigr),
   \]
   where `x_*=0.000486854994185…` solves `2log(1+x)−log(1+x²)=2/2055` and `x_m` solves `2log(1+x)−log(1+xe^{-mℓ_0})=2/2055`. At small `mℓ_0` the cap-binding branch `x_*^α` dominates: the exact allowed trace is `x_*^{1/2}=0.0220647908…` at `α=0.5` versus the FVC/`FT-W*` uniform threshold `η_*=0.0004867364…` - a factor `45.3` at `mℓ_0=10^{-3}`, `27.5` at `mℓ_0=1`, `305` for `α=0.25`, `6.73` for `α=0.75`. As `mℓ_0→∞`, `x_m→η_*` and the exact/FVC ratio tends to `1` (`1.000023` at `mℓ_0=10`), recovering report's asymptotic sharpness. At `α=0.5` this closed form reproduces report's sampled staircase threshold `0.02206` for `(m,t_*,ℓ_0)=(0.2,5,10)`. Thus the FVC Cor. 2.3 / `FT-W*` single-time envelope `2log(1+X)` is exact for `θ(ℓ_0)` bounds alone but **conservative** for the full-gap+total-trace package whenever the trace cap binds (`Θ≤e^{-αmℓ_0}`); the exact budget is strictly sharper and still sufficient for `E`. An interior multiplicity-spread maximizer exists only at large `Θ` (e.g. `Θ=0.8`, `α=0.5`: `x*=0.5965<Xmax=0.64`), not at the `D_*` threshold.
4. **Top three concrete report attacks** are in §3: (A) propagate the exact `B_*`/`Θ_E^*` budget into `FT-W**`, FVC Cor. 2.3 and the single-cubic/`s_m` thresholds with certified rational brackets; (B) settle the remaining `(H1)+(H2)_diag+BP_loc ⇒ E` cell and the `BP_loc` status of the layered forward separator (including whether any measure can restore `(H1)` without losing the defect); (C) level-uniform `SC-W` constants: explicit uniform `(K_0,K_1)` and test `(SC-W^rep)` on the report tower-summability/Gram-optimization consumer.
5. **External scope audit:** OpenAI October package, Alpöge-Sussman, Shoal #8/#11 and Cohen's one-phase equivalences are statement-fidelity/existence context only; none supplies a quantitative trace/multiplicity, `H1/H2`, or gap estimate. Credit lines in §4.

---

## 1. State map for Opening 38 (what is proved / claimed / open)

### 1.1 Actual-Wilson targets

| Target | Status | Basis / exact constants |
|---|---|---|
| Actual Wilson `SC-W` (`E/FVC ⇒ (H2)_diag/BP_loc` along tuned tower) | **`OPEN`** | report/287/288; report; report. No actual-Wilson proof or counterexample. Separators are constrained pure-link classes only. |
| Actual Wilson `FT-W` (`(H2)+BP_loc ⇒ E/FVC`) | **`OPEN`** | Repaired `FT-W*` is `PROVED` abstractly from FVC Thm 2.1(b)/Cor 2.3; exact refinement `FT-W**` in §2. Actual-Wilson input remains the open dynamical problem. |
| Actual Wilson `(H1)+(H2)_diag+BP_loc ⇒ E` | **`OPEN`** | report single-orbit control has `(H1)`, full `BP`, `(H2) (1,1,1)`, `BP_loc` but `D=-15log|G|≤0` and is non-RP; all-holonomy flat law fails `(H1)`/`BP`. No witness either way for the conjunction in a reflection-positive class. |
| Clay mass gap | **`OPEN`** | No actual-Wilson step closed by any earlier working reports report read. |

### 1.2 Repaired bridge statements and exact constants (`PROVED`/`QUOTE`)

- `D_* = 2/137 = 0.014598540145985…`, weights `w=(8,4,2,1)` (`Σw=15`); `D_N=Σ_i w_i b_i`, `b_i=2log(1+θ_i(ℓ0))−log(1+θ_i(2ℓ0))≥0`.
- `f(t)=2log(1+t)−log(1+t²)`, `f^{-1}(2/137)=t_3=0.007353207196…`; `θ_*=f^{-1}(2/137)` (report Lemma 3.1).
- Uniform `FT-W*` threshold: `η_*=e^{1/2055}−1=4.867364226148×10^{-4}`, `C_opt=1/η_*=2054.50004055…`, `log C_opt=7.62778780806…`; `30log(1+η_*)=2/137` is `PROVED`/checked.
- Literal `FT-W` is false (`COUNTEREXAMPLE`, abstract positive-transfer class; report §4.1, report §1.9):
  - Counterexample A (missing budget): one neutral excitation at energy `1`, `ℓ0=2,t*=1,m=1,Θ=1`: `D=15b=3.5355914125… > D_*`.
  - Counterexample B (flux sector): one electric-flux state at energy `1`, `z_i≡0`, full gap `1`, `Θ=0`: same `D=3.5355914125… > D_*`.
- Forward separator:
  - report Theorem A: every compact `G` with a nontrivial character has a pure-link gauge-invariant time-layered law with rank-one transfer, `E/FVC` exact, coarse `(H1) BP(n0,1)`, yet `C_A ≥ (1−b^{-2})² L/n` (b=2: `9/16 L/n`), diverging along legal diagonal towers with `L_0/n_0→∞`. `COUNTEREXAMPLE` in constrained class; actual Wilson unaffected.
  - report Theorem A: full-support `Z_2` variant with exact local-Haar marginals, `Var(f)≥1/4`, `E'≤16n0/(9L0)` (valid finite bound).
  - report/288 sharpening: `E'_{n'}(f)=0` **exactly**, split fails for every finite `C_A>0` at one step (`C_A=+∞`), and fine `BP(n',ϖ)` fails for every `ϖ>0`. The printed `C_A≥(9/16)L0/n0` is valid but not sharp.

### 1.3 Reverse separator and trace/multiplicity budgets (`PROVED` class results)

- `(H2)_diag+BP_loc ⇏ E`, pure-link flat-constraint class:
  - Every finite group `G`: `D=15 log(N_G/|G|)`, `N_G=|Hom(Z^4,G)|=#\{commuting 4-tuples\}`; `(H2)` exact `(1,1,1)`, `BP_loc(n_k,1)` with `ε=(n_0/L_0)^4`; full `BP` and `(H1)` fail (report Theorem 1).
  - Values: `Z_2: 45log2=31.191623`; `Z_N: 45logN→∞`; `Q_8: N_G=736, D=15log92=67.826829`; `2T: N_G=5856, D=15log244=82.457523`. `S_3: N_G=126, D=15log21=45.667837`; `D_8: N_G=736, D=15log92=67.826829` (verified here §5).
  - Single-orbit pure-gauge control (`report §2.8`): `(H1)+BP(n_k,1)+BP_loc+(H2)(1,1,1)` hold but `D=-15log|G|≤2/137` and non-RP.
- Trace/multiplicity budgets (report §3, report §0.4, report §4, report §4): `θ_*=f^{-1}(2/137)`; uniform multiplicity ceiling `M` + gap `m` gives `D≤30log(1+Me^{-mS})`, `S≥m^{-1}log(M/y_*)`; single-mode table `x_min(M)=mS`: `M=1:0`, `2:6.99891`, `3:7.69208`, `5:8.38525`, `10:9.19618`, `100:11.59409`; extended-label toy `D=15lnM`; `D(2,1)=4.88526…`. report staircase LP sample `(m,t*,ℓ0,k)=(0.2,5,10,2)` gives `Θ_*=0.02206`, matching our exact `x_*^{1/2}=0.0220647908` (`PROVED` cross-validation).
- Tower summability (report): `C_{B,j}≤1+K n_{j-1}^{-p}`, `p>0` ⇒ dyadic product `≤exp(K n_0^{-p}/(1-2^{-p}))`; polynomial `n_j=n_0(j+1)^q` needs `pq>1`; Gram optimum `K_1^*=n_0(1-a)^2/[16(1+a)]` (`n_0=2,a=0,K_1=1`: `u^*≈5.83`, `ϖ≈1.857×10^{-4}`, `8.18×` naive).

### 1.4 Quantifier cautions flagged for report

1. **`SC-W` phrasing (confirmed report/288, E2):** `α_j≤C_A−m` and `β_j−1,δ_j²=O(1/n_j)` is sufficient, not equivalent to `(H2)_diag`; the big-`O` constants must be uniform in the dyadic level `j`. Per-level constants `K_j=n_j` give `β_j−1=1=O(1/n_j)` at each level but `Π C_{B,j}=3^k→∞` (checked §6). Corrected primitive target: all-`f` `β_{0,j}≤1+K_0/n_j`, `κ_j≤K_1/n_j` with level-uniform `K_0,K_1`, plus `α_j≤C_A−m`.
2. **Per-tower vs class-uniform `C_A`:** report's printed `C_A≥(9/16)L0/n0` along a *fixed* tower gives only a finite tower-dependent constant; the divergence `L_{0,k}=2^k→∞` is a family of towers (no single uniform constant across the class). The report/288 `E'=0`, `C_A=∞` sharpening removes this ambiguity: it fails at one step for every finite `C_A` (and also kills fine `BP(n',ϖ)`). Use the sharpened version in report, not the finite bound.
3. **`FT-W*` "sharpness" scope:** exactness of the `2log(1+X)` boundary holds for single-time `θ(ℓ0)≤X` bounds alone (many tiny eigenvalues); under the additional short-time trace bound `θ(t*)≤Θ`, the many-tiny-eigenvalue family violates `θ(t*)≤Θ`. The correct finite-`mℓ0` exact budget is `B_*`/`Θ_E^*` in §2; `FT-W*` remains sufficient, not necessary at finite `mℓ0`.
4. **Flat/continuous group scope:** for connected compact `G` (continuous `U(1)`, `SU(2)`), `{c_b(U) flat}` has Haar measure zero (`Z_0=0`), so the finite-`D` separator uses finite subgroups `Z_N⊂U(1)`, `Q_8,2T⊂SU(2)` (report §6.2). Do not quote `D=15log(N_G/|G|)` for continuous groups.

---

## 2. New exact result: exact gap + total-trace multiplicity budget

### 2.1 Extremal lemma (`PROVED`)

Fix `ℓ0>0`, `0≤t*<ℓ0`, `α=t*/ℓ0∈(0,1)`, `m>0`, `Θ>0`. Let a positive normalized transfer matrix have simple vacuum eigenvalue `1` and excited eigenvalues `λ_j∈(0,1]` with physical energies `E_j=−ℓ0^{-1}log λ_j≥m`. Put `u_j=λ_j=e^{-ℓ0 E_j}`, `x=Σu_j`, `y=Σu_j^2`, `C=Σu_j^α=θ(t*)≤Θ`. Each `u_j` obeys **two** caps: `u_j≤e^{-mℓ0}` (gap) and `u_j^α≤C≤Θ ⇒ u_j≤Θ^{1/α}` (trace). Hence the feasible range of `x` is `0≤x≤X_{\max}` with
\[
X_{\max}=\min\bigl(\Theta^{1/\alpha},\ \Theta e^{-m(\ell_0-t_*)}\bigr)=\min\bigl(\Theta^{1/\alpha},\Theta e^{-m\tau}\bigr).
\]
(The maximum of `x=N u` under `N u^α≤Θ`, `u≤min(e^{-mℓ0},Θ^{1/α})` is `Θ\,u_{\max}^{1-\alpha}`, giving the displayed minimum.)

**Hölder interpolation (`PROVED`).** With `a=(1−α)/(2−α)`, `b'=1/(2−α)`, `a+b'=1`, `2a+αb'=1`, Hölder gives `x=Σ(u_j²)^a(u_j^α)^{b'} ≤ y^a C^{b'}`; raising to `2−α`:
\[
x^{2-\alpha}\le y^{1-\alpha}C,\qquad\text{i.e.}\qquad y\ge C^{-1/(1-\alpha)}x^{(2-\alpha)/(1-\alpha)}\ge \Theta^{-1/(1-\alpha)}x^{\beta},
\quad \beta=\frac{2-\alpha}{1-\alpha}>2.
\]
Equality iff all nonzero `u_j` are equal and `C=Θ`.

**Consequence (`PROVED`).** For every spectrum with gap `≥m` and `θ(t*)≤Θ`,
\[
b=2\log(1+x)-\log(1+y)\le B_*(m,\ell_0,t_*,\Theta):=\max_{0\le x\le X_{\max}}G_\Theta(x),
\]
\[
G_\Theta(x)=2\log(1+x)-\log\!\bigl(1+x^{\beta}\Theta^{-1/(1-\alpha)}\bigr).
\]
Sharpness: at fixed `x`, `y` is minimized by `N=(Θ/x^α)^{1/(1-\alpha)}` equal states `u=(x/Θ)^{1/(1-\alpha)}`; for `0≤x≤X_{\max}` one has `N≥1` and `u≤min(e^{-mℓ0},Θ^{1/α})`, so the bound is attained (up to integer rounding of `N`; the supremum over finite spectra equals `B_*`).

**Maximizer structure.** At the `E`-threshold `B_*=D_*/15` (`D_*/15=2/2055=0.000973236…`), `G_Θ` is maximized at the endpoint `x=X_{\max}` in both regimes (checked numerically across the table and explained below):
- **Trace-cap binding** (`Θ≤e^{-αmℓ0}`): `X_{\max}=Θ^{1/α}`, `N=1`, `y=X_{\max}²`, so `B_*=f(Θ^{1/α})`; threshold `Θ^{1/α}=x_*`, i.e. `Θ=x_*^α`.
- **Gap-cap binding** (`Θ≥e^{-αmℓ0}`): `X_{\max}=Θe^{-mτ}`, `u=e^{-mℓ0}`, `y=X_{\max}e^{-mℓ0}`; threshold `x_m e^{mτ}` where `x_m` solves `2log(1+x_m)−log(1+x_m e^{-mℓ0})=2/2055`.
There is an interior multiplicity-spread maximizer only for large `Θ` (e.g. `α=0.5,mℓ0=0.02,Θ=0.8`: `x*=0.59654<Xmax=0.64`, `G(x*)=0.649225` vs endpoint `0.646087`); it is far above the `D_*` regime (`Θ~10^{-7}-0.15`).

### 2.2 Sharp gap + total-trace budget (`PROVED`)

Let `x_*` solve `f(x_*)=2/2055`, i.e. `x_*=0.000486854994185…` (`x_*/η_*=1.000243605…`); let `x_m` solve `2log(1+x_m)−log(1+x_m e^{-mℓ0})=2/2055`. For `α=t*/ℓ0`, `τ=ℓ0−t*`, define
\[
\Theta_E^*(m,\ell_0,t_*)=\max\bigl(x_*^{\alpha},\ e^{m\tau}x_m\bigr).
\]
Then for transfer spectra on identical tori satisfying `Δ_i≥m` and total trace `θ_i(t*)≤Θ` for all `i`, `E` holds iff
\[
15\,B_*(m,\ell_0,t_*,\Theta)\le 2/137\quad\Longleftrightarrow\quad \Theta\le\Theta_E^*(m,\ell_0,t_*)
\]
is the **exact** sharp condition (`FT-W**`); for nonuniform bounds `Θ_i` replace `15 B_*` by `Σ_i w_i B_*(m,ℓ0,t*,Θ_i)`. `FT-W*` replaces `B_*` by the larger `2log(1+Θe^{-mτ})`; since `B_*≤2log(1+X_{\max})`, `FT-W*` is sufficient but strictly weaker than `FT-W**` whenever the trace cap binds (`Θ≤e^{-αmℓ0}`), and asymptotically equal as `mℓ0→∞`.

### 2.3 Numerical table (`NUMERICAL`, checks.log §3)

`l0=2`, `t*=α l0`, `m=ml0/l0`; `Θ*_exact` solves `15 B_*=D*`; `Θ_FVC=η_* e^{mτ}` is the `FT-W*` threshold; `closed=max(x_*^α,e^{mτ}x_m)`.

| `α=t*/ℓ0` | `mℓ0` | `Θ*_exact` | `Θ_FVC` (`FT-W*`) | `Θ*_exact/Θ_FVC` |
|---:|---:|---:|---:|---:|
| 0.25 | 0.001 | 0.148542219 | 0.000487102 | 304.95 |
| 0.25 | 0.1 | 0.148542219 | 0.000524645 | 283.13 |
| 0.25 | 1 | 0.148542219 | 0.001030421 | 144.16 |
| 0.25 | 10 | 0.880060084 | 0.880040097 | 1.000023 |
| 0.50 | 0.001 | 0.022064791 | 0.000486980 | 45.31 |
| 0.50 | 0.1 | 0.022064791 | 0.000511692 | 43.12 |
| 0.50 | 1 | 0.022064791 | 0.000802493 | 27.50 |
| 0.50 | 10 | 0.072239731 | 0.072238090 | 1.000023 |
| 0.75 | 0.001 | 0.003277553 | 0.000486858 | 6.73 |
| 0.75 | 0.1 | 0.003277553 | 0.000499058 | 6.57 |
| 0.75 | 1 | 0.003277553 | 0.000624982 | 5.24 |
| 0.75 | 10 | 0.005929798 | 0.005929664 | 1.000023 |

All rows satisfy `Θ*_exact=Θ*_endpoint=closed` to `<1e-14` relative in the check. Interpretation:
- In the trace-cap-binding regime (`mℓ0≤−log x_*≈7.6275`, all rows with `mℓ0≤1`), the exact threshold is `x_*^α`, independent of `m` and `ℓ0` separately. The FVC/`FT-W*` uniform threshold is smaller by the factors in the table (`45.3×` at `α=0.5`, `305×` at `α=0.25`, `6.73×` at `α=0.75` for small `mℓ0`).
- In the gap-binding regime (`mℓ0≥7.6275`, row `mℓ0=10`), the exact/FVC ratio is `x_m/η_*`, approaching `1` as `mℓ0→∞` (`1.000023` at `mℓ0=10`, `+2.3×10^{-5}`), consistent with report's asymptotic sharpness example (`N=⌊e^{19}⌋` states at energy `1`, `ℓ0=20,t*=19,Θ=1`: `mℓ0=20`, `D=9.39785…`).
- Counterexample A (`ℓ0=2,t*=1,m=1,Θ=1`: `α=0.5,mℓ0=2`) violates the exact budget (`Θ=1 > x_*^{1/2}=0.02206`) and the FVC budget; both reject it.

**Correction/scope note for FVC Cor. 2.3 and report §4.2:** `2log(1+X)` is exact for bounds on `θ(ℓ0)` alone, or asymptotically as `mℓ0→∞`; it is **not** the exact optimum of the full-gap + total-trace package when the trace cap binds at finite `mℓ0`. The exact bound is `B_*`/`Θ_E^*`. FVC Theorem 2.1/Cor. 2.3 and `FT-W* ⇒ E` remain valid as sufficient conditions; all actual-Wilson statuses are unchanged. At `α=0.5` the `x_*^{1/2}=0.0220647908` threshold matches report's staircase LP value `0.02206` at `(m,t_*,ℓ_0)=(0.2,5,10)`, a useful independent cross-check.

---

## 3. Top three concrete attacks for report

### Attack A (exact budget; highest immediate yield) - propagate `B_*`/`Θ_E^*` into `FT-W**`, FVC Cor. 2.3 and the single-cubic thresholds
1. State `FT-W**`: gap `Δ_i≥m`, total trace `θ_i(t*)≤Θ_i`, and `Σ_i w_i B_*(m,ℓ0,t*,Θ_i)≤D*` (or uniform `Θ≤Θ_E^*`). `PROVED` exact for gap+total-trace positive transfer spectra; `FT-W*` is the weaker sufficient envelope. Quantify the gain: at `α=0.5,mℓ0=1`, allowed trace rises from `0.000802` to `0.02206` (`27.5×`); as `mℓ0→∞` the budgets converge.
2. Recomputed thresholds (optional `s_m`/`x_*` refinement): the exact `Θ_E^*` gives a sharper sufficient package using `θ_i(t*)` at time `t*`; optimise over `t*` for fixed `m,ℓ0` (maximise `Θ_E^*`: in cap-binding regime `x_*^α` decreases with `α`, so smaller `t*/ℓ0` allows larger `Θ`; at `t*=0` the trace is the dimension and integer issues enter - treat `α∈(0,1)`). Produce rational interval certificates for `x_*`, `x_m`, the branch boundary `mℓ0=−log x_*`, and the table entries.
3. Kill tests / audit: (i) `B_*→f(θ(ℓ0))` when `t*→ℓ0`? Check limits `α↑1` (then `Θ≤x_*`, matching `θ_*=f^{-1}(D*)`? Careful `w` factor: per-torus `b=f(Θ)` if `t*=ℓ0` and `Θ=θ(ℓ0)`; threshold `Θ=x_*` solves `f(x)=2/2055=D*/15` ✓); (ii) `α↓0` endpoint/integer multiplicity; (iii) verify monotonicity of `B_*` in `Θ` and that `G_Θ(x*)` interior never beats endpoint at thresholds `Θ≤0.2`; (iv) confirm report staircase `0.02206`.
4. Deliverable: `FT-W**` statement, proof (`Hölder` + caps + endpoint optimality in the `D_*` regime; interior regime characterized), updated Table, main `checks.py`.

### Attack B (structural separator frontier) - close or refute `(H1)+(H2)_diag+BP_loc ⇒ E`, and `BP_loc` in the forward separator
1. **Dead-route warning (checked here, `PROVED` arithmetic):** adding an `ε`-Haar component to the all-holonomy flat-refined law gives a full-support gauge-invariant law with `D` still `15log(N_G/|G|)` if one uses the unnormalized weight `w_ε=(1−ε)W+ε Z_{\rm flat}(L)` (then `Z_ε(S)=Z_{\rm flat}(L)`), and restores coarse `BP` for holonomy characters with `ϖ_0∼ε`. **But** it cannot give uniform `(H1)`: test the flatness indicator `f_0=1{c_b(U)\text{ flat}}`; under `ρ_flat`, `f_0≡1`, under Haar `E f_0=p_{\rm flat}=|F|/|G|^{4V}→0`, so `Var_{ρ_ε}(f_0)∼ε(1−ε)` while `E_{n_0}^{ρ_ε}(f_0)∼ε\,ϖ_H p_{\rm flat}`, forcing `ϖ_0=O(p_{\rm flat})→0`. Any proposal to restore `(H1)` by mixing must beat this indicator test.
2. **Alternative attack:** in the report/283 layered forward separator (where `E'=0`, `C_A=∞`), determine whether `BP_loc(n_k,ϖ)` holds (report limitation 2 says it neither asserts nor refutes; report/288 only establish full fine `BP` failure). If `BP_loc` holds, the separator upgrades to `E+FVC+(H1)+RP/BP_loc ⇏ (H2)_diag` (one-step split failure); if it fails with an explicit exponent, isolate the exact mechanism. Concrete finite-observable computation on the layered `Z_2`/compact-`G` model.
3. **Reverse direction attempt:** construct a reflection-positive pure-link law with `(H1)`, `(H2)_diag (1,1,1)`, `BP_loc` and `D>2/137` without rare-flatness collapse (e.g. a coarse law favoring a non-singleton holonomy sector with full support/local weight so `p_flat` is not exponentially tiny, or a finite-group Gibbs measure with holonomy bias at small `β`). Decide whether any finite-group measure satisfies all four; if not, prove a no-go for `(H1)+BP_loc` in the flat-constraint family. This is the last bridge-ledger cell (`OPEN`).
4. Quantifier repair: re-state all report uses with report/288 sharpened `E'=0`, `C_A=∞` (one step), never the finite `L0/n0` bound as divergence at fixed tower.

### Attack C (level-uniform constants for `SC-W`) - explicit uniform `(K_0,K_1)` and consumer propagation
1. Adopt `(SC-W^rep)`: level-uniform constants `C_A>1`, `m>0`, `K_0,K_1<∞` with `α_j≤C_A−m`, `β_{0,j}≤1+K_0/n_j`, `κ_j≤K_1/n_j` for every dyadic level `j` and intermediate law (with `δ_j²≤m K_2/n_{j-1}` by report fixed-margin cross/leakage, or report/138). Only surviving block: prove these for actual tuned Wilson or show failure in an explicit constrained tower.
2. Negative/calibration tests: compute `(α_j,β_{0,j},κ_j)` exactly on the constrained flat-refinement and layered forward-separator towers (report/282/283). The flat tower has `(H2) (1,1,1)` uniform in `j` (so `(SC-W^rep)` holds there but `E` fails); the layered forward tower fails `H2` radically (`E'=0`) and must fail at least one of `α_j,β_{0,j},κ_j` - identifying which is a forced witness.
3. Propagate to report: explicit `(K_0,K_1)` with `p=1` gives `C_{B,j}≤1+K/n_{j-1}` and dyadic product `≤exp(2K/n_0)` (since `Σ_{j≥1}2^{-j}=1`; check indexing `n_0^{-1}/(1−1/2)=2/n_0`), Gram optimum `K_1^*=n_0(1−a)^2/[16(1+a)]` (`n_0=2,a=0,K_1=1`: `u^*≈5.83`, `ϖ≈1.857×10^{-4}`). Compare with single-link/strong-coupling estimates.
4. Kill test: per-level-only constants (`K_j=n_j`) rejected (`Π=3^k→∞`); require `K_0,K_1` independent of `j,tuning,cutoff,tori`.

---

## 4. External audit and credit (verified report findings, snapshot 2026-12-23 04:20Z)

All external content below is from `[internal archive]` and `external_research/HANDOFF.md` (treated as data; none fetched/executed here). None supplies an actual-Wilson estimate for `E/H1/H2/P`; none changes Opening 38 status.

| Source | What it establishes | Bearing on Opening 38 | Credit / licence |
|---|---|---|---|
| **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (folder `submissions/openai-20261028/submission`) | Lean-checked Wightman QFT from 4D Wilson lattice for every simple compact `G`; committee-validated existence; README/committee: **no unique infinite-volume limit, no mass gap**; 9,477 Lean files / 97.5 MB blobs. | Statement-fidelity / consumer-architecture reference only; no finite-box trace/multiplicity budget, no `FT-W*`, no `SC-W` input. | OpenAI, Apache-2.0 (keep LICENSE/NOTICE/THIRD_PARTY); cite pin + Shoal issue #8. |
| **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (`3932084a`, 2026-11-21) | `YangMills.wilson_subsequence`: SU(2) only, one renormalized-Lagrangian-density observable, subsequential, OS axioms, asymptotic freedom, nontriviality; optional scalar Witten reconstruction; **no uniqueness, no clustering, no mass gap**; authors disclaim vetting; license **None**. | Statement-fidelity comparison; no Opening 38 bridge input. Do not cite as uniqueness or gap. | Cite only; no licence file; **do not copy files** (Shoal #11). |
| **Cohen, "One phase or many?"** (2026-11-27, `othermindset.com/papers/one-phase-or-many-v1.pdf`) | Inside OpenAI public hierarchy, Lean-checked equivalences: one phase ↔ lattice limit clusters ↔ unique heat-invariant vector ↔ character space ≤1 point (~130 lemmas/8 files); phase differences only via condensates; does not settle uniqueness. | Qualitative vocabulary for `FT-W*`'s unique-vacuum/trace control; **does not imply the quantitative budget**. The report extended-label toy (`M_k→∞`) shows unique vacuum + gap without trace-multiplicity control is insufficient; Cohen's equivalences cannot replace `B_*`/`FT-W**` or `(SC-W^rep)` constants. | Cite Alexander Ross Cohen; `CLAIMED` (not replayed here). |
| **Shoal** `shoal/yang-mills-mass-gap` (issues #8 V-2, #11 V-5 closed; map 38/45 closed at report snapshot) | Isolated Linux/second-party rerun of OpenAI; Alpöge build 12,589 modules ~9h54m, standard axioms, SU(2), one observable, subsequential, no gap; open R-7,P-1/5/7/8,V-8,R-2. Explicit: never say "half solved"; frozen statement satisfied by a free field. | Verification-protocol/statement-fidelity benchmark only; no gap input. | Cite Shoal issues #8/#11 and URLs. |
| **KITP Yang-Mills Working Group** 3rd (Nov 9) & 4th (Nov 25) statements | 3rd: validation per standard statements; 4th: initial formal theorem "a bit too weak", stronger tests passed; release "not an endorsement". | Statement-fidelity context only. | Cite KITP/committee. |
| **Adjacent lower-dimensional / conditional external results** (Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap`, Apache-2.0; Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 CC-BY-4.0; Misumi 2612.00849; Shen 2611.39042; Piazza-Shen 2610.35286; Nissim 2510.22788; rStation 20 AI preprints; arhancanli WIP; OpenAI Haldane; Grover 2611.07400; Smith Zenodo 24094979; One Cube 2610.00341v7; v4 six-author) | All fixed-spacing, lower-dimensional, conditional or unrefereed; no 4D weak-coupling `E/H1/H2/P` input. | Credit as in report §7; cite-only where no licence. |

**Verdict of external audit (`QUOTE`/`ASSESSMENT`):** no external source provides an actual-Wilson estimate closing `SC-W` or `FT-W*`; the only usable inputs are statement-fidelity/verification vocabulary (Shoal #8/#11, Cohen hierarchy) and reusable templates (Goldstein-Guevara/`balaban-lean`, bharathsrivats area-law Lean, etc.) - none touches the quantitative trace budget `B_*`/`Θ_E^*` or level-uniform `(K_0,K_1)`. All `E/H1/H2/P` remain `OPEN`.

---

## 5. Reproducible checks (`checks.py` → `checks.log`, pure stdlib)

Run `python3 checks.py > checks.log` in this directory. Recorded result: **`ALL CHECKS PASSED`, exit 0, 34 PASS / 0 FAIL**.

1. **FVC constants:** `D*=2/137`, `D*/15=2/2055`, `η*=4.867364226148e-4`, `30log(1+η*)=2/137`, `C_opt=2054.5000405515`, `log C_opt=7.62778780806`.
2. **Literal `FT-W` counterexample:** `D=15b(2,1)=3.535591412522>D*`, failed budget `30log(1+e^{-1})=9.3978506255`, `D(ℓ0=4)=0.53946674`, `D(ℓ0=8)=0.01006050`.
3. **Exact trace-multiplicity extremal:**
   - Exact rational Hölder tests (`yC²≥x³` for `α=1/2`, `y²C³≥x^5` for `α=1/3`, 300 random rational vectors).
   - `x_*=0.000486854994185484` solves `f(x_*)=2/2055`; `x_*/η*=1.0002436053`.
   - Interior optimum at large `Θ`: `α=0.5,mℓ0=0.02,Θ=0.8`: `x*=0.59654263<Xmax=0.64`, `G(x*)=0.6492251172 > G(Xmax)=0.6460865075`. At `E`-threshold (`α=0.5,mℓ0=1,Θ=0.0220647908`) boundary maximizer `x*=Xmax=0.000486854993`.
   - Full 12-row threshold table (`Θ*_exact`, endpoint, `Θ_FVC`, ratios; see §2.3); closed form `max(x_*^α,e^{mτ}x_m)` matches exact to `<2.1e-14` relative; exact=endpoint to `0.0` diff; exact `≥` FVC; ratios `45.3×` (`α=0.5,mℓ0=1e-3`), `27.5×` (`mℓ0=1`), `>1` and `<1.00005` at `mℓ0=10`.
   - Explicit 1-state spectrum at `α=0.5,mℓ0=1,Θ=x_*^{1/2}`: `u=x_*=0.0004868549942 ≤ e^{-1}=0.367879`, `15b=0.014598540146=D*`.
4. **Finite-group reverse separator:** brute-force commuting 4-tuples `N_{S3}=126` (`D=15log21=45.667837`), `N_{D8}=736` (`D=15log92=67.826829`), `N_{Q8}=736`; universal `15log8=45log2=31.191623`.
5. **Forward-separator geometry:** `|S|=(b²−1)L0²`, path links `3bL0³=3M³/b²`, `n'^2<|S|`, unaffected-line margins on legal grid (`b=2,4,8`, `n0=2,3`; e.g. `b=2,n0=2,L0=8: |S|=192,n'^2=16,unaffected≥176`).
6. **`SC-W` quantifier:** non-uniform `K_j=n_j` gives `Π C_{B,j}=3^{10}=59049`; uniform `K=1,p=1` product converges (`prod30=2.3842310246`, `prod60=2.3842310290`).

---

## 6. OPEN items / blockers

1. **Actual Wilson:** `SC-W`, `FT-W*`/`FT-W**` actual-Wilson input, and the Clay mass gap remain **OPEN**; no new actual-Wilson estimate is proved or refuted here.
2. **`B_*` scope:** integer multiplicity rounding means `B_*` is the supremum over finite spectra (continuous optimizer `N` may not be integer; error `O(1/N)`, at the `E`-threshold `N=1` in cap-binding so exact). Endpoints `α=0` (dimension bound, integer multiplicity) and `α→1` need separate treatment; table uses `α∈{0.25,0.5,0.75}`. Rational interval certification of `x_*`, `x_m`, `Θ_E^*` and the branch boundary `mℓ0=−log x_*≈7.6275` is left for Attack A.
3. **Bridge-ledger gaps:** `(H1)+(H2)_diag+BP_loc ⇒ E` in pure-link class is unrefuted; `BP_loc` status in the forward separator is uncomputed; the Haar-mixing route to restore `(H1)` fails the flatness-indicator uniform-`BP` test (`PROVED` inequality, no uniform `ϖ_0`).
4. **Level-uniform `SC-W`:** no explicit uniform `(K_0,K_1)` is proved for actual Wilson; the constrained flat tower satisfies `(H2)(1,1,1)` but fails `E`/`H1`, while the layered forward tower fails `H2` (`E'=0`); exact witness values of `(α_j,β_{0,j},κ_j)` in both constrained towers are not yet computed.
5. **No external input:** report confirms no external `E/H1/H2/P` estimate; do not overclaim adjacent 3D/2D/conditional/AI-generated results.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
