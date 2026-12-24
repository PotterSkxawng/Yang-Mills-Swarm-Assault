# earlier report - Consumer bridge and scope guard for the toron / principal-box effective-potential campaign

## Integrator card

| Field | Content |
|---|---|
| **Wave / slot / role** | earlier report · Campaign C03 · Bridge/Consumer 2 (B2) |
| **Ledger items moved** | C03-L8 (primary: consumer bridge), C03-L4 (secondary: actual-Wilson relevance), C03-L7 (secondary: scope verdict). Proposed ledger change: C03-L8 moves from `OPEN` to **answered at consumer-statement level** (`PROVED` model constants + `PROVED-CONDITIONAL` actual-box bridge; actual Wilson stays `OPEN`); C03-L4 moves to **scope-decided / conditional escape window only**; C03-L7 moves to **scope verdict: constrained restricted-flat class only, no Wilson implication**. |
| **Claims / labels** | (1) `PROVED` (certified computation, reduced local-chart constant-mode model): K=238 `B_lb/delta_ub=684.827802 > e^6.528`; K=210(a=1) `> e^6.5225`; K=210(a=6/5) `> e^6.509`; β≥51/200=0.255 failure for any Ω≤Ω_nz; β≥883/10000 failure for Ω=0; gap thresholds β≥19/125 (Ω=0) and β≥31/50 (Ω≤Ω_nz); gap allowance >4.205699 (K=238) / >4.205885 (K=210 a=1). (2) `PROVED-CONDITIONAL` on named (P)+(P_hol)+(SCAL): escape window β_eff<51/200 and s>0.5 e^{C(h)} (Ω≤Ω_nz), β_eff<883/10000 and s>0.788 e^{C(h)} (Ω=0). (3) `PROVED` overclaim/scope corrigenda. (4) Actual 4D SU(2) Wilson (B°), (B_tun), E, (H2), mass gap: `OPEN`. |
| **Scope** | All Ritz inequalities and thresholds are for the reduced local-chart constant-mode Hamiltonian `H_cl(β)` (plus bounded SO(3)-invariant U); compact-quotient analytic transfer is `PROOF SKETCH WITH GAPS`; actual 4D SU(2) Wilson targets are untouched and `OPEN`. |
| **New exact constants** | β_*(Ω=0) = 883/10000 = 0.0883 (K=210, a=1, ratio 1.002394); β_*(Ω≤Ω_nz) = 51/200 = 0.255 (K=238, a=6/5, ratio 29.237368 > e^3.375 = 29.224284; K=210 a=1 also 29.372853); gap thresholds 19/125=0.152 and 31/50=0.62; escape factors 1/2 and 0.788; Ω allowance at β=1: >6.528 (K=238) and >6.5225 (K=210 a=1). |
| **Artifacts** | `REPORT.md` (this file), `checks.py` → `checks.log` (30 PASS / 0 FAIL; pure Python 3 stdlib; reads the two seed certificate tables read-only), `CLAIM.md`. |
| **One-line public summary** | Exact rational re-certification sharpens the reduced toron obstruction thresholds and separates what the constant-mode effective-potential results do and do not imply for Wilson (B°), (B_tun), Smith E, (H2), and the mass gap. |
| **Opening exploited** | earlier report K=84/min-max/extensions/seeds; earlier report/earlier report consumer bridges; earlier report K=210/238 certified clusters; earlier report K=210 a=1 all-β certificate; earlier report exact 1027/1028 constrained-flat boundary and errata. |
| **Opening → result → ledger** | Seed K=238/K=210 certificates → independent exact rational constants and a scope-guarded consumer theorem package → C03-L8 answered conditionally, C03-L4/C03-L7 scope decided, actual Wilson still `OPEN`. |

---

## 0. Verdict at a glance

1. **Seed re-certification (`PROVED`, reduced constant-mode model).** Using the published earlier report cluster brackets (K=238: 210 even `P(G)` degree≤4 plus 28 odd `det(V)P(G)` degree≤2 at `a=6/5`) and earlier report K=210 level list (`a=1`), exact fixed-point/Taylor arithmetic reproduces `B_238^lb/δ_ub = 684.827802 > e^{6.528}`, `B_210(a=6/5)^lb/δ_ub = 671.583488 > e^{6.509}`, and `B_210(a=1)^lb/δ_ub = 680.315562 > e^{6.5225}` (the last at `X=10001/10000`; with `X=1` the same table gives `680.711501`).
2. **New all-β trace thresholds (`PROVED`, reduced model).** For any bounded SO(3)-invariant added potential `U` of oscillation `Ω` in `\widehat H`-units:
   - `Ω=0`: `(B°)` fails for every `β≥883/10000=0.0883` (K=210, `a=1`; exact ratio `1.002394`).
   - `Ω≤Ω_nz=3.3749039418`: `(B°)` fails for every `β≥51/200=0.255` (K=238, `a=6/5`; ratio `29.237368>e^{3.375}=29.224284`; K=210 `a=1` also certifies `29.372853`). The certificate uses the slightly weaker rational bound `Ω≤3.375`.
   This improves the seed K=84 threshold `0.268` (for `Ω≤Ω_nz`) and retains `0.0883` (for `Ω=0`).
3. **New gap-form constants (`PROVED`, reduced model).** At `β=1`, `\widehat E_1-\widehat E_0 ≤ λ_1+Ω < 4.805153+3.375 = 8.180153 < 9.010852 < a_*` (K=238; K=210 `a=1`: `8.179967`), so the necessary `(B°)` gap fails at `β=1` for every `Ω≤Ω_nz`. The exact gap-violation allowance is `Ω< a_*-λ_1`: `>4.205699` (K=238) or `>4.205885` (K=210 `a=1`), improving the K=84 value `4.1771`. Explicit rational gap thresholds: `β≥19/125=0.152` when `Ω=0`; `β≥31/50=0.62` when `Ω≤Ω_nz` (K=238 lhs `9.010483`, K=210 lhs `9.010265`).
4. **Conditional actual-Wilson escape window (`PROVED-CONDITIONAL`).** Under `(P)+(P_hol)+(SCAL)` with `Ω_eff≤Ω_nz` on the failed region, any `(B_tun)` witness must have `β_eff(s)<51/200`; in the exact principal scaling `β_eff(s)=c_1(C(h)-log s)` this gives `s>0.503391… e^{C(h)}> (1/2)e^{C(h)}` (since `exp(0.255/c_1)<2` is certified with `c_1>0.371510`). For `Ω=0`, a witness must have `β_eff(s)<883/10000` and `s>0.788457… e^{C(h)}>0.788 e^{C(h)}` (certified `exp(0.0883/c_1)<250/197`). These improve the seed earlier report K=84 bounds `0.268`/`0.4861 e^{C(h)}` and `0.092`/`0.7806 e^{C(h)}` in the same `(P_hol)` branch. The separate `(R_hol)` free-trace branch (earlier report: `Ω_crit(0.21)=9.509613594`, `s_C=0.568212869 e^{C(h)}`) is unchanged and remains stronger when its hypotheses hold; the two branches must not be mixed.
5. **Consumer statements (`PROVED-CONDITIONAL`/`OPEN`).** For Smith `E`, the only positive route is unchanged: `(B°)` at a pinned box `T_0` gives `D(2T_0)≤Φ(1/8192)=2.30149097×10^{-4}<2/137=0.014598540146`; along tuning it requires `t_1/t_0≥14.32547591` (or `≥18.61909135` for the 548-ratio), trajectory match `M2`, and admissible boxes. C03 supplies only the conditional witness exclusion above and proves no `(B_tun)`/`E` sufficiency. For `(H2)` (mass-gap routeI), C03 has **no edge and no constant**; `(H2)_diag`, `BP_loc`, SDPI, fibre margin remain `OPEN`. For the mass gap, C03 gives only the reduced-model upper bound/necessary-gap contradiction; no lower bound or continuum mass-gap theorem is obtained, and the actual target remains `OPEN`.
6. **Scope corrections (`PROVED` errata/overclaim guard).** Twelve seed/public overclaim risks are corrected in §4, including stale `K=84/210 NUMERICAL` wording, mixing K=238 `a=6/5` with the all-β `0.0883` threshold, treating `β_eff≥0.255` as deciding `(B_tun)`/`E`, quoting the doubled-chart `2√3π` as physical oscillation, and using the constrained `1027/1028` boundary as a Wilson phase-transition statement.

---

## 1. Opening exploited → result → ledger change

**Opening (seed artifacts).** earlier report proved the local-chart min-max theorem, K=84 exact rational Ritz certificate, extension non-uniqueness, lift obstruction, chart-gluing facts, and the 9.010852 gap constant. earlier report produced certified cluster brackets for the K=210 even and K=238 full (even+odd O28) trial spaces at `a=6/5`, reporting `B_238/δ=684.827802` and `Ω_allow>6.528`, plus the earlier report erratum. earlier report produced the K=210 even `a=1` exact all-β certificate `B/δ=680.315562`, `Ω_allow>6.5225`, and `β≥883/10000`. earlier report/earlier report supplied the K=84 consumer bridge, escape-window method, `Φ`/box-ratio constants, and an abstract independence countermodel. earlier report supplied the exact constrained `1027/1028` boundary and the earlier report tower erratum.

**Result (this slot).** We independently re-read the exact rational certificate tables and produced:
1. a pure-stdlib exact re-certification (`checks.py`, 30 PASS / 0 FAIL) of the seed Ω allowances and all new consumer constants, using exact rational Taylor/fixed-point bounds, exact cube-root ceilings, a Machin π bracket, and exact comparisons (no floating point enters any certified inequality);
2. sharpened reduced-model thresholds from the stronger seed tables (K=238 `a=6/5` and K=210 `a=1`), with exact rational certificates at the rational witnesses `β=51/200`, `β=883/10000`, `β=19/125`, `β=31/50`;
3. consumer-ready theorem statements for `(B°)`, `(B_tun)`, `E`, `(H2)`, and the mass gap with every missing hypothesis named and every actual-Wilson claim labelled `OPEN`;
4. a line-locked scope/overclaim audit with twelve explicit corrections/errata.

**Ledger change.**
- **C03-L8**: from seeded `OPEN` to **answered at the consumer-statement level**: exact constants and implication table delivered; actual Wilson targets remain `OPEN` (the ledger item's close criterion permits an explicit obstruction/conditional bridge).
- **C03-L4**: from seeded `OPEN` to **scope-decided / conditional escape-window only**: no rigorous control of `(B_tun)` or `E` by the toron threshold exists; only the conditional exclusion of witnesses in `β_eff≥51/200` under `(P)+(P_hol)+(SCAL)` (or `β_eff≥0.21` under `(R_hol)`) is proved.
- **C03-L7**: from seeded `OPEN` to **scope verdict**: the exact `1027/1028` boundary is `PROVED` only in the restricted-flat constrained pure-link class and has no Wilson implication; the invalid earlier report independent-layer tower cannot be used.

---

## 2. Definitions and named hypotheses

Let `δ := e^{1/8192}-1 = 1.2207776338377108×10^{-4}`, `a_* := log(1/δ)=9.010852311502157…`, and `c_1 := 11/(3π²)=0.3715110067…` (certified in `checks.py` as `c_1>0.371510` from a Machin bracket `3.141592<π<3.141593`).

- **Dimensionless principal-box Hamiltonian.** On the constant-holonomy chart with `β=β_eff(s)`, in `\widehat H=sH` units,
  \[
  \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\qquad W(V)=\sum_{1\le i<j\le3}|v_i\times v_j|^2,
  \]
  acting on SO(3)-invariant functions of `V∈R^{3×3}`. `\widehat H_{\rm cl}(\beta)\cong\beta^{-1/3}\widehat H_{\rm cl}(1)` under `V=β^{-1/3}X`, with trial parameter `a(β)=β^{2/3}a_0`.
- **`(P_hol)`**: on the constant-holonomy sector, `\widehat H_s=\widehat H_{\rm cl}(\beta)+U` with `U` bounded measurable SO(3)-invariant, oscillation `Ω:=sup U-inf U` measured in `\widehat H_s` units (if `U` is given in physical units, divide by `s` before comparing with Ω). The transfer of actual Wilson to this sector is **not proved** (`OPEN`).
- **`(P)`**: principal spectral convergence of finite-`N` transfer spectra to the renormalized principal-box Hamiltonian (earlier report/earlier report); `OPEN` for actual 4D Wilson.
- **`(SCAL)`**: exact principal scaling `β_eff(s)=c_1(C(h)-\log s)`; the seed reports use this up to `o(1)`. Under the weaker asymptotic form, all escape bounds hold with `(factor-o(1))e^{C(h)}` in the limit, so no witness sequence can have `s/e^{C(h)}` bounded below the stated factor.
- **`(R_hol)`**: the alternative earlier report holonomy-sector lower bound by free holonomy quantum mechanics `H_s=-xΔ_M+U_s` with `x=1/(4β_eff)`; it is a separate named hypothesis, not a consequence of `(P_hol)`.

The certification code is `the working archive report/checks.py`; its log is `checks.log`. It reads `k210_cert.json` (sha256 `e6fa24eb…`) and `the working archive report/cert210.json` (sha256 `50b3e098…`) read-only.

---

## 3. Consumer-ready theorem statements

### Theorem 1 - Constant-mode trace bound (`PROVED` in the reduced model)

Let `U` be bounded, SO(3)-invariant with oscillation `Ω` and let `P_K` be any `K`-dimensional trial space with certified eigenvalue upper bounds `λ_j` (`j=0,…,K-1`) for `\widehat H_{\rm cl}(β)`. Then
\[
\widehat E_j-\widehat E_0\le \lambda_j+\Omega\quad(1\le j<K),\qquad
\theta(\beta):=\sum_{j\ge1}e^{-(\widehat E_j-\widehat E_0)}
\ge e^{-\Omega}B_K(\beta),\qquad
B_K(\beta)=\sum_{j=1}^{K-1}e^{-\lambda_j(\beta)} .
\]
Consequently, if `e^{-Ω}B_K(β)>δ` then the `(B°)` trace criterion `θ≤δ` fails at that box; if `λ_1+Ω<a_*` then the necessary `(B°)` gap `\widehat E_1-\widehat E_0≥a_*` fails. Both conclusions are exact min-max theorems for the reduced local-chart model with added `U`.

**Certified evaluations** (all at `β=1` unless stated; exact values in `checks.log`):
- `K=238` (`a_0=6/5`, even 210 + odd 28): `B_{238}^{lb}/δ_{ub}=684.827802…>e^{6.528}=684.028784…`, hence `Ω_allow>6.528`.
- `K=210` (`a_0=1`, even): `B_{210}^{lb}/δ_{ub}=680.315562…>e^{6.5225}=680.276953…`, hence `Ω_allow>6.5225` (with `X=10001/10000`; minimal `X=1` gives `680.711501`).
- `K=210` (`a_0=6/5`, even): `B_{210}^{lb}/δ_{ub}=671.583488…>e^{6.509}=671.154926…`.
- At `β=51/200=0.255`, `X=1577/1000`: K=238 ratio `29.237368>e^{3.375}=29.224284`; K=210 (`a=1`) ratio `29.372853`.
- At `β=883/10000=0.0883`, `X=22457/10000`: K=210 (`a=1`) ratio `1.002394>1`; K=238 (`a=6/5`) ratio `0.996447<1` (not certified there - see §4).

### Theorem 2 - Reduced-model thresholds (`PROVED` certified computation)

For every bounded SO(3)-invariant `U` of oscillation `Ω` (dimensionless `\widehat H` units) in the local-chart constant-mode model:
\[
\begin{array}{lll}
\Omega=0, & \beta\ge 883/10000=0.0883 & \Longrightarrow\ (B^\circ)\text{ fails};\\
\Omega\le \Omega_{nz}=3.3749039418\ (\le3.375), & \beta\ge 51/200=0.255 & \Longrightarrow\ (B^\circ)\text{ fails};\\
\Omega=0, & \beta\ge 19/125=0.152 & \Longrightarrow\ \widehat E_1-\widehat E_0<a_*;\\
\Omega\le\Omega_{nz}, & \beta\ge 31/50=0.62 & \Longrightarrow\ \widehat E_1-\widehat E_0<a_*.
\end{array}
\]
At `β=1` the gap forms are `λ_1+3.375=8.180153` (K=238) and `8.179967` (K=210 `a=1`), both `<9.010852<a_*`; allowance `a_*-λ_1>4.205699` (K=238) or `>4.205885` (K=210 `a=1`). The one-loop values `Ω_1l=2.066494150941` and `Ω_nz=√3π-Ω_1l=3.374903941761` are strictly below both allowances, so `U_1l` and the minimal commuting-agreeing `V_nz` extension are excluded at `β=1` and throughout the stated β ranges.

### Theorem 3 - Conditional actual-box escape window (`PROVED-CONDITIONAL`)

Assume `(P)`, `(P_hol)`, and `(SCAL)` at a principal box `s`, and assume the reduced-model failure hypothesis applies on the relevant `β_eff` region with dimensionless oscillation bound `Ω_eff(s)≤Ω_nz`.
- Then every `(B_tun)` witness box must satisfy
  \[
  \beta_{\rm eff}(s)<\frac{51}{200}=0.255,\qquad
  s>\exp\!\Big(C(h)-\frac{0.255}{c_1}\Big)=0.503391\ldots e^{C(h)}>\frac12 e^{C(h)}.
  \]
- If `Ω_eff(s)=0`, then every witness must satisfy
  \[
  \beta_{\rm eff}(s)<\frac{883}{10000}=0.0883,\qquad
  s>\exp\!\Big(C(h)-\frac{0.0883}{c_1}\Big)=0.788456\ldots e^{C(h)}>0.788\,e^{C(h)}.
  \]
- At `β_eff≥31/50` (`Ω_eff≤Ω_nz`) the reduced gap form transfers conditionally to `\widehat E_1-\widehat E_0<a_*`; in particular at a pinned box with `β_eff=1` the necessary `(B°)` gap fails with margin `>0.83`.

**Hypothesis-branch warning.** Under the alternative `(R_hol)` of earlier report, the free-trace criterion gives `Ω_crit(β_eff)≥9.509613594` for all `β_eff≥0.21`, hence `s>s_C=0.568212869 e^{C(h)}` whenever `Ω<9.5096` on `(0,s_C]`. That is a stronger window (`0.21` vs `0.255`) under a different named hypothesis; neither branch may be quoted as an unconditional Wilson theorem or combined without checking that the same model satisfies both hypotheses.

### Theorem 4 - Consumer consequences for `E`, `(H2)`, and the mass gap

| Target | Consumer-ready statement | Label / missing hypotheses |
|---|---|---|
| **Smith `E`** | Positive path: `(B°)` at a pinned box `T_0` gives `D(2T_0)≤Φ(1/8192)=2.30149097×10^{-4}<2/137=0.014598540146` for every positive symmetric torus system. Along tuning, `(B°)` for all large boxes plus `t_1/t_0≥14.32547591` (`≥18.61909135` in the 548-ratio form), trajectory match `M2`, and admissible boxes imply the pinned Smith defect. C03 contributes only the conditional exclusion of `(B_tun)` witnesses in `β_eff≥51/200` (or `≥883/10000` for `Ω=0`); it proves neither `(B_tun)` nor `E`. | `PROVED-CONDITIONAL` on `(P)+(P_hol)+(SCAL)+M2+admissibility`; actual `E` `OPEN`. |
| **`(H2)` / mass-gap routeI** | **No C03 edge, no constant.** The toron Ritz/effective-potential results do not bound `(H2)_diag`, `BP_loc`, SDPI, fibre margin, or any Wall-II block-spin/RG quantity. The only exact H2-related statement in the seed set is the separate compression theorem (earlier report) and the constrained restricted-flat `1027/1028` separator; neither is a toron implication. | `OPEN` for actual Wilson; any claimed C03→`(H2)` arrow is a scope error. |
| **Mass gap** | The reduced-model gap form is an **upper** bound `\widehat E_1-\widehat E_0≤β^{-1/3}λ_1+Ω`; at `β_eff≥31/50` (`Ω≤Ω_nz`) it contradicts the necessary `(B°)` gap, hence constrains possible `(B_tun)` witnesses. It supplies **no** lower bound on `\widehat E_1-\widehat E_0`, no thermodynamic/continuum limit, and no actual 4D SU(2) Wilson mass-gap theorem. | `PROVED` reduced-model upper bound; actual continuum mass gap `OPEN` (Clay). |

**Consumer DAG update (non-editorial):** C03 adds only `BOX_FAIL_{Ω=0,Ω≤Ω_nz} → witness_exclusion` conditional edges to the Wall-I box-level branch; it adds **zero** edges to `(H2)_diag`/mass-gap routeI, the UV/OPE constructive-existence branches, or the actual mass gap. The positive `MAC` path `(B°)→D(2T_0)≤Φ(c)<2/137` is inherited unchanged from earlier report. This is consistent with the independent earlier report consumer DAG (B1) and does not replace it.

---

## 4. Overclaim / errata / scope-guard table

| # | Risk or inherited statement | Corrected consumer statement | Label / evidence |
|---:|---|---|---|
| 1 | "K=238/Ω_allow>6.528 proves actual-Wilson `(B°)`/`(B_tun)` fails." | Reduced local-chart constant-mode theorem with added `U`; actual Wilson requires `(P)+(P_hol)+` compact-quotient control and remains `OPEN`. | `PROVED` model / `OPEN` Wilson; earlier report §5, earlier report §5. |
| 2 | "K=238 gives all-β threshold `0.0883`." | False mixing: K=238 `a=6/5` ratio at `0.0883` is `0.996447<1`; the `0.0883` certificate belongs to K=210 `a=1` (earlier report; re-certified `1.002394`). K=238's certified halfline in our seed check is `0.255` for `Ω≤Ω_nz`, or `0.089` for `Ω=0`. | `PROVED` cert; `checks.log` lines 19,21. |
| 3 | "Ω_allow(238,1)>6.528 transfers to all β without recomputation." | Scaling transfers the same trial space/parameter (`a(β)=a_0β^{2/3}`) once a rational `X≥β^{-1/3}` is fixed; it does not imply the `Ω=0` threshold, and thresholds depend on the chosen basis/`a_0`. | `PROVED` scaling; earlier report §1.1; `checks.py`. |
| 4 | earlier report guard row "K=84/210 are `NUMERICAL`." | Stale/under-restrictive: K=84 `a=1` exact rational inertia (earlier report); K=210 `a=1` exact rational (earlier report); K=210/K=238 `a=6/5` exact rational clusters (earlier report). They remain local-chart certificates; compact transfer stays `PROOF SKETCH WITH GAPS`. | `PROVED` certified computation; seed logs. |
| 5 | "K=238 full invariant Ritz space." | Precise: 210 even `P(G)` monomials of `G`-degree≤4 plus 28 odd `det(V)P(G)` monomials of `G`-degree≤2; not all SO(3) invariants of unbounded degree. Valid 238-dim trial subspace; exact block spectrum. | `PROVED`; earlier report §0.1; 210+28=238. |
| 6 | Quoting `Ω<6.528` without units. | `Ω` must be the oscillation in `\widehat H_s=sH_s` dimensionless units; a physical-unit potential must be divided by `s` first. Otherwise the threshold is dimensionally meaningless. | `PROVED` theorem statement; §2. |
| 7 | Quoting `V_nz` oscillation `2√3π=10.882796`. | Chart artifact: on the fundamental period-π Weyl cell `Ω_nz=√3π-Ω_1l=3.374903941761…`; the doubled nonperiodic chart assigns `2√3π`. Every bounded SO(3)-invariant extension agreeing on the commuting torus has oscillation `≥Ω_nz`, attained by the folded row-norm extension; extensions are not unique. | `PROVED` arithmetic / `OPEN` noncommuting determinant; earlier report/earlier report guard. |
| 8 | "Compact-quotient transfer is proved for all `β≥0.21`." | Seed wording differs: earlier report's all-β rational certificate is explicitly local-chart and says cutoff tail at `β≥0.21` is inherited under the same `PROOF SKETCH WITH GAPS` status; earlier report keeps `[0.21,0.25)` as proof sketch. Consumer rule: quote local-chart thresholds only; compact-quotient analytic transfer is `PROOF SKETCH WITH GAPS` until an explicit theorem is supplied. | `PROOF SKETCH WITH GAPS`; earlier report §0.5/§3 vs earlier report §6 (discrepancy flagged for Chief/referee). |
| 9 | "The exact `1027/1028` transition proves a Wilson phase transition / moves `E` or `(H2)`." | Only the restricted-flat constrained pure-link class: `1027<q<1028`, `D(1027)>2/137>D(1028)`, cyclic `C_n` realization, `D=15\log(M/n)`. It uses commuting flat layers and abelian centers absent in actual Wilson; no Wilson implication. earlier report Theorem 3(6)'s independent-layer tower is invalid (corrected: single common layer; explicit `C_2` counterexample). | `PROVED` constrained class / `COUNTEREXAMPLE` to independent tower / `OPEN` Wilson; earlier report §1,§3. |
| 10 | "Reduced-model failure on `β_eff≥cutoff` proves `¬(B_tun)` or `¬E`." | No: earlier report Models E/F (abstract positive single-excitation families) have identical reduced-model failure for all `β_eff≥0.21` yet opposite `(B_tun)`/defect behavior. Only the conditional witness exclusion of Theorem 3 follows. | `COUNTEREXAMPLE` abstract class; earlier report §4. |
| 11 | "Noncommuting one-loop determinant is a function on `SU(2)^3/Ad`." | Noncommuting holonomies do not define a flat connection; lifts `h_1=(π/2)σ_3` and `h_1'=(π/2+2π)σ_3` give the same holonomy but curvature commutator ratio `5`. Any bounded SO(3)-invariant realized potential is still covered by the oscillation/min-max budget; whether it equals the actual noncommuting one-loop determinant is `OPEN`. | `PROVED` obstruction; `OPEN` identification; earlier report §2. |
| 12 | "Toron spectrum gives the mass gap." | The gap form is an upper bound/contradiction to a necessary `(B°)` gap, not a continuum mass-gap lower bound; no thermodynamic/continuum limit or 4D SU(2) Wilson theorem follows. | `OPEN` mass gap; Theorem 4. |
| 13 | Mixing `(R_hol)` and `(P_hol)` windows (`0.21` vs `0.255`). | `0.21`/`s_C=0.5682e^{C(h)}` is conditional on `(R_hol)` + `Ω<9.5096`; `0.255`/`0.5e^{C(h)}` is conditional on `(P)+(P_hol)+(SCAL)` + `Ω≤Ω_nz`. Quote the hypothesis with the constant; neither is actual Wilson. | `PROVED-CONDITIONAL` branches; earlier report Cor. 3-4 vs Theorem 3 here. |
| 14 | earlier report float reference `K=238: B/δ=677.3, Ω=6.518`. | Erratum confirmed: omits the odd O28 ground contribution `e^{-6.987485897}/δ=7.5637δ`; corrected ratio `684.827802`, `Ω=6.528` certified (float `6.52917`). earlier report's exact band bound already included it; only the printed float reference/Ω was wrong. | `ERRATUM`; earlier report §0.3; `checks.log` line 32. |

---

## 5. Certified constants summary (old seed → this slot)

| Quantity | Seed / prior bridge | This slot (`checks.log`) | Scope |
|---|---:|---:|---|
| `B_238^lb/δ_ub` at β=1 (`a=6/5`) | `684.827802`, `Ω>6.528` (earlier report) | `684.827802`, `>e^6.528` re-certified | reduced constant-mode |
| `B_210^lb/δ_ub` at β=1 (`a=1`) | `680.315562`, `Ω>6.5225` (earlier report) | `680.315562` (`X=10001/10000`); `680.711501` (`X=1`) | reduced constant-mode |
| `B_210^lb/δ_ub` at β=1 (`a=6/5`) | `671.583488`, `Ω>6.509` (earlier report) | `671.583488`, `>e^6.509` re-certified | reduced constant-mode |
| `β_*(Ω=0)` | `≥0.092` (K=84, earlier report); `≥0.0883` (K=210, earlier report) | `≥883/10000=0.0883`, ratio `1.002394` | reduced local chart |
| `β_*(Ω≤Ω_nz)` | `≥67/250=0.268` (K=84, earlier report) | `≥51/200=0.255` (K=238 ratio `29.237368>e^3.375`); K=210 `a=1` also `29.372853` | reduced local chart; `Ω≤3.375` |
| Gap at β=1 (`Ω≤Ω_nz`) | `s(E1-E0)≤8.208669`, allowance `>4.1771` (K=84) | `≤8.180153` (K=238), `≤8.179967` (K210 `a=1`); allowance `>4.205699` / `>4.205885` | reduced model |
| Gap failure threshold | not explicit in seed bridge | `β≥19/125=0.152` (`Ω=0`); `β≥31/50=0.62` (`Ω≤Ω_nz`) | reduced model |
| Escape window (`Ω≤Ω_nz`) | `β_eff<0.268`, `s>0.4861e^{C(h)}` (K=84) | `β_eff<51/200=0.255`, `s>0.503392e^{C(h)}>0.5e^{C(h)}` | `PROVED-CONDITIONAL` `(P)+(P_hol)+(SCAL)` |
| Escape window (`Ω=0`) | `β_eff<0.092`, `s>0.7806e^{C(h)}` (K=84) | `β_eff<883/10000=0.0883`, `s>0.788457e^{C(h)}>0.788e^{C(h)}` | `PROVED-CONDITIONAL` `(P)+(P_hol)+(SCAL)` |
| `(R_hol)` escape branch | `Ω_crit(0.21)=9.509613594`, `s_C=0.568212869e^{C(h)}` | unchanged, complementary branch | `PROVED-CONDITIONAL` `(P)+(R_hol)` |
| `Φ(1/8192)`, `t_1/t_0` | `2.30149097×10^{-4}`, `14.32547591`/`18.61909135` | inherited unchanged | `PROVED` positive-system algebra / along tuning conditional |
| `(H2)` constants | none from C03 | none added; no edge | `OPEN` actual Wilson |
| Mass-gap constant | none | none (only reduced-model upper bound) | `OPEN` actual Wilson |

**Sibling coordination (not consumed in the certificates above).** earlier report has filed (not yet a REPORT at this writing) two-sided K=238 brackets at `a=1` and `a=21/20` with `B/δ=692.7952`/`694.4438` and `Ω_allow≈6.5407`/`6.5431`, and a certified all-β bracket `[0.08815,0.08820]` at `a=21/20`; earlier report reports a pending K=420 two-sided certificate (`B/δ=696.136`, `Ω>6.5455`) with all-β optimization still in progress; earlier report builds the independent B1 consumer DAG. If the Chief accepts those sibling certificates, the K=238 constants in Tables §3-§5 should be upgraded by substitution without changing any scope label; this report deliberately certifies only the seed tables, so its constants are stable and independently reproducible. Sibling earlier report (control matrix) is complementary; this slot's unique deliverable is the exact rational consumer recertification plus the overclaim/errata table.

---

## 6. Reproducibility and final labels

Run from `the working archive report/`:
```sh
python3 checks.py > checks.log    # pure Python 3 stdlib, deterministic, ~2 s
```
`checks.log`: **30 PASS / 0 FAIL**. Sections: (i) seed certificate structure and sha256; (ii) exact δ bracket, `a_*` bracket, Machin π bracket, `c_1` bound; (iii) seed Ω ratios at β=1 and earlier report erratum arithmetic; (iv) exact witnesses at `β=51/200=0.255`, `β=883/10000=0.0883`, `β=89/1000`, and non-certification of K238 at `0.0883`; (v) gap-form constants and thresholds; (vi) escape-factor inequalities `exp(0.255/c_1)<2` and `exp(0.0883/c_1)<250/197`.

**Final label ledger.**
- `PROVED` (exact rational certified computation, reduced local-chart constant-mode model): seed K=238/K=210 trace ratios and Ω allowances; β≥51/200=0.255 failure for `Ω≤3.375` (K=238; K=210 `a=1` also); β≥883/10000 failure for `Ω=0` (K=210 `a=1`); gap upper bounds and allowances; gap thresholds `19/125` and `31/50`; exact escape-factor inequalities.
- `PROVED-CONDITIONAL`: Theorems 3-4 actual-box witness exclusion and gap transfer under `(P)+(P_hol)+(SCAL)`; consumer `E` path conditional on `(B°)`, `M2`, admissibility; `(R_hol)` branch inherited.
- `PROOF SKETCH WITH GAPS`: compact-quotient analytic transfer and boundary spectral identification; full compact periodicized toron Hamiltonian.
- `COUNTEREXAMPLE` / `ERRATUM`: earlier report independent-layer tower (constrained class); earlier report K=238 float reference; mixing K=238/K=210 thresholds; stale `K=84/210 NUMERICAL` guard row; doubled-chart `2√3π`; overclaims listed in §4.
- `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(H2)`/mass-gap routeI, compact transfer, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
