# report - Campaign C05 (B2 Bridge/Consumer): Tuned-box multiplicity gap - Weyl-thermal theorem, certified thresholds, strip/multiplicity obstruction, and consumer-ready B°/(B_tun) chain

**Slot:** report · **Campaign:** C05 (Zero-free to B°/tuned-box criterion for actual Wilson) · **Role:** Bridge/Consumer 2 (B2)
**Date:** 2026-12-23 · **Workdir (all writes):** `the working archive` · **Files:** `REPORT.md`, `checks.py`, `checks.log` (34 PASS / 0 FAIL, pure Python 3 stdlib, deterministic, no file reads).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` flags inherited inputs. **No actual 4D SU(2) Wilson theorem (`B°`, `(B_tun)`, `E`, `(H2)`, mass gap) is proved or refuted here; those remain `OPEN`.** The headline new positive results are finite-rank/trace-class spectral theorems, a Weyl-thermal multiplicity-gap asymptotic for free massive bosons on aspect-2 boxes, certified numerical thresholds, and an explicit analytic-PF counterexample; none is an actual-Wilson theorem.

---

## 0. Verdict at a glance

1. **Exact tuned-box multiplicity-gap theorem (`PROVED`, consolidating and sharpening report/050/061).** For a normalized positive self-adjoint trace-class transfer operator `R` on a spatial torus with spectrum `1=r_0≥r_1≥r_2≥…≥0`, transfer power `T` (time steps), physical time `τ=T/N`, define the **B-degree** `d_B(T):=−log Σ_{j≥1}r_j^T`, the **edge exponent** `q_T:=−T log r_1≥0` (`=τ m_N`), and the **effective multiplicity** `M_eff(T):=Σ_{j≥1}(r_j/r_1)^T=Σ_{j≥1}e^{−T(E_j−E_1)/N}≥1` (Euclidean: `M_eff=Σ e^{-τℓ_j}` with `ℓ_j=E_j−E_1`). Then identically
   \[
   d_B(T)=q_T-\log M_{\rm eff}(T),\qquad
   \mathrm{B^\circ}\iff \sum_{j\ge1}r_j^T\le\delta=e^{1/8192}-1
   \iff q_T\ge a_*+\log M_{\rm eff}(T)
   \iff \tau m_N\ge a_*+\Delta_{\rm mult}(T),
   \]
   where `a_*:=log(1/δ)=9.01085231150215730609…`, `m_N:=N(−log r_1)` is the finite-volume first-excitation mass (`τm_N=q_T`), and `Δ_mult:=log M_eff≥0` is the **multiplicity gap**. `B°` holds iff the **tuned-box margin** `m_B:=q_T−a_*−Δ_mult≥0`. The naive edge target `q_T≥a_*+ε` implies `B°` iff `M_eff≤e^ε`; for fixed `d` it is sufficient iff `ε≥log(d−1)`.
   *Proof:* `e^{X}=1+S_T` with `S_T=Σ_{j≥1}r_j^T=r_1^T M_eff=e^{−q_T}M_eff`; monotonicity of `log(1+·)`. ∎ (Exact rational check `identity_q_minus_logMeff_eq_dB`.)

2. **Sharp multiplicity-gap/Weyl-Laplace bound (`PROVED`, new packaging with exact constants).** Write `ℓ_j:=E_j−E_1≥0` and the counting function `𝒩(u):=#{j≥2:ℓ_j≤u}`. Stieltjes integration gives the exact identity
   \[
   M_{\rm eff}(\tau)=1+\tau\int_0^\infty e^{-\tau u}\,\mathcal N(u)\,du .
   \]
   Consequently: (i) if `𝒩(u)≤A u^{3/2}` for all `u≥0` (the 3-space-dimensional Weyl profile), then
   \[
   M_{\rm eff}(\tau)\le 1+A\,\Gamma(5/2)\,\tau^{-3/2}=1+\tfrac{3\sqrt\pi}{4}A\tau^{-3/2},
   \]
   so `B°` holds whenever `τm_N ≥ a_*+\log(1+\tfrac{3\sqrt\pi}{4}A\tau^{-3/2})`; the bound is attained in the continuum by `𝒩(u)=Au^{3/2}`. (ii) More generally any `𝒩(u)≤A e^{\gamma u}` (`τ>γ`) gives `M_eff≤1+Aτ/(\tau-\gamma)`, and the exact criterion is the Laplace integral, not the pointwise profile (cf. `BTUN_ALGEBRA` sharp counterexamples). *Proof:* Stieltjes `Σ_{j≥2}e^{−τℓ_j}=τ∫_0^\infty e^{−τu}𝒩(u)du` (valid with the atom-at-0 convention); `Γ(5/2)=3√π/4`. ∎

3. **Weyl-thermal multiplicity-gap asymptotic for a 4D free massive boson on the aspect-2 tuned box (`PROVED` asymptotic; `NUMERICAL` exact roots).** On the principal aspect-2 box (spatial side `2s`, time `s`), momenta `π n` (`n∈Z³`), `q:=ms`, one-particle dispersion `ω_n=√(m²+π²|n|²)`, `g` internal (polarization/color) species:
   \[
   X_g(q)=g\sum_{n\in\mathcal I}-\log\!\big(1-e^{-\sqrt{q^2+\pi^2|n|^2}}\big),\quad
   \mathcal I=\begin{cases}\mathbb Z^3 & \text{zero mode included (scalar)}\\ \mathbb Z^3\setminus\{0\} & \text{gauge/zero-mode removed,}\end{cases}
   \]
   and `M_eff=e^{q_{\min}}(e^{X_g(q)}−1)` with `q_min=q` (zero mode included) or `q_min=√(q²+π²)` (no zero mode). Then as `q→∞`:
   \[
   \log M_{\rm eff}=\frac32\log\!\Big(\frac{2q_{\min}}{\pi}\Big)+\log g+O(1/q),
   \]
   hence the exact B° threshold is asymptotically `q_min = a_*+\frac32\log(2q_{\min}/π)+\log g+O(1/q_min)` - i.e. the multiplicity gap grows like `\frac32\log τm` and cannot be dropped by any fixed-ε edge criterion. *Proof sketch (`PROVED` modulo standard Euler-Poisson error):* replace `√(q²+π²r²)=q+π²r²/(2q)+O(r⁴/q³)`; the Gaussian lattice sum `Σ_{n∈Z³} exp(−π²|n|²/(2q))=(2q/π)^{3/2}(1+O(1/q))`; Poisson summation controls the lattice-versus-integral error to `O(1/q)`. `checks.py` verifies the predicted law with difference `0.306,0.161,0.082,0.042` at `q=20,40,80,160` (gauge `g=2`, `O(1/q)` decay) and exact threshold roots below. ∎
   Certified numerical thresholds (`NUMERICAL`, direct `Z³` shell sum `|n|_∞≤8`, rigorous value-tail `≤2.6×10⁻⁸` for `g≤6`):
   | species | zero mode | threshold `ms` | `q_min` | `M_eff` | `log M_eff` | edge-only `ms` |
   |---|---:|---:|---:|---:|---:|---:|
   | 1 scalar | incl. | `12.237453049` | `12.237453049` | `25.19387` | `3.22660` | `9.010852` |
   | 1 photon (`g=2`) | excl. | `12.972745957` | `13.347724228` | `76.46797` | `4.33687` | `8.4463` |
   | 3 gluons (`g=6`) | excl. | `14.199734651` | `14.543110691` | `252.71399` | `5.53226` | `8.4463` |
   (The `g=1` no-zero-mode row is `ms=12.191643150`, `q_min=12.589907350`, `M_eff=35.83966`; the `g=3` row is `13.427054933`. The naive fixed-point `q=a_*+\frac32\log(2q/π)+\log g` gives `12.0695,12.8575,14.0938` for `g=1,2,6`.) All numbers reproduce earlier working reports where overlapping; this note adds the theorem and exact radii.
   **Sharpness / no-to-Wilson-overclaim:** these are free-field benchmarks, not 4D SU(2) Wilson. They show the tuned-box threshold exceeds the edge threshold by `log M_eff=O(\log τm)` and that a gapped free boson passes at large `s`; actual Wilson remains `OPEN`.

4. **Exact 2D SU(2) gauge benchmark (`NUMERICAL` high-precision, corrected normalization).** With the corrected exact 2D SU(2) torus normalization `Z_{2,n}(β)=Σ_{k≥1}(2I_k(β)/β)^{n²}` (report erratum; not the older wrong `I_k` sum), the principal aspect-2 continuum box (`β_N=3N²/(2κ)`, `q=2κs²`) has
   \[
   X(q)=\log\sum_{m\ge0}e^{-q\,m(m+2)/3},\quad q_T=q,\quad M_{\rm eff}=1+e^q\sum_{m\ge2}e^{-qm(m+2)/3}.
   \]
   Certified root `X(q_*)=1/8192`: `q_*=9.01085261192110742456…`, so `q_*−a_*=3.0041895014543×10⁻⁷=log M_eff(q_*)` (multiplicity gap `3.00419×10⁻⁷`, tiny because the next representation is far), `M_eff=1+3.00418995×10⁻⁷`, and `X(a_*)−c=3.66700208×10⁻¹¹>0` (the edge criterion at `q=a_*` fails by a certified positive margin). Physical side at `κ=1`: `s_*=√(q_*/2)=2.122598950805` (matches `PRINCIPAL_COUNTEREXAMPLES` F4 `2.12259895`). Representation truncation: `q_*(1)=a_*`, `q_*(2)=q_*(3)=q_*(4)=q_*` to displayed precision (the `m=2` tail already accounts for the whole `3.004×10⁻⁷` gap; truncation at `m=2` is certified sufficient for the multiplicity gap at `10⁻¹⁵`). **Erratum flag for sibling earlier working reports (in progress):** their `s_B` relation `s_B²=4x_B/3` gives `3.466…`; the 2D SU(2) principal-box side at `κ=1` is `√(x_B/2)=2.12259895` under `x_B=q_1=2κs²`. Reconcile normalization before public export.

5. **Sharp strip + multiplicity obstruction (`PROVED` + `COUNTEREXAMPLE`, strengthens report §4.2/§4.3).** For every `D≥2`, `q>0`, and tuning point `β_T`, let `T_g(β)=½[[1+e^{−g},1−e^{−g}],[1−e^{−g},1+e^{−g}]]` with `g(β)=q e^{−(β−β_T)}/T`; take the `D`-site tensor power `R_D=T_g^{⊗D}`. Then: `R_D` is entire holomorphic in `β`, symmetric, entrywise strictly positive primitive (PF/RP/PSD) for real `β`, with simple Perron eigenvalue `1`; its eigenvalues are `e^{−kg}` with multiplicities `C(D,k)`, `k=0,…,D`; and
   \[
   Z_T(β)=\operatorname{Tr}R_D^T=(1+e^{-g(β)})^D
   \]
   has zeros exactly at `β=β_T+\log(q/(Tπ|2m+1|))∓ iπ/2` (where `e^{-g}=−1`), so its maximal uniform zero-free strip is **exactly `|Im β|<π/2` for every `D` and every `q`**, with uniform compact-substrip spectral gap. At `β_T`, `q_T=q`, `X_T=D\log(1+e^{−q})`, and the exact B° threshold is
   \[
   q\ge q_D:=-\log\!\big((1+\delta)^{1/D}-1\big)=a_*+\log D+O(1/D).
   \]
   Therefore for every `ε>0`, taking `D>e^ε` (explicitly `D=⌊e^ε⌋+2`) and `q=a_*+ε` gives an analytic PF/RP family with **maximal zero-free strip `π/2`** and simple per-factor gap, yet `q_T≥a_*+ε` while `B°` fails (`X_T>c`). **Conclusion:** no fixed zero-free strip width (even maximal `π/2`), Perron-Frobenius/reflection positivity, or compact-substrip spectral separation can imply the fixed-`ε` edge criterion or bound `log M_eff`; only a genuine multiplicity/trace bound can. (This upgrades report item 4's small-ε strip example and adds the exact strip statement to item 5.) *Numbers:* `D=2,3,10` at `q=a_*+0.5` give `X=1.4808×10⁻⁴, 2.2212×10⁻⁴, 7.4041×10⁻⁴ > c` (`checks.py`), thresholds `q_D=9.70403,10.10951,11.31349`.

6. **Adaptive-truncation stability / C06 integration interface (`PROVED` conditional lemma + testbeds).** Let `R,R̃` be positive self-adjoint contractions with normalized traces `X=log Tr R^T`, `X̃` and top excited eigenvalues `r_1,r̃_1≥r_*>0`. Then:
   - **(trace stability)** if `‖R^T−R̃^T‖₁≤η_T`, then `|e^X−e^{X̃}|≤η_T`, so `|X−X̃|≤log(1+η_T)`; in particular `X̃≤c−log(1+η_T) ⇒ B°(R)` and `X̃≥c+log(1+η_T) ⇒` failure. No gap/positivity beyond trace-class is used.
   - **(edge/multiplicity stability)** if `‖R−R̃‖≤κ`, Weyl gives `|r_1−r̃_1|≤κ`, hence `|q_T−q̃_T|≤Tκ/r_*`; if in addition `|Σ r_j^T−Σ r̃_j^T|≤η_T`, then `|d_B−d̃_B|≤log(1+η_T/S̃)` and `|Δ_mult−Δ̃_mult|≤Tκ/r_*+log(1+η_T/S̃)`. Thus a certified C06 truncation giving `(η_T,κ)` transfers the entire tuned-box criterion and margin with explicit loss `log(1+η_T)+Tκ/r_*`.
   - **C06 inputs:** use the additive Lemma T operator norm `η_N=(Σ_{n>N}(n+1)²r_n(β)²)^{1/2}` (report) and the positivity/tail majorant `δ_N(β)=e^βΣ_{n>N}(n+1)²c_n(β)<1`; the 2D SU(2) truncation table above and the free-field shell tails are explicit certificates of the lemma's hypotheses in model boxes. **For actual 4D Wilson the required volume-uniform `(η_T,κ)` bound is exactly the missing `ULBL`/adaptive-tail input and remains `OPEN`; no circularity is introduced.**

7. **Consumer-ready theorem statements and constants (mass-gap route / existence / UV-OPE / Lean / DAG).**
   - **(T1, `B°` multiplicity form)** For every `N,T`, `B°⇔d_B(T)≥a_*⇔q_T≥a_*+\log M_eff(T)⇔τm_N≥a_*+Δ_mult(T)`. The exact tuned-box target is `sup_T (q_T−log M_eff(T))≥a_*` (equivalently `inf_T d_B(T)≤a_*`? careful: B° at a witnessing T). This is the correct replacement for the false edge-only target `q_T≥a_*+ε`.
   - **(T2, `(B_tun)` pinned form)** `B_tun(t0)` at threshold `c=1/8192`: `∀N≫1 ∃T0∈[3,Nt0]: d_B(T0;β_N)≥a_*`. Under `(P)` at fixed `s>0` (spectral convergence), `B_tun` at `s` ⇔ `X_cont(s)≤c` up to strict-margin/equality bookkeeping; `(P)` at `s` plus `X_cont(s)<c ⇒ B_tun` and hence `E` (report Prop. 1.1). The continuum form is `X_cont(s)=log(1+Σ_j e^{-sE_j(s)})≤c`.
   - **(T3, `B_tun⇒E`)** `QUOTE`/`PROVED` arithmetic: at a witnessing `T0≤Nt0`, v4 Thm 13(a) gives `X(T1)<u^{T1/(2T0)}/64` (`u=32/63`); for `T1=⌈t1N⌉`, `t1>R_*t0`, `R_*=5.1707905627…` (`x_crit*=2.7115718183×10^{-3}`), `Φ_*(X(T1))<Φ_*(x_crit*)=2/137`, hence Smith `E` at admissible fixed side `ℓ0=2t1` (no gap/`(P)`/uniformity extra). Integer `t1/t0=5` fails, `6` works (`u³/64=2.0476×10⁻³<x_crit*<u^{5/2}/64=2.8731×10⁻³`); v4 pinning `15` gives `u^{15/2}/64=9.7138×10⁻⁵<c=1.2207×10⁻⁴`. Universal `Mac(2)` coarse bound alternative: `t1=20t0 ⇒ 512X(T1)<8u^{10}=0.009145<2/137`. `Phi_*(1/8192)=2.79425×10⁻⁵<2/137`.
   - **(T4, existence/UV/OPE boundary)** `B_tun`/`E` implies none of `(H2)`, `BP_loc`, UV-OS `(I1)/(I2)`, Ward/OPE, or existence; conversely `(H2)`/L10/UV-OS does not imply `E`/`B_tun`. Keep `B_tun⇒E` and `E⇒gap` as the only mass-gap route edges; `E`→`(B°)` requires dyadic shift `j=11`; `(H2)_diag` is logically independent. No public claim may upgrade the present free-field/2D/counterexample results to 4D SU(2) Wilson.
   - **(T5, Lean-ready finite cores)** Formalizable in rational/real algebra: (i) `d_B=q_T−log M_eff` for finite spectra; (ii) finite-`d` optimal threshold `E=a_*+log(d−1)` with witness `M_d(r)=rI+(1−r)J_d/d`; (iii) tensor-power zeros/strip and threshold `q_D`; (iv) truncation stability inequalities. `a_*` is a real transcendental constant defined by `exp(a_*)^{-1}=e^{1/8192}−1`; rational cores use `c=1/8192` and symbolic `a_*`.
   - **DAG consumer edges:** `[W-B0]/[B°_tuning] ↔ pinned (B_tun)` (up to rescaling); `(B_tun)+(MAC(2)/Φ_*) ⇒ [E]` at enlarged fixed side; `[P]+X_cont(s)<c ⇒ (B_tun)`; `(B_tun) ⇒ v4 gap Δ=t0^{-1}log(63/32)` (via `(M°)`/Thm13). Multiplicity-gap node `[Δ_mult]` is the explicit missing quantitative input separating edge data from `B°`.

8. **Errata / constant audits.** (i) `a_∞:=a_*+\log(1+\delta)` equals `a_*+c` exactly (`1+\delta=e^c`); its decimal is `9.01097438181465730609…`; report's printed `9.010974381814657264` is off by `2.6×10⁻¹⁷` (minor print slip; no conclusion affected). (ii) The stale `9.010852311503` remains excluded (correct 12 dp `9.010852311502`; 17 dp `9.01085231150215731`). (iii) Correct 2D SU(2) torus normalization is `Σ(2I_k/β)^{n²}` (report), not `Σ(2kI_k/β)^{n²}`; all 2D numbers here use the corrected one. (iv) Sibling E1 script `s_B²=4x_B/3` normalization mismatch flagged above. (v) `δ=e^c−1=1.2207776338377107628×10⁻⁴≠c`.

9. **Files / reproduction.** `python3 checks.py` (pure stdlib, deterministic) prints `TOTAL PASS=34 FAIL=0` and writes/prints all roots and margins; `checks.log` records the run. External literature/credit: none newly used; internal sources are cited by slot/report (report/050/051/052/061, report, report, report, B_ALONG_TUNING, ONEBOX_TRACE_ATTACK, PRINCIPAL_COUNTEREXAMPLES, ZERO_FREE_GAP_LEMMA). No external unlicensed material copied.

**Status labels.** Exact tuned-box multiplicity identity, finite-`d` threshold, Weyl-Laplace bound, free-field asymptotic law, strip/multiplicity tensor-power theorem, truncation stability, and consumer constant arithmetic: `PROVED` (with free-field exact roots and 2D SU(2) values `NUMERICAL`). Abstract counterexample families: `COUNTEREXAMPLE` (analytic PF/toy class only). Actual 4D SU(2) Wilson `B°`, `(B_tun)`, `E`, `(H2)`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
