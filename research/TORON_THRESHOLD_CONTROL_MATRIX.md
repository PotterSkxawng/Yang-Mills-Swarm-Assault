# Integrator card

- **Exact claims/labels:**
  1. **Box-level control of `(B°)` - `PROVED-CONDITIONAL` on the principal constant-holonomy reduction `(P_hol)`** (reduced constant-mode local-chart model plus bounded SO(3)-invariant added potential `U`). From certified Ritz upper bounds (K=210, a=1; cross-checked K=238, a=1) and exact rational fixed-point Taylor bounds: any box with `β_eff(s) ≥ 353/4000 = 0.08825` and `Ω=0` violates `(B°)`; any box with `β_eff(s) ≥ 2541/10000 = 0.2541` and `Ω ≤ 27/8 = 3.375` (which covers the minimal `V_nz` extension oscillation `Ω_nz = 3.3749039418…`) violates `(B°)`. Certificates: `B_lb/δ_ub = 1.001641 > 1` at `β=0.08825` (K=238, a=1) and `e^{-27/8} B_lb/δ_ub = 1.000673 > 1` at `β=0.2541` (K=238, a=1); K=210 a=1 gives `1.000427` and `1.001008` at `0.08825` and `1273/5000 = 0.2546`. Gap form: at `β_eff=1`, `λ_1(1)+Ω < 4.8049669 + 27/8 = 8.1799669 < a_* = log(1/δ)`, and any `Ω ≤ 21/5 = 4.2` violates the necessary `(B°)` gap `s(E_1-E_0) ≥ a_*`.
  2. **Escape-window necessity for `(B_tun)` and Smith `E` - `PROVED-CONDITIONAL` on `(P)+(P_hol)`** and the proved dyadic-box implication `E ⇒ (B°)` at `T_1=2048ℓ_0`. Any `(B_tun)` witness box must satisfy `β_eff(s) < 2541/10000 = 0.2541` when `Ω ≤ 27/8` (or `< 353/4000 = 0.08825` when `Ω=0`), i.e. with `β_eff(s)=c_1(C(h)−log s)` and `c_1=11/(3π²)`, `s > e^{C(h)} e^{-β_0/c_1}(1−o(1))`, with exact rational factors `0.7885626…` (`Ω=0`) and `0.5046129…` (`Ω ≤ 27/8`, K=238; `0.5039343…` with K=210). Smith `E` at scale `ℓ_0` forces `β_eff(2048ℓ_0) < 2541/10000` and hence `ℓ_0 > 2.4639304×10^{-4} e^{C(h)}(1−o(1))` (`Ω ≤ 27/8`; `3.8504035×10^{-4} e^{C(h)}` when `Ω=0`).
  3. **Non-control of `(B_tun)` and `E` - `COUNTEREXAMPLE` in the abstract positive-spectrum class and in the exact 2D SU(2) principal-box benchmark (`TOY`, not 4D Wilson), plus `ERRATUM` to the prior-wave consumer-bridge report §5.1 Family B.** The toron/effective-potential threshold does **not** decide `(B_tun)` or Smith `E`: (i) the valid Family A has box failure on the entire window `s ≤ 1` and box pass for `s ≥ 2` (`(B_tun)` holds); (ii) the prior Family B claim "window passes yet `(B_tun)` fails" is invalid - its own hypotheses give `X(s_0) < c`, so `s_0` is a witness box and `(B_tun)` holds; (iii) the corrected non-control statement is that reduced-criterion inconclusiveness `e^{-Ω}B_K(β_eff(s)) < δ` does not imply `(B_tun)` or even a box pass (constant trace `X(s)=log(1+e^{-9.0}) > c` for all `s` fails `(B_tun)` while the reduced lower-bound test is inconclusive); (iv) in the exact 2D SU(2) principal-box continuum limit, `X_∞(1) > 1/8192` (box fails) while `X_∞(11/5) < 1/8192` (box passes, so `(B_tun)` holds), certified exactly.
  4. **Actual 4D SU(2) Wilson verdict - `OPEN`.** No unconditional control of `(B°)`, `(B_tun)`, `E`, or the mass gap by the toron threshold is proved. The minimal missing lemma is isolated: `(M1)` actual-Wilson `(P_hol)` with a uniform bounded oscillation `Ω ≤ 27/8` (or the sharper allowance), plus, conditional on `(M1)`, the escape-window trace decision `(EW)` - either a box `s` with `β_eff(s) < 0.2541` and `limsup_N X_N(s) ≤ c` (which gives `(B_tun)` and Smith `E`), or `liminf_N X_N(s) > c` for every `s` in that escape window (which gives `¬(B_tun)` and `¬E`).
- **Scope:** all Ritz inequalities and thresholds concern the reduced constant-mode local-chart Hamiltonian `H_cl(β) = -(4β)^{-1}Δ_V + β W(V)` on `R^9` (plus bounded measurable SO(3)-invariant `U`), or conditional principal-box transfers under the named hypotheses `(P_hol)`, `(P)`, `(SCAL)`. The 2D SU(2) benchmark is a 2D lattice-gauge testbed (`TOY`). No actual 4D SU(2) Wilson theorem, no Clay claim, and no unconditional `(B_tun)`/`E` statement is made.
- **Constants:** `c=1/8192`; `δ=e^c−1` with exact rational bracket width `8.34×10^{-82}`; `a_*=log(1/δ) ∈ (9.01085231, 9.01085232)`; `c_1=11/(3π²) ∈ (0.371511005172, 0.371511007538)`; `Ω_nz=3.3749039418… < 27/8=3.375` (inherited Ewald evaluation); certified `B_210(1)/δ_ub = 680.711501`; `B_lb/δ_ub = 1.001641` at `β=0.08825` (K=238 a=1); `e^{-27/8}B_lb/δ_ub = 1.000673` at `β=0.2541` (K=238 a=1); sharp numerical roots `β_c(0)=0.0882110`, `β_c(Ω_nz)=0.2540376` (K=238 a=1; K=210 a=1: `0.0882398`, `0.2544971`); escape factors `0.7885626…` (`Ω=0`) and `0.5046129…` (`Ω ≤ 27/8`); dyadic discard factors `3.8504035×10^{-4}` and `2.4639304×10^{-4}`; gap allowance `Ω < a_*−λ_1(1) ≈ 4.2059` (`Ω ≤ 21/5` certified at `β_eff=1`).
- **Files:** `REPORT.md`; `checks.py` → `checks.log` (**26 PASS / 0 FAIL**, pure Python 3 stdlib, deterministic, exact `Fraction`/integer arithmetic); `cert210_a1_seed.json` and `cert238_a1_seed.json` (read-only copies of the published certified Ritz upper-bound/cluster tables; provenance below); exploratory `explore_thresholds.py`.
- **One-line public summary:** Exact control matrix for the toron/effective-potential threshold: it conditionally forces `(B°)` failure at fixed boxes, only confines `(B_tun)`/Smith `E` witnesses to a large-box escape window, and cannot decide either; an erratum and two exact countermodels isolate the remaining escape-window lemma.
- **Opening exploited:** prior-wave exact K=210 a=1 Ritz upper-bound certificate (210 levels, `B/δ=680.315562` at `X=10001/10000`); exact K=238 a=1 two-sided Ritz interval certificate (`B_238(1)/δ ∈ (692.795200, 692.795547)`, `(B°)` failure for `β ≥ 0.08825`); exact dilation scaling `H_cl(β)=β^{-1/3}H_cl(1)`; min-max added-potential bound; prior-wave consumer-bridge box-level theorem and abstract spectral families; finite-N `(B_tun) ⇔ Smith E` consumer package and dyadic-box `E ⇒ (B°)` implication.
- **Ledger item moved:** actual-Wilson relevance of the toron/effective-potential threshold to `(B°)/(B_tun)/E` - moved from seeded `OPEN` to **scope-decided / conditional control matrix**: box-level `(B°)` control is `PROVED-CONDITIONAL` on `(P_hol)`; `(B_tun)` and Smith `E` receive only conditional escape-window necessity, never sufficiency; non-control is proved by explicit countermodels; actual 4D SU(2) Wilson remains `OPEN` with minimal missing lemma `(P_hol)+(EW)`.

---

## 1. Question, definitions, and named hypotheses

### 1.1 The three targets

Fix a principal-tuned box of scale `s>0` (lattice spacing `a_N=1/N`, spatial side `2Ns`, temporal extent `Ns`, tuned `β_N→∞`), with normalized positive trace-class Wilson transfer operator `R_{N,s}` and

\[
X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\bigl(1+\theta_N(s_N)\bigr),\qquad c:=\frac1{8192}=2^{-13},\qquad \delta:=e^c-1,
\]
\[
(B^\circ)\text{ at }s:\quad X_N(s)\le c\ \text{for all large }N;\qquad (B_{\rm tun}):\quad \exists s>0\ \exists N_0\ \forall N\ge N_0:\ X_N(s)\le c;
\]
\[
\text{Smith }E:\quad \exists\ell_0,K\ \forall N\ge K:\ D_N(h;\ell_0)\le \frac{2}{137}.
\]

The finite-`N` equivalence `(B_tun) ⇔ Smith E` is a proved prior-wave theorem (quoted, not reproved here). The dyadic-box implication `E ⇒ (B°)` at `T_1=2048ℓ_0` is likewise quoted from the established Smith/dyadic-box consumer theory.

### 1.2 Reduced model and named hypotheses

The principal-box running parameter along the tuning is
\[
\beta_{\rm eff}(s)=c_1\bigl(C(h)-\log s\bigr)+o(1),\qquad c_1=\frac{11}{3\pi^2}=0.3715110067\ldots,
\]
as used in the prior-wave consumer bridge. The reduced constant-mode quantum mechanics is
\[
\widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad V\in\mathbb R^{3\times3},\quad W(V)=\sum_{1\le i<j\le3}|v_i\times v_j|^2=\tfrac12\bigl[(\operatorname{Tr}G)^2-\operatorname{Tr}G^2\bigr],\quad G=VV^{\mathsf T},
\]
on SO(3)-invariant functions, with exact dilation scaling `H_cl(β) ≅ β^{-1/3} H_cl(1)` for trial parameter `a(β)=β^{2/3}a_0`. Trial functions are `P(G)e^{-a\operatorname{Tr}G}` (even, `K=210`, degree `≤4`) and `det(V)P(G)e^{-a\operatorname{Tr}G}` (odd, `28` states, degree `≤2`, total `K=238`).

Hypotheses used below, exactly as named:

- **`(SCAL)`**: the principal-box running parameter satisfies `β_eff(s)=c_1(C(h)−log s)+o(1)`.
- **`(P_hol)`**: on the constant-holonomy sector, in dimensionless units `ŝH`, the box Hamiltonian is `Ĥ_hol = Ĥ_cl(β_eff(s)) + U`, where `U` is bounded measurable SO(3)-invariant with oscillation `Ω := sup U − inf U`, and its trace lower-bounds the box trace `θ(s)` (the formulation of the prior-wave consumer bridge).
- **`(P)`**: spectral convergence of finite-`N` transfer spectra to a self-adjoint renormalized principal-box Hamiltonian (used only in the `(B_tun)` escape-window statement).

All of `(SCAL)`, `(P_hol)`, `(P)` are `OPEN` for actual 4D SU(2) Wilson theory.

---

## 2. Certified Ritz input and exact arithmetic

### 2.1 Seed certificates used (quoted, verified for multiplicity/completeness)

- **K=210, a=1** (`cert210_a1_seed.json`, 210 certified rational upper bounds `hi_j` with `DEN=10^7`, four S3 blocks of dimensions `51, 21, 69, 69`): `λ_0 < 3.2686687`, `λ_1 < 4.8049669` (5-fold), `λ_209 < 22.5118209`; the script re-checks multiplicity sum 210, block dimensions, and the excited spectrum of 209 levels.
- **K=238, a=1** (`cert238_a1_seed.json`, 36 even + 8 odd certified cluster intervals): `λ_0 < 3.2686688`, `λ_1 < 4.8049670`; 238 levels, 237 excited. This is the cross-thread K=238 a=1 certificate with `B_238(1)/δ ∈ (692.795200, 692.795547)`.

No new Ritz inertia computation is claimed here; both tables are exact rational certificates produced in prior work and copied read-only. This report's exact computation is the control/threshold arithmetic, escape-window factors, and countermodel certificates.

### 2.2 Exact rational fixed-point Taylor bounds

For rational `y>0`, write `y=2^k z` with `z=p/q≤1`. The odd partial sum `S_{101}(z)=Σ_{n=0}^{101}(-z)^n/n!` is a lower bound and the even partial sum `S_{102}(z)=S_{101}(z)+z^{102}/102!` an upper bound for `e^{-z}`. Evaluating each as a single integer ratio with denominator `q^{101}101!` (resp. `q^{102}102!`) and squaring `k` times with floor/ceiling truncation at `Q=10^{50}` returns integers `(L,U)` with `L/Q ≤ e^{-y} ≤ U/Q`. No floating point enters any certified inequality.

Certified constants:

- `δ = e^{1/8192}−1` bracket via exact series through `n=16` plus geometric tail, width `8.34×10^{-82}`; agrees with the prior bracket `122077/10^9 < δ_lb < δ_ub < 122078/10^9`.
- `a_* = log(1/δ) ∈ (9.01085231, 9.01085232)` (certified by comparing `e^{-9.01085231} > δ_ub` and `e^{-9.01085232} < δ_lb`).
- `π ∈ (3.14159265, 3.14159266)` gives `c_1 = 11/(3π²) ∈ (0.371511005172, 0.371511007538)`.
- `Ω_nz = √3π − Ω_{1\ell} = 3.374903941761… < 27/8 = 3.375` (inherited Ewald evaluation; used as a conservative rational upper bound so that every statement for `Ω ≤ 27/8` covers `Ω_nz`).

### 2.3 Certified box-level threshold witnesses

For rational `β_0` and rational `X` with `X³ ≥ 1/β_0`, the lower bound
\[
B_K(\beta)\ \ge\ \sum_{j\ge1} e^{-X\,hi_j} \quad\text{for all }\beta\ge\beta_0
\]
is computed with the integer fixed-point bounds above. Certified results:

| spectrum | `Ω` | rational `β_0` | rational `X` | certified lower bound | exact value |
|---|---:|---:|---:|---:|---:|
| K=210, a=1 | 0 | `353/4000 = 0.08825` | `11230483/5000000` | `B_lb/δ_ub` | `1.000427 > 1` |
| K=210, a=1 | `≤ 27/8` | `1273/5000 = 0.2546` | `78889137/50000000` | `e^{-27/8}B_lb/δ_ub` | `1.001008 > 1` |
| K=238, a=1 | 0 | `353/4000 = 0.08825` | (script) | `B_lb/δ_ub` | `1.001641 > 1` |
| K=238, a=1 | `≤ 27/8` | `2541/10000 = 0.2541` | (script) | `e^{-27/8}B_lb/δ_ub` | `1.000673 > 1` |

At `β=1`, K=210 a=1 gives `B_lb/δ_ub = 680.711501` (with `X=1`; the published `680.315562` used conservative `X=10001/10000`). Numerical sharp roots (floating comparison only, not used in any proof): K=238 a=1 `β_c(0)=0.0882110`, `β_c(Ω_nz)=0.2540376`; K=210 a=1 `0.0882398`, `0.2544971`. Thus the certified witnesses are within `4×10^{-5}` and `6×10^{-5}` of the sharp roots respectively.

Gap certificates at `β_eff=1`: `λ_1(1) < 4.8049669` (K=210 a=1 upper bound) and `< 4.8049670` (K=238 a=1), so for any `Ω ≤ 27/8`, `λ_1+Ω < 8.1799669 < 9.01085231 < a_*`. More sharply, any `Ω ≤ 21/5 = 4.2` gives `λ_1+Ω < 9.0049669 < a_*`; the sharp allowance is `a_*−λ_1 ≈ 4.2059`.

---

## 3. Theorem 1 - Box-level control of `(B°)` (`PROVED-CONDITIONAL` on `(P_hol)`)

**Theorem 1.** Assume `(P_hol)` at a box of scale `s` with bounded measurable SO(3)-invariant `U` of oscillation `Ω`. Then for every `j≥1` in the trial space,
\[
s(E_j-E_0)\le \beta^{-1/3}\lambda_j(1)+\Omega,\qquad \theta(s)\ge e^{-\Omega}B_K(\beta),\qquad \beta=\beta_{\rm eff}(s).
\]
Consequently:
1. If `Ω=0` and `β_eff(s) ≥ 353/4000 = 0.08825`, then `X(s)>c`, i.e. `(B°)` fails at that box (certified at K=238 a=1 with ratio `1.001641`, and at K=210 a=1 with ratio `1.000427`).
2. If `Ω ≤ 27/8 = 3.375` (in particular if `U` is any bounded SO(3)-invariant extension of `V_nz` with minimal oscillation `Ω_nz=3.3749039418…`) and `β_eff(s) ≥ 2541/10000 = 0.2541`, then `X(s)>c`, i.e. `(B°)` fails at that box (certified at K=238 a=1 with ratio `1.000673`; K=210 a=1 certifies `0.2546`).
3. **Gap form.** If `β_eff(s)=1` and `Ω ≤ 21/5 = 4.2` (in particular `Ω ≤ Ω_nz`), then `s(E_1−E_0) < a_*`, so the necessary `(B°)` gap `s(E_1−E_0) ≥ a_*` fails and `(B°)` fails.

*Proof.* The prior-wave min-max theorem gives `E_j(Ĥ_cl+U) ≤ λ_j(β)+sup U` for `j<K` and `E_0 ≥ inf U`; subtracting and using `λ_j(β)=β^{-1/3}λ_j(1)` gives the gap bound. Summing `e^{-s(E_j-E_0)}` over the `K−1` excited trial states gives `θ(s) ≥ e^{-Ω}Σ_{j≥1}e^{-λ_j(β)} = e^{-Ω}B_K(β)`. Since `θ(s) ≤ δ` would imply `X(s)=log(1+θ(s)) ≤ log(1+δ)=c`, a lower bound `e^{-Ω}B_K(β) > δ` forces `(B°)` failure. The exact rational certificates in §2.3 establish the three numbered inequalities; monotonicity of `B_K(β)` in `β` (all `λ_j>0`) extends each certificate from `β_0` to every `β ≥ β_0`. For item 3, `s(E_1−E_0) < a_*` gives `e^{-s(E_1−E_0)} > e^{-a_*} = δ`, hence `θ(s)>δ` and `X(s)>c`. ∎

**Interpretation.** At fixed boxes, the toron/effective-potential threshold *does* control `(B°)` - negatively and one-sidedly - within the reduced model and conditionally on `(P_hol)`. It gives no positive box-pass certificate.

---

## 4. Theorem 2 - Escape-window necessity for `(B_tun)` and Smith `E` (`PROVED-CONDITIONAL`)

**Theorem 2.** Assume `(P_hol)` at every box with a uniform bound `Ω ≤ 27/8` (or `Ω=0`), `(P)`, and `(SCAL)`. Then:
1. **`(B_tun)` witness window.** If `(B_tun)` holds, there is a witness box `s=t_0` with
   \[
   \beta_{\rm eff}(t_0)<\frac{2541}{10000}=0.2541\quad(\Omega\le 27/8),\qquad\text{equivalently}\qquad t_0>e^{C(h)}e^{-\beta_0/c_1}(1-o(1)).
   \]
   With the certified bracket for `c_1`, the escape factor is `e^{-\beta_0/c_1} ∈ [0.5046129, 0.5046129]` for `β_0=0.2541` (and `0.5039343…` for K=210 `β_0=0.2546`). For `Ω=0` (`β_0=353/4000=0.08825`), the factor is `0.7885626…`.
2. **Dyadic-box constraint for Smith `E`.** If Smith `E` holds at scale `ℓ_0`, then its dyadic box `T_1=2048ℓ_0` must satisfy
   \[
   \beta_{\rm eff}(2048\ell_0)<\frac{2541}{10000}=0.2541\quad(\Omega\le27/8),\qquad\text{so}\qquad \ell_0>2.4639304\times10^{-4}\,e^{C(h)}(1-o(1)),
   \]
   and for `Ω=0`, `β_eff(2048ℓ_0)<353/4000=0.08825`, so `ℓ_0>3.8504035×10^{-4} e^{C(h)}(1−o(1))`. (K=210 a=1 gives `2546/10000` and `2.4606165×10^{-4}`, consistent and marginally weaker.)

*Proof.* Item 1: if every `(B_tun)` witness had `β_eff(s) ≥ β_0`, Theorem 1 would force `X_N(s)>c` for all large `N` at that same box, contradicting the witness bound `X_N(s) ≤ c` for `N ≥ N_0`. Item 2: the prior-wave dyadic-box implication gives `(B°)` at `T_1=2048ℓ_0` from Smith `E`; if `β_eff(T_1) ≥ β_0`, Theorem 1 contradicts that box bound. Solving `c_1(C(h)−log s) < β_0` gives the displayed factors; the rational brackets for `c_1` and exact `e^{-x}` bounds yield the printed intervals (`checks.log` §S3). ∎

**What this does and does not say.** Theorem 2 excludes witness boxes in the weak-coupling half `β_eff ≥ β_0`; it says nothing about the escape window `β_eff < β_0`, where a witness may or may not exist. It therefore cannot refute `(B_tun)` or `E` (a witness may live in the escape window), nor can it prove either. This sharpens the prior-wave K=84 factors `0.4861…` / `0.7806…` and thresholds `0.268` / `0.092` to `0.5046…` / `0.7886…` and `0.2541` / `0.08825`.

---

## 5. Theorem 3 - Non-control of `(B_tun)`/`E`, countermodels, and erratum

**Theorem 3 (non-control).** The reduced toron/effective-potential threshold (equivalently, any statement of the form "`(B°)` fails at every box with `β_eff(s) ≥ β_0`") does not logically decide `(B_tun)` or Smith `E`.

**(a) Valid Family A (`COUNTEREXAMPLE`, abstract positive trace-class spectra).** Let `σ(s)=9.00` for `s≤1`, `σ(s)=9.00+0.02(s−1)` for `1<s<2`, `σ(s)=9.02` for `s≥2`, and set `X(s)=\log(1+e^{-σ(s)})` (one excited level `E_1(s)=σ(s)/s`). Exact rational bounds certify `e^{-9.00} > δ_ub` (so `X(s)>c` for every `s≤1`, i.e. every box in the weak-coupling window fails `(B°)`) and `e^{-9.02} < δ_lb` (so `X(s)<c` for every `s≥2`). Thus `(B_tun)` **holds** with witness `t_0=2`, while the entire window `s≤1` where `β_eff(s) ≥ β_0` fails. Box failures restricted to `β_eff ≥ β_0` therefore cannot refute `(B_tun)`.

**(b) `ERRATUM` to the prior-wave consumer-bridge report §5.1 Family B.** That report defines a Family B by `σ(s)=a_*+ε` for `s≤s_0`, decreasing to `a_*−ε` for `s≥s_1`, and asserts "the window passes, yet `(B_tun)` fails." The assertion is false as stated: `σ(s)>a_*` means `e^{-σ(s)}<e^{-a_*}=δ`, hence `X(s)=\log(1+e^{-σ(s)})<c` at the fixed box `s=s_0`; by definition of `(B_tun)` (or the prior consumer theorem `(CTL)_s` at one box with `X_∞(s_0)<c`), `s_0` is a witness and `(B_tun)` **holds**. Correspondingly, any genuine fixed-box pass `X_N(s_0)≤c` for all large `N` is already a `(B_tun)` witness; there is no counterexample to "actual fixed-box pass implies `(B_tun)`".

**Corrected non-control statement (`Family B′`).** What fails is the converse: the reduced box criterion is one-sided, so its *inconclusiveness* does not imply `(B_tun)`. Take `σ(s)≡9.00` (one excited level `E_1(s)=9/s`): then `X(s)=\log(1+e^{-9.00})>c` for every `s>0`, so `(B_tun)` **fails**, while the reduced lower-bound test `e^{-Ω}B_K(β_eff(s))<δ` is < 1 (inconclusive) on the window `0<β_eff(s)<β_0`. Hence neither `(B_tun)` nor its negation follows from the toron lower-bound criterion alone.

**(c) Exact 2D SU(2) lattice-gauge benchmark (`TOY`/2D, not 4D Wilson).** In the proved 2D SU(2) principal-box continuum benchmark at `σ=1` (`(CTL)_s` and infinite atoms),
\[
X_\infty(s)=\log\Bigl(1+\sum_{j\in\mathbb N+1/2}\exp\bigl(-\tfrac83 s^2 j(j+1)\bigr)\Bigr).
\]
At `s=1`, the first term alone gives `θ≥e^{-2}>δ_ub`, so `X_∞(1)>c` (the box fails `(B°)`). At `s=11/5`, exact upper bounds give
\[
\theta\le e^{-242/25}+e^{-1936/75}+2e^{-242/5}=6.252151\times10^{-5}<\delta=1.220778\times10^{-4},
\]
so `X_∞(11/5)<c` (the box passes; `(B_tun)` holds at `s=11/5`). Thus even in an exact 2D lattice-gauge principal-box limit, small-box `(B°)` failure coexists with `(B_tun)`; the toron-style weak-coupling-window failure cannot refute `(B_tun)`.

**(d) Consequence for Smith `E`.** Since `E` forces its dyadic box into the escape window (Theorem 2(2)), box failures in `β_eff≥β_0` cannot refute `E`. Conversely, no box-level threshold supplies an actual box pass, so the threshold cannot prove `E` either. `E` is `OPEN` for actual Wilson; the threshold decides neither truth value.

---

## 6. Theorem 4 - Actual 4D SU(2) Wilson verdict and minimal missing lemma

**Theorem 4 (actual-Wilson verdict).** For actual 4D SU(2) Wilson theory, the toron/effective-potential threshold provides **no unconditional control** of `(B°)`, `(B_tun)`, Smith `E`, or the mass gap. All statements of Theorems 1-2 are conditional on `(P_hol)` (and `(P)`/`(SCAL)` for the escape window), none of which is proved for actual Wilson: deriving `(P_hol)` requires principal holonomy reduction, control of the nonperiodic 9D compact-quotient cutoff/Laplacian transfer, and control of nonzero-mode and noncommuting one-loop determinant contributions to the effective potential with a uniform oscillation bound `Ω ≤ 27/8` (or at least below the certified allowance `Ω_allow(238,1) ≈ 6.5407`). The actual-Wilson status of `(B°)`, `(B_tun)`, `E`, `(H2)`/`BP_loc`, and the mass gap remains `OPEN`; no breakthrough claim is made is made.

**Minimal missing lemma.** Closure of the actual-Wilson question fails exactly at the following pair, with the first load-bearing and the second conditional on it:

- **`(M1)` Actual-Wilson `(P_hol)` with bounded invariant oscillation:** along the principal tuning, the dimensionless constant-holonomy box Hamiltonian is `Ĥ_cl(β_eff)+U` with `U` bounded measurable SO(3)-invariant and uniformly `Ω ≤ 27/8` (or a certified sharper finite-K allowance), together with `(P)` spectral convergence.
- **`(M2)` Escape-window trace decision (`EW`):** with `β_0=2541/10000` (`Ω≤27/8`) or `β_0=353/4000` (`Ω=0`), **either**
  \[
  \exists\,s\in(0,e^{C(h)}e^{-\beta_0/c_1})\quad \limsup_{N\to\infty}X_N(s)\le c \qquad(\Rightarrow (B_{\rm tun})\text{ and Smith }E),
  \]
  **or**
  \[
  \forall\,s\in(0,e^{C(h)}e^{-\beta_0/c_1})\quad \liminf_{N\to\infty}X_N(s)>c \qquad(\Rightarrow \neg(B_{\rm tun})\text{ and }\neg E).
  \]

`(EW)` is the minimal lemma: every unconditional implication from the reduced toron threshold to `(B_tun)` or `E` factors through it, and no proof or refutation of `(EW)` is known for actual 4D SU(2) Wilson. The finite-`N` equivalence `(B_tun)` ⇔ Smith `E` then converts a decision of `(EW)` into a decision of `E`.

---

## 7. Reproducibility and files

```sh
python3 checks.py > checks.log     # pure Python 3 stdlib, deterministic, ~seconds; 26 PASS / 0 FAIL
```

`checks.py` sections: S0 exact `δ`, `a_*`, `π`/`c_1`, `Ω_nz<27/8` constants; S1 K=210 a=1 level-table sanity (210 states, blocks `51+21+69+69`, 209 excited); S2 exact rational thresholds for `Ω=0` (`353/4000`), `Ω≤27/8` (`1273/5000` at K=210), `β=1` trace `680.711501`, gap certificates (`Ω≤27/8` and `Ω≤21/5`); S2b cross-thread K=238 a=1 cert (`353/4000` ratio `1.001641`, `2541/10000` ratio `1.000673`); S3 exact rational brackets for escape factors and dyadic division by `2048`; S4 Family A, Family-B′ textual erratum, and 2D SU(2) benchmark certificates. `checks.log` records the 26 PASS / 0 FAIL output.

Files: `REPORT.md` (this report); `checks.py`; `checks.log`; `cert210_a1_seed.json`; `cert238_a1_seed.json`; exploratory `explore_thresholds.py` (floating root/table only, not used in proofs). All writes are confined to this work directory.

---

## 8. Credits and scope summary

Internal prior-wave inputs (read-only, credited): exact K=210 a=1 Ritz certificate and all-beta fixed-point transfer; exact K=238 a=1 two-sided Ritz certificate; K=84 baseline; dilation scaling and min-max added-potential bound; extension minimal-oscillation lemma and chart-gluing facts; exact 1027/1028 constrained-flat boundary (not used as a Wilson input); principal-box consumer package `(B_tun) ⇔ Smith E`, bottom-gap/zero-atom lemma, and dyadic-box `E ⇒ (B°)` implication; consumer-bridge box-level theorem, escape-window method, and abstract Families A/B (with the Family-B erratum above); exact 2D SU(2) principal-box benchmark and 2D Z_q finite-atom benchmark. No external data or unlicensed material was used.

**Final label summary.** `PROVED-CONDITIONAL`: Theorem 1 (box-level `(B°)` control on `(P_hol)`), Theorem 2 (`(B_tun)`/`E` escape-window necessity on `(P)+(P_hol)`), exact rational thresholds and escape factors. `PROVED` (exact arithmetic + cited certified seed tables; reduced model): threshold comparisons, gap certificates, escape-factor brackets. `COUNTEREXAMPLE` (abstract positive-spectrum class; exact 2D SU(2) benchmark): non-control of `(B_tun)`/`E`. `ERRATUM`: prior-wave Family B. `NUMERICAL`: sharp floating roots and inherited `Ω_nz` Ewald value. `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(P_hol)`, `(P)`, `(EW)`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
