# UV-wing `(GC*)/(CD-poly-W)`: fine/fibre witness or barrier - Campaign final report

## Integrator card

- **Exact claims / labels.**
  1. **Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain `OPEN`; Clay `OPEN`.** Full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted Cor. 166/102/Theorem 64 plus `(GC*)`/`(CD-)`. No Wilson witness or unconditional Wilson lower bound was produced.
  2. **Model-class barriers (`PROVED`):** bounded-spectrum centered Gaussian satisfies `E_n(f) ≥ (m/M) Var(f)` for all `f ∈ L²` (all chaos, every cube side); bounded-density `0<a≤dμ/dν≤b` over product/Gaussian reference satisfies `E_n^μ(f) ≥ (a/b) Var_μ(f)` (or `(m/M)(a/b)`). The constant `m/M` is sharp dimension-uniformly (`N/(3N−2)→1/3` at `m=1,M=3`); `a/b` is valid but not sharp on the 2-bit tilted-parity law, where exact `λ₁=1−ε` versus `a/b=(1−ε)/(1+ε)`.
  3. **Counterexamples (`COUNTEREXAMPLE`, abstract models only):** smooth isotropic `X=Y+Z` has `Cov=(1+ε²)I` (condition number 1), `C^∞` positive density, yet `E₁(X₁)/Var(X₁) ≤ (3ε²+ε⁴)/(1+ε²)→0`; extended to every cube side `n<L/3`/`n<L/m`, to any fixed-order independence, and to a gauge-invariant U(1) Wilson-loop hidden mode (`E_n=0`, `Var=1/2`). One-site conditional-density boundedness alone also fails dimension-free (Curie-Weiss, smooth rotor `λ₁→0`).
  4. **Chief exact result (`PROVED`, abstract model calibration):** relative to the covariance-matched Gaussian, the smooth counterexample's density ratio satisfies `rε(0)=((1+ε²)/ε²)^{3/2}e^{−3/(2ε²)}<1→0` and at every mode `y₀∈E`, `rε(y₀)=¼((1+ε²)/ε²)^{3/2}(1+3e^{−4/ε²})e^{3/(2(1+ε²))}>1→∞`. Thus `a=0` for every `ε>0`, so the bounded-density barrier cannot apply; no contradiction.
  5. **Conditional covariance no-go / obstruction (`PROVED-CONDITIONAL` on quoted Theorem 64):** uniform `λ_{n_k}≥ϖ₀>0` in the finite-range plaquette-product class forces exponential decay `|Cov(O₀,O_re₀)|≤P_O(1+r)e^{−cϖ₀ r/n_k}`, so `(CD-subexp-subseq-W)` and `(SVG-W)` fail. Quantitative threshold: `(CD-poly-W)` forces `λ_{n_k}=O(k2^{−k/4})`; `(SVG-W)` under `λ_{n_k}≥c_*L_k^{−2}` forces `γ≤6`. Uniform-`λ` alone does not imply covariance decay outside the finite-range Gibbs class (exact Gaussian and Z₂ bounded-density counterexamples).
  6. **E4 / gauge separator (`PROVED`/`COUNTEREXAMPLE`, abstract):** averaged winding-loop variance route is impossible conditional on quoted Cor. 166; the ratio-witness E4 is isolated and remains `OPEN` for Wilson; a translation-invariant finite Z₂ model with uniform product coarse law (`BP(n,1)`) yet exterior-determining fine support has `E'=0<Var`. Gauge compression separates modes only when the invariant algebra cannot distinguish hidden modes.
  7. **Bridge (`PROVED-CONDITIONAL`):** comparison budget `(m/M)(a/b)→0` is necessary for any Gaussian/bounded-density comparison proving `(GC*_1)`; mass-gap routeI endpoint `ϖ=min(1/2,1/C_A)/Γ`; no C16 arrow into `E`/FVC/`(O4c)`/OS inputs.
- **Scope:** every Wilson statement is `OPEN`; all barrier/counterexample theorems are explicitly model-class (Gaussian, bounded-density product, smooth abstract probability, finite Z₂/U(1) testbeds) or conditional on quoted unrefereed inputs. No toy/model result is presented as 4D SU(2) Wilson.
- **Constants:** `c_G=11/(3π²)=0.371511006689…`; UV slope `1−11log2/(2π²)=0.613732289750…`; `m/M`; `a/b`; `(3ε²+ε⁴)/(1+ε²)` (values `13/20, 301/10100, 30001/100010000`); `λ₁=1−ε`; `ϖ=min(1/2,1/C_A)/Γ` (sample `≥0.279017`); `(CD-poly-W)⇒λ=O(k2^{−k/4})`; `γ≤6`; `rε(0), rε(y₀)` formulas above.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic exact `Fraction`/`Decimal`; **40 PASS / 0 FAIL**, exit 0).
- **One-line public summary:** Actual 4D SU(2) Wilson UV-wing covariance targets remain open; bounded-spectrum Gaussian and bounded-density barriers hold on all chaos, fail outside their classes (smooth isotropic, hidden-parity, conditional-density and independence counterexamples), and the exact density-ratio mechanism explains the boundary.
- **Opening exploited → result → ledger status change:** prior-wave Gaussian all-chaos barrier, bounded-density barrier, smooth isotropic counterexample and averaged-loop/coset/SPIN/random-walk threads → independent exact density-ratio diagnosis plus adjudication of all eight campaign ledger items → L3/L5/L7 model parts moved to `PROVED`/`COUNTEREXAMPLE`, L2/L4/L8 given sharp conditional obstructions/bridges, L1 and all actual-Wilson targets remain `OPEN`, errata recorded.
- **Ledger items moved:** C16-L1 (exact operator reduction + failing lemma, `OPEN`), C16-L2 (quantitative CD→λ threshold and scope boundary, conditional), C16-L3 (bounded-density barrier vs smooth/conditional-density counterexamples, model `PROVED`/`COUNTEREXAMPLE`), C16-L4 (E4 obstruction, abstract), C16-L5 (hidden-mode/gauge compression, abstract), C16-L6 (finite testbeds), C16-L7 (mode-separating invariant algebra), C16-L8 (consumer bridge).

## 1. Final verdict

The campaign's decisive answer is a **sharp conditional/class-level barrier plus a sharp failure boundary, not an actual-Wilson theorem**. In the Gaussian bounded-spectrum and bounded-density product classes, every observable (nonlinear, oscillatory, block/fibre, higher-chaos, random-environment, tensor-network) obeys a positive resampling-Poincaré bound, so no witness with `E_n/Var→0` exists there. Outside those classes the bound fails: smooth full-support scalar-covariance mixtures, hidden-parity modes, conditional-density mean-field laws and fixed-order-independent families all give `λ_n→0`. Actual 4D SU(2) Wilson sits outside the barrier classes (density ratio to product Haar degenerates as `e^{−12βL⁴}`), so a Wilson proof must use genuine non-Gaussian lattice-gauge structure; neither a Wilson witness nor a Wilson no-go is proved.

## 2. Adjudicated ledger

| Item | Final status | Key exact content |
|---|---|---|
| C16-L1 | `OPEN` actual Wilson; model barriers `PROVED`; conditional no-go on quoted inputs | `λ_n=(L⁴/n⁴)(1−‖P̄_n‖)` exact; `(GC*_1)⇔‖P̄_k‖=1−o(n₀⁴2^{−2k})`; Gaussian `E_n≥(m/M)Var`; Wilson finite-torus `λ_n>0`, zero-temp `λ_n→0` for fixed `n<L`; bounded-density gate only `e^{−12(k+2)2^{6k}}` (vacuous). |
| C16-L2 | `OPEN` actual Wilson; conditional no-go `PROVED-CONDITIONAL` | `λ_n≤(e²q_n/κ)log((e+κs²/(64e²))M²/c)`; `(CD-poly-W)⇒λ_{n_k}=O(k2^{−k/4})`, `(CD-subexp-subseq-W)⇒λ→0`; `(SVG-W)` exponent ceiling `γ≤6`; uniform-`λ` no-go fails outside finite-range Gibbs class. |
| C16-L3 | model class `PROVED` + `COUNTEREXAMPLE`; Wilson `OPEN` | Gaussian `m/M` and bounded-density `a/b` barriers; exact `λ₁=1−ε` non-sharpness; smooth isotropic `λ₁≤(3ε²+ε⁴)/(1+ε²)→0` (bounded-test repair); all cube sizes and `k`-wise independence; conditional-density Curie-Weiss/rotor `λ₁→0`; Chief density-ratio calibration `a=0`, `b=∞`. |
| C16-L4 | E4 `OPEN` actual Wilson; abstract obstruction; three sub-lanes line-locked | variance route impossible conditional on quoted Cor. 166; shifted coset ℓ¹ `PROVED-CONDITIONAL`; SPIN/character and random-walk signs `PROVED` obstructions; finite Z₂ model with uniform product coarse law (`BP(n,1)`) and `E'=0<Var` obstructs E4 closure. |
| C16-L5 | model results `PROVED`/`COUNTEREXAMPLE`; pure Wilson `OPEN` | parity boundary `λ₁=0` (`N≥3` for `Cov=I`); separated-parity hidden triples smooth witness every `n<L/3`; U(1) Wilson-loop hidden mode `E_n(f)=0`, `Var=1/2` (noisy `O(σ²)`); Wilson-mixture `λ≤64n₀⁴Δ^{−2}2^{−2k}→0` (mixture class). |
| C16-L6 | testbeds `PROVED`/`NUMERICAL`; Wilson relevance `OPEN` | exact 2-bit `λ₁=1−ε`; 4-bit/3-bit PSD certificates; `2×2 Z₂` gauge sector at `a/b=1/81`, area decay `((1−t)/(1+t))^{L²}`; inherited 2D Z₂ finite BP witness, Maxwell `L=8`. |
| C16-L7 | abstract separator `PROVED`; Wilson separator `OPEN` | Z₂ flip of two coordinates on `E₃` leaves nonconstant invariant algebra and gauge-invariant `f=x₃` with `E₁=0`/`≤(3ε²+ε⁴)/(1+ε²)`; transitive flip group compresses to constants. Separator is mode-separating invariant algebra, not "gauge-variant" alone. |
| C16-L8 | bridge map `PROVED-CONDITIONAL`; Wilson edges `OPEN` | comparison budget `(m/M)(a/b)→0`; mass-gap routeI `ϖ=min(1/2,1/C_A)/Γ`; coarse-visibility master bound; no C16→`E`/existence arrow; five ranked next-wave attacks (mesoscopic covariance bound, ℓ² coset/Fourier fibre witness, stronger non-Gaussian barrier, 4D GF(2) log-8 testbed, nonabelian Griffiths red-team). |

## 3. Chief exact checks (`checks.py` → `checks.log`, 40 PASS / 0 FAIL)

1. UV-wing constants: `c_G`, slope `1−11log2/(2π²)`, legality of even `k=12..60`.
2. Gaussian sharpness: exact ratios `N/(3N−2)` for `N=4,8,16,32,1024`, strictly decreasing to `1/2`; parity `N=4` has `Cov=I`, `Var(X₁)=1`, `E₁(X₁)=0`.
3. Smooth-mixture moments: `E[Y]=0`, `Cov(Y)=I₃`, `Y₁=Y₂Y₃`, and exact Gaussian-polynomial evaluation `E[(X₁−X₂X₃)²]=3ε²+ε⁴` at `ε=1/2,1/10,1/100,3/7`; ratio bounds `13/20, 301/10100, 30001/100010000 <1`.
4. Density-ratio diagnosis: exact formulas at `x=0` and `x=y₀∈E`; verified `rε(0)<1` and `rε(y₀)>1` (and `rε(y₀)>rε(0)`) at `ε=1/2,1/10,1/100`, proving `a=0` and `b=∞` relative to the matching Gaussian.
5. Tilted parity `N=2`: exact covariance/Dirichlet matrices, PSD `Q−(a/b)C` and `Q−(1−ε)C`, witness `f=x₁+x₂` ratio `1−ε` at `ε=1/2,3/4`; parity `a=0` boundary `Var=1`, `E₁=0`.

Reproduce: `python3 checks.py` (pure stdlib, deterministic; expected exit 0, `TOTAL 40 PASS / 0 FAIL`).

## 4. Errata and adjudications

- **Bounded-test repair:** the smooth counterexample's displayed witness `f=x₁` is unbounded while `λ_n` is over bounded functions; `f₂=clip(x₁,−2,2)` is bounded, 1-Lipschitz, `Var(f₂)→1`, so the counterexample survives for bounded tests.
- **SPIN character labels:** ratio sequences are `j=1 (d=3)` and `j=2 (d=5)` tending to `3` and `5` (not `j=1/2,1`).
- **Coarse-local Lipschitz wording:** false without a vanishing oscillation budget (single plaquette at `β=0` gives RHS 4); restrict to subtorus/coset averaged classes.
- **Tilted-parity constant adjudication:** a companion report's formula `(3−√(1+8ε²))/2` is wrong; exact witness gives `λ₁≤1−ε` and exact PSD gives `λ₁≥1−ε`, so `λ₁=1−ε` (matches independent check and our checks). At `ε=1/2` the disputed formula gives ≈0.634 > 0.5.
- **Scope adjudication:** the uniform-`λ` no-go is only for the finite-range plaquette-product class (Theorem 64 input); general bounded-density/Gaussian measures can satisfy `λ≥c₀` without covariance decay.

## 5. Remaining open and next-wave target

1. Actual-Wilson fine/fibre witness with `E_{n_k}/Var→0` or Wilson covariance lower bound `(CD-poly-W)`/`(CD-subexp-subseq-W)`/`(SVG-W)`.
2. Minimal missing lemma (C16-L4): uniform `E'_{n_k}(\bar W_{j,k})/Var(\bar W_{j,k})≥c>0` for actual Wilson, or an explicit Wilson ratio witness, using Wilson-specific non-degeneracy beyond coarse BP and covariance/density data.
3. Non-Gaussian barrier with a genuine global hypothesis (log-concavity/strong curvature with quantified constants, or quantitative weak dependence); covariance, smoothness, conditional boundedness and fixed-order independence are all ruled out.
4. Sharp/optimal bounded-density constant; gauge-invariant testbeds beyond `2×2 Z₂`; ℓ² coset/Fourier fibre witness and mesoscopic covariance lower bound.

**Exact labels.** Gaussian all-chaos barrier, bounded-density barrier, exact operator identity, sharpness/non-sharpness arithmetic, density-ratio formulas, finite-testbed PSD certificates, E4 finite-model obstruction, gauge-separator finite enumeration: `PROVED`. Conditional covariance no-go/threshold/bridge: `PROVED-CONDITIONAL` on quoted Cor. 166/102/Theorem 64 and `(H2)_diag`. Smooth isotropic/separated-parity/conditional-density/independence families and parity/U(1) hidden modes: `COUNTEREXAMPLE` (abstract or finite-group testbed only). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, `(H2)`, mass gap, Clay: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
