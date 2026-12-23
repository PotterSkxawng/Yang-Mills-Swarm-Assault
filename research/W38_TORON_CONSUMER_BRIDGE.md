# report - Consumer-chain bridge for the reduced toron obstruction: exact escape window, certified K=84 thresholds, and gap/trace transfer constants

**Slot:** report (Campaign C01, Bridge/Consumer 1) · **Wave:** report · **Date:** 2026-12-23
**Scope:** read-only consumption of prior earlier working reports/report results and of the report C01 certified K=84 Ritz data; all new work is confined to slot-local files.
**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. **No actual 4D SU(2) Wilson theorem is claimed; actual Wilson remains `OPEN`.**

---

## 0. Verdict at a glance

1. **New bridge theorem (`PROVED` conditional on the principal holonomy reduction `(P_hol)` and spectral convergence `(P)`).** At a principal box `s` with `β=β_eff(s)=c₁(C(h)−log s)`, the reduced constant-mode Hamiltonian plus any bounded `SO(3)`-invariant `U` with dimensionless oscillation `Ω=s(sup U−inf U)` satisfies, for the K=84 trial space and all `β>0`,
   \[
   s(E_1-E_0)\le \beta^{-1/3}\lambda_1(1)+\Omega,\qquad
   \theta(s)\ge e^{-\Omega}B_{84}(\beta),\qquad
   B_{84}(\beta)=\sum_{j=1}^{83}e^{-\beta^{-1/3}\lambda_j(1)}.
   \]
   With the campaign-certified K=84 envelope (`λ₁(1)<4.833765`, `B₈₄(1)/δ>574.88`), this yields exact rational certificates:
   - `Ω=0`: `(B°)` fails at every box with `β_eff≥23/250=0.092` (exact check `B₈₄(0.092)/δ≥1.035`).
   - `Ω≤Ω_nz:=√3π−Ω_1l=3.3749039418`: `(B°)` fails at every box with `β_eff≥67/250=0.268` (exact check `e^{−Ω}B₈₄(0.268)/δ≥1.0067`).
   - **Gap form:** at `β=1`, `s(E_1-E_0)≤8.208669< a_*=9.0108523` (margin `0.8022`), so even with the minimal `V_nz` extension the reduced model violates the necessary `(B°)` gap `sΔ≥a_*`; any bounded `U` with `Ω<4.1771` violates it at `β=1`.
2. **Escape-window theorem (quantifier bridge to `(B_tun)`).** Box-level failure is **not** `(B_tun)` failure. Under `(P)` and `(P_hol)` with `Ω≤3.374904`, any witness box for `(B_tun)` must have `β_eff(s)<0.268`, i.e. (for `c₁=11/(3π²)`)
   \[
   t_0=s> e^{C(h)}\,e^{-0.268/c_1}=0.4861\ldots\,e^{C(h)}
   \]
   (and `t₀>0.7806 e^{C(h)}` if `Ω=0`). Hence **C01's reduced-model failure for all `β≥0.21` (or `≥0.268`) cannot refute `(B_tun)`**; a uniform large-box/strong-coupling lemma is load-bearing. Conversely, Smith `E` together with `(P)`, `(P_hol)`, `Ω≤3.374904` forces the dyadic witness box `T₁=2048ℓ₀` to lie in the escape window (`β_eff(2048ℓ₀)<0.268`), otherwise `E⇒(B°)` (already proved at a dyadic box) contradicts the certified bound.
3. **Consumer transfer constants verified exactly.** `(B°)⇒(M°)` at `T₁=15T₀` (`u₀^{15/2}/32=1.94277e−4<1/4097`), `(B°)⇒x*` at `19T₀` (`2.50616e−5<3.48645e−5`), `(B°)⇒E` under `MAC(2)` at `20T₀` (`8u₀^{10}=0.009145<2/137`), and the exact scalar trace inequalities (`2x−3x²>1/4097` at `x=1/8192`) are re-certified in rational arithmetic. These are `PROVED` conditional on the cited prior consumer theorems; the reduced-model obstruction changes no actual-Wilson status.
4. **Chart gluing / extension audit (`PROVED` finite algebra and `NUMERICAL` Ewald).** `U_1l` is the adjoint one-loop potential, period-`π` in the eigenangle (period `1` in `d=α/π`); on the Weyl cell `d∈[0,1/2]³`, `V_nz=U_1l−2π|d|` has range `[−3.374903942,0]`. The doubled-chart value `2√3π=10.882796` is a chart artifact of non-periodic `2π|d|` (at `d=(1,1,1)`, the same holonomy as `d=0`, it assigns `−10.8828`). Two inequivalent bounded periodizations agree on the Weyl cell (fold `|v_i|→min(|v_i|,π−|v_i|)` vs clip at `π`) and differ at the boundary `|v_i|=π`; both have oscillation `3.374904`, which is the exact minimal oscillation over all bounded `SO(3)`-invariant extensions agreeing on commuting triples. No canonical extension is selected by the data.
5. **Red-team outcome.** The reduced-model K=84 calculation is a finite-dimensional theorem; its transfer to Wilson is conditional on `(P_hol)`/`(P)`/bounded `U`. The main bridge gap is **not** the Ritz algebra but the **uniform-in-scale** step (failure for all boxes vs one box), plus the nonperiodic 9D compactification and the unidentified noncommuting one-loop potential. Explicit abstract spectral countermodels show both `(B_tun)`-passing and `(B_tun)`-failing completions of the same reduced-window failure data (`COUNTEREXAMPLE`, abstract PSTS class only). Actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `(P)`, mass gap remain `OPEN`.

---

## 1. Setup, hypotheses, and exact reduction

Use the principal box of earlier working reports: spacing `a_N=1/N`, spatial lattice side `2Ns`, time extent `Ns`, physical box time `s`, tuned coupling `β_N→∞` with running parameter
\[
\beta_{\rm eff}(s)=c_1(C(h)-\log s)+o(1),\qquad c_1=\frac{11}{3\pi^2}=0.3715110067\ldots,
\]
so `β_eff` is the single continuum parameter. Write `δ=e^{1/8192}−1=1.2207776338377108×10^{−4}`, `a_*=log(1/δ)=9.010852311502157`, `(B°)`: `X=log(1+∑_{j≥1}e^{−sE_j})≤1/8192` iff `θ:=∑_{j≥1}e^{−s(E_j−E_0)}≤δ`.

**Hypotheses used (named, not hidden).**
- **(P)** spectral convergence of the finite-`N` transfer spectra to a self-adjoint renormalized principal-box Hamiltonian `H^(s)` (report; `OPEN` for actual 4D Wilson).
- **(P_hol)** on the constant-holonomy sector, in dimensionless units `\widehat H=sH`, the Hamiltonian is
  \[
  \widehat H_{\rm hol}=\widehat H_{\rm cl}(\beta)+U,\qquad
  \widehat H_{\rm cl}(\beta)=-\frac{1}{4\beta}\Delta_V+\beta W(V),\quad W(V)=\sum_{i<j}|v_i\times v_j|^2,
  \]
  acting on `SO(3)`-invariant functions, with `U` bounded measurable `SO(3)`-invariant and dimensionless oscillation `Ω:=sup U−inf U` (earlier working reports/008; transfer from Wilson is `PROOF SKETCH WITH GAPS`).
- **(K=84)** the trial family `P(G)e^{−a TrG}` with `G=VV^T`, all 84 monomials of total degree `≤3`, `a=1` at `β=1`; `λ_0≤…≤λ_83` generalized Ritz eigenvalues, `B_K=∑_{j=1}^{K−1}e^{−λ_j}`.

**Exact dilation scaling (`PROVED`, report/005).** `W(cV)=c⁴W(V)`, and `V=β^{−1/3}X` gives
\[
\widehat H_{\rm cl}(\beta)\cong \beta^{-1/3}\widehat H_{\rm cl}(1),\qquad
\lambda_j(\beta;a)=\beta^{-1/3}\lambda_j(1;a\beta^{-2/3}).
\]
Thus with `a(β)=β^{2/3}`, `λ_j(β)=β^{−1/3}λ_j(1)`; `B_K(β)` is increasing in `β`.

**Min-max transfer (`PROVED` operator algebra).** Let `U` be bounded and `S_K` a K-dimensional trial subspace. For `j<K`, Courant-Fischer gives `E_j(H_cl+U)≤λ_j+sup U`, while `E_0≥inf U` (if `H_cl+U` has ground energy at most trial Rayleigh quotient; generally `E_0≤λ_1+…`; for the standard report argument `H_cl≥0` and `inf U≤E_0` since `E_0≥inf U` always). Hence
\[
s(E_j-E_0)\le \beta^{-1/3}\lambda_j(1)+\Omega\quad(j=1,\ldots,K-1),
\]
\[
\theta(s)\ge e^{-\Omega}B_K(\beta),\qquad X>1/8192\text{ whenever }e^{-\Omega}B_K(\beta)>\delta.
\]
The same bound gives gap violation whenever `β^{−1/3}λ_1(1)+Ω<a_*`, since `X≤1/8192` implies `s(E_1−E_0)≥a_*` (if `sΔ<a_*` then `e^{−sΔ}>δ`, so `θ>δ`).

---

## 2. Certified K=84 envelope and exact threshold certificates

The campaign C01 computation (report exact rational Sylvester inertia, clusters `ok=True`; earlier working reports floating spectrum and exact rational log) certifies at `a=1, β=1`:
- `λ_1(1)<μ_1=4.833765` (sharper report `λ_1<4.833763798` in its own log);
- 17 certified clusters covering all 83 excited states, multiplicities sum 83, with upper bounds `μ_r∈[4.833765,15.159952]`, giving
  \[
  B_{84}(1)/\delta >574.876\quad(\text{our rational Taylor sum; report log: }574.883061),
  \]
  and `Ω_allow(84,1)=log(B₈₄(1)/δ)>6.35415>Ω_nz`.

Our self-contained `checks.py` embeds the 17 cluster bounds (from report) and proves with exact `Fraction` arithmetic:
- `δ_lb=1.22077763383771e−4<δ<δ_ub`, `a_*∈(9.010852,9.010853)`, `c₁∈(0.371510,0.371512)`;
- `B₈₄(1)/δ_ub>570` (conservative) and `Ω_allow(84,1)>6.354`;
- Ewald evaluation of `U_1l(½,½,½)=2.0664941509416…` and `Ω_nz=√3π−U_1l=3.374903941761…`.

Using `X≥β^{−1/3}` rational upper cube roots and exact alternating-exponential lower bounds:
| certificate | exact rational β threshold | certified ratio (lower bound vs required) |
|---|---:|---:|
| `Ω=0`, all `β≥β₀` | `23/250=0.092` | `B₈₄(β₀)/δ_ub=1.03547 >1` |
| `Ω≤3.374904`, all `β≥β_U` | `67/250=0.268` | `e^{−3.374904}B₈₄(β_U)/δ_ub=1.00671 >1` |
| gap at `β=1` | - | `μ₁+3.374904=8.208669<a_*` (margin `0.802183`; `Ω_gap=a_*−μ₁>4.1770`) |

The sharp full-spectrum roots from the 17 certified clusters (and independently the 84 floating eigenvalues) are `β_*(Ω=0)=0.0911281`, `β_*(Ω_nz)=0.2673296`; the rational thresholds `0.092` and `0.268` above are conservative exact certificates around them. Table of `B₈₄(β)/δ` (cluster / float agree to `10⁻⁴`): `β=0.1: 1.399`; `0.15: 5.451`; `0.2: 13.020`; `0.21: 14.985`; `0.25: 24.385`; `0.3: 39.584`; `0.5: 136.37`; `1: 574.88`.

**Label:** `PROVED` finite-model arithmetic given the campaign-certified K=84 clusters; `NUMERICAL` for the sharp roots/table (floating eigenvalues); independent re-certification of the 84×84 inertia itself was performed by earlier working reports, not repeated here.

---

## 3. Bridge theorem: box failure, escape window, and consumer implications

**Theorem 3.1 (Box-level transfer; `PROVED` conditional on `(P_hol)`).** Fix `s>0` and assume `(P_hol)` with bounded `SO(3)`-invariant `U`, `Ω=sup U−inf U`. Then:
(a) `θ(s)≥e^{−Ω}B₈₄(β_eff(s))`.
(b) If `β_eff(s)≥0.092` and `Ω=0`, then `(B°)` fails at `s`.
(c) If `β_eff(s)≥0.268` and `Ω≤3.374904` (in particular if `U` is any extension of `V_nz` with oscillation `≤3.374904`), then `(B°)` fails at `s`.
(d) At `β_eff(s)=1`, if `Ω<4.1770` then `s(E_1−E_0)<a_*`, hence `(B°)` fails; for `Ω≤3.374904` the margin is `0.8022`.

**Theorem 3.2 (Escape-window theorem; `PROVED-CONDITIONAL` on `(P_hol)+(P)`).** Assume `(P_hol)` at every box with the same bound `Ω≤3.374904`, and `(P)`. If `(B_tun)` holds, then there exists a witness box `s=t₀` with
\[
\beta_{\rm eff}(s)<0.268,\qquad
s> e^{C(h)}e^{-0.268/c_1}=0.48608\ldots\,e^{C(h)}
\]
(if `Ω=0`, `β_eff(s)<0.092` and `s>0.78064 e^{C(h)}`). Equivalently, under the principal tuning the only boxes not excluded by the reduced constant-mode bound lie in the **large-box escape window** `β_eff<0.268` (`s\gtrsim0.486 e^{C(h)}`). In particular, no collection of box failures restricted to `β_eff≥0.268` (including the whole `β_eff≥0.21` window of earlier working reports) can refute `(B_tun)`.

**Consumer chain to Smith `E` and mass-gap route (`PROVED-CONDITIONAL`).**
- `E⇒(B°)` at a dyadic box `T₁=2048ℓ₀` (report, via Smith Lemma 10.75) and `(B°)⇒E` at `T₁=20t₀` under `MAC`; `(B°)⇔(M°)` existentially with `t₀` ratio `15`.
- Combining with Theorem 3.2: if `(P_hol)+(P)` hold with `Ω≤3.374904`, then **`E` forces the dyadic witness box to satisfy `β_eff(2048ℓ₀)<0.268`**; if a proposed `ℓ₀` has `β_eff(2048ℓ₀)≥0.268`, then `E` is **refuted** under `(P_hol)+(P)+Ω≤3.374904` (because `E⇒(B°)` at that box contradicts Theorem 3.1(c)). This is a sharp conditional consumer test for `E`.
- Necessary gap/purity: `(B°)` implies `sE_1≥a_*=9.01085`, dominating the purity bound `G(1/450)=6.8002` (report). Theorem 3.1(d) violates this gap directly at `β=1`; hence the reduced model cannot satisfy the necessary purity/gap conditions either.

**Consumer chain to flux/twist (`PROVED-CONDITIONAL` form; sector constants `OPEN`).** For a centre sector `e∈Z₂³` with sector trial space `S_{K,e}` and sector oscillation `Ω_e`, the same min-max argument gives `θ_e(s)≥e^{−Ω_e}B_{K,e}^{exc}(β)`, replacing `θ_free^exc` in the sector oscillation-gap theorem (report). Thus the sector-resolved threshold is `Ω_e≥log(B_{K,e}^{exc}/δ)` and the twist-ratio necessary condition `r_k≥1−2δ=0.999755874` is unchanged. At `β=1`, the all-sector K=84 allowance `6.354` (and `4.177` for gap) is below the flux-gap requirement `9.01-10.11`, so **no Opening-4/5 flux/twist conclusion changes**; the remaining missing lemma is a sector projection of the 9D trial space (the constant-link model `W(V)` has no simple centre-parity decomposition).

**mass-gap routeI consumer (`OPEN` connection; no new arrow).** No unconditional implication exists between `(B°)`/`E` and `(H2)`/`BP_loc` (WILSON_IMPLICATIONS §0.3). Conditional arrows require `FB` (finite-box gap+trace) or `RB` (transfer-to-cube aspect bridge), both `OPEN`. C01's reduced-model failure is a statement about the zero-mode spectral trace at a box, not about `BP_loc` or the split inequality `(H2)`. The bridge statement is only: if a mass-gap routeI closure supplies `FB` at a box in the escape window (or uniformly at all boxes), Theorem 3.1 constrains it; until `FB`/`RB` are proved, mass-gap routeI receives **no** positive or negative implication from C01. Corresponding missing lemmas: uniform finite-box trace/gap (`FB`) and the aspect/resampling bridge (`RB`).

**Connections to C01-C25 (named consumers).**
- **C02** (fixed-box transfer spectrum/trace): Theorem 3.1 gives an exact lower bound `θ≥e^{−Ω}B₈₄(β)` at any `β=O(1)` box; a C02 upper bound `<δ` at `β∈[0.092,∞)` (or `[0.268,∞)` with `Ω≤3.3749`) is impossible in the reduced constant-mode sector; C02 must control nonconstant sectors and the crossover `β<0.268`.
- **C03** (principal-box limit `(P)`/`(CTL)_s`/`(FV-LIM)`): owns the uniform-in-`s` statement needed to upgrade Theorem 3.2 to `(B_tun)` failure; the escape window localizes the only admissible passing region to large `s` (`β_eff<0.268`), where a gapped continuum is expected to help.
- **C04** (flux/twist): needs the sector-resolved Ritz lemma; current all-sector bound changes no flux budget.
- **C05** (`B°`/tuned-box classification): the entropy/trace criterion is the exact target; our gap form gives a direct necessary violation at `β=1` (`8.2087<9.0109`).
- **C01** (own campaign): remaining items are the nonperiodic 9D compactification/cutoff, noncommuting one-loop determinant, and whether actual `V_eff` has oscillation inside `Ω_allow`; K=84 allowance `6.354` now exceeds both `Ω_nz=3.3749` and the harmonic local bound `√3π=5.4414`.
- **C06** (adaptive truncation): no interaction; the reduced model is finite-dimensional.
- **C10/C11/C12/C14** (mass-gap routeI coherence/fibre/SDPI/chaos): no direct arrow; any transfer needs a mass-gap routeI→spectral bridge (`FB`/`RB`) plus a common cutoff family.
- **C13/C15** (H2/compression/toron diagnostics): C15's gauge-invariant toron diagnostics can test sector-resolved bounds; C13 owns `BP_loc`/purity separations.

---

## 4. Chart gluing, `V_nz` extension, and noncommuting determinant status

- **Holonomy vs constant-link lifts.** `U_1l(α)=2π[Z_{α/π}(−½)−Z_0(−½)]` is the adjoint one-loop potential: period `π` in the `SU(2)` eigenangle `α` (period `1` in `d=α/π`) and even; on the Weyl cell `d∈[0,1/2]³` its maximum is `Ω_1l=2.066494151` at `(½,½,½)` and minimum `0` at `0`. The `n=0` transverse zero-point piece `2|α|=2π|d|` is **not** periodic; the single-valued remainder is `V_nz(d)=U_1l(d)−2π|d|`, with `V_nz(0)=0`, `V_nz(½,½,½)=Ω_1l−√3π=−3.374903942` and (using the `2π`-Lipschitz bound on `U_1l`) exact range `[−Ω_nz,0]`, `Ω_nz=3.374903942`.
- **Doubled chart is inadmissible.** On `d∈[−1,1]³`, `2|d|` assigns `2√3π=10.882796` at `d=(1,1,1)` while `U_1l(1,1,1)=U_1l(0)=0`; `d=(1,1,1)` is the same adjoint holonomy as `0`, so `10.8828` is a chart artifact. The period-`π` Weyl cell is the correct fundamental domain for oscillation statements (`√3π=5.441398` harmonic local bound, `Ω_nz=3.374904`).
- **Minimal `SO(3)`-invariant extension lemma (`PROVED`).** Let `U` be bounded `SO(3)`-invariant on the 9D constant-mode space and agree with `V_nz` on commuting triples `V=α e^T` with `α_i∈[0,π/2]`. Since `V=α e^T` is `SO(3)`-equivariant (conjugation rotates `e`), `U` must take both extrema `0` and `−Ω_nz` there, so `osc(U)≥Ω_nz`. Conversely, on the chart `|v_i|≤π`, `\widetilde V_{nz}(V)=V_nz(d(V))` with `d_i(V)=π^{−1}min(|v_i|,π−|v_i|)` is continuous, `SO(3)`-invariant (depends only on `G_{ii}=|v_i|²`), even, agrees on the Weyl cell, and achieves both extrema, so `osc(\widetilde V_{nz})=Ω_nz`. The alternative clip `d_i(V)=min(|v_i|,π)/(2π)` has the same range/oscillation but differs at `|v_i|=π` (`V_nz(0)=0` vs `V_nz(½)=−Ω_nz`), because `V_nz` is not periodic. Hence the data determine the **minimal oscillation** uniquely, not the extension.
- **Noncommuting one-loop determinant (`OPEN`).** The actual Gaussian determinant of nonzero spatial momenta on the 9D noncommuting constant-link space is not evaluated. `V_nz` is its commuting restriction minus the periodic `n=0` piece; it must not be added to the full `U_1l` (double counting `2|α|`). All transfer statements using `Ω≤3.374904` hold for **any** bounded invariant extension of that oscillation; a genuine noncommuting determinant could have larger oscillation, in which case only the generic allowance `log(B₈₄(β)/δ)` (`>6.354` at `β=1`) applies.

---

## 5. Red-team audit and countermodels

1. **Quantifier separation (`COUNTEREXAMPLE`, abstract positive trace-class spectral family).** Let `s_0<s_1` and `0<ε<a_*`. Define a one-excitation transfer family by `X(s)=log(1+e^{−σ(s)})` with continuous `σ(s)`.
   - Family A: `σ(s)=a_*−ε` for `s≤s_0`, increasing to `a_*+ε` for `s≥s_1`. Then the reduced window `β_eff(s)≥0.268` (all `s≤s_0`) fails `(B°)`, yet `(B_tun)` holds (any `t₀≥s_1`). This shows C01 box failure in the window does **not** refute `(B_tun)`.
   - Family B: `σ(s)=a_*+ε` for `s≤s_0`, decreasing to `a_*−ε` for `s≥s_1`. Then the window passes, yet `(B_tun)` fails. This shows even a box-level pass in the window does not prove `(B_tun)`.
   Both are positive transfer spectra but not Wilson/reflection-positive PSTS; they are a logical separation for the bridge chain, not a counterexample to SU(2).
2. **Do not overread K=84.** The cluster bounds have `10⁻⁶` rounding; our exact bound `574.876` is slightly below the campaign `574.883`, with no inequality weakened (`0.01%`). The K=84 basis certifies the *reduced* model at `a=1`; it is not an actual-Wilson bound.
3. **Oscillation hypothesis.** Theorem 3.1 assumes `U` bounded measurable on the full `SO(3)` quotient and `(P_hol)`. Singular stratum potentials, unbounded `U`, coupling to flux/torelon sectors, and the compact-domain cutoff for the nonperiodic 9D model are not covered (`PROOF SKETCH WITH GAPS` in inherited earlier working reports work).
4. **No mislabeled transfer.** `(P)` is `OPEN` for actual Wilson; the dyadic `E⇒(B°)` theorem is proved but passes through the fixed dyadic box, not through a box in the C01 failure window automatically. The statement `E` forces `β_eff(2048ℓ₀)<0.268` is conditional on `(P_hol)+(P)` and `Ω≤3.374904`.
5. **Constants cross-check.** `δ=1.22077763383771e−4`, `a_*=9.0108523115`, `Ω_1l=2.0664941509`, `V_nz osc=3.3749039418`, `√3π=5.441398093`, `u₀=32/63`, `15/19/20` ratio checks all pass exact/rational or Ewald numerical cross-checks in `checks.log`.

---

## 6. Missing lemmas and owners (consumer-facing)

| ID | Missing lemma | Why load-bearing | Consumer / owner |
|---|---|---|---|
| L1 | Uniform-in-`s` (or large-box `β_eff<0.268`) spectral lower bound for actual Wilson principal-box transfer, or a gapped large-`s` continuum trace bound | Upgrades Theorem 3.2 to a `(B_tun)` decision; C01 only excludes `β_eff≥0.268` | C03/C05/C02 |
| L2 | `(P_hol)` derivation for actual Wilson constant modes with bounded `SO(3)`-invariant `U`; 9D nonperiodic compactification/cutoff | All box-level transfer is conditional on this | C01/C03 |
| L3 | Evaluation/bound of the noncommuting one-loop determinant and its oscillation on rank≥2 `V` | Needed to replace arbitrary bounded `U` by actual `V_eff` and decide if `Ω` exceeds `Ω_allow` | C01 |
| L4 | Sector-resolved Ritz/trial projection for `Z₂³` centre sectors | Needed to turn all-sector Ritz allowance into flux/twist budgets | C04/C01 |
| L5 | mass-gap routeI→spectral bridges `FB` (finite-box gap+trace) and `RB` (cube-resampling/aspect bridge); `(H2)+BP_loc` closure | Only way C01 spectral bounds constrain mass-gap routeI | C13/C12/C18 |
| L6 | `MAC`/common-tuning bridge for `(B°)→E` and dyadic-box tuning relation | Needed for unconditional `E` consumer; currently `PROVED-CONDITIONAL` on `MAC` | C03/Wall bridges |
| L7 | Actual-Wilson existence/continuum `(P)` and mass gap | Required for `(B_tun)`/`E` and for the large-box escape window | C03/C05 |

---

## 7. Files and reproducibility

All files in the slot directory:
- `checks.py` - self-contained pure-stdlib deterministic certificate (exact rational δ/a_*/c₁ brackets, K=84 cluster B₈₄ lower bounds, exact all-β `0.092`/`0.268` checks, gap check, Ewald `U_1l`/`V_nz` numeric check, escape window intervals, consumer ratios); run `python3 checks.py > checks.log` (`SUMMARY: ALL BRIDGE CHECKS PASS`).
- `bridge_compute.py` → `bridge_compute.log` - read-only consumption of campaign report cluster pickle, report floating spectrum, report log, producing the sharp roots/table (`β_*(0)=0.0911281`, `β_*(Ω_nz)=0.2673296`).
- `explore.py`, `calc_cluster.py`, `peek_pkl.py`, `peek_certs.py`, `ewald_test.py` - exploratory logs/prototypes retained for audit.

**Final labels.** `PROVED`: dilation scaling, min-max trace/gap bounds, minimal-oscillation extension lemma, chart/admissibility algebra, exact rational bridge constants given embedded K=84 cluster bounds, Ewald value (numerical evaluation of an exact rapidly convergent identity). `PROVED-CONDITIONAL`: Theorems 3.1-3.2 and all transfers to `(B°)`, `(B_tun)`, `E`, flux/twist and mass-gap routeI on the named hypotheses `(P_hol)`, `(P)`, `U` bounded invariant, and cited prior consumer theorems. `NUMERICAL`: K=84 floating roots/table, Ewald evaluation, `U_1l` values. `COUNTEREXAMPLE`: Family A/B abstract positive spectral families separating box-level reduced-window failure/pass from `(B_tun)`. `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, `(P)`, nonperturbative `V_eff`, noncommuting one-loop determinant, uniform large-box obstruction, mass-gap routeI bridges.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
