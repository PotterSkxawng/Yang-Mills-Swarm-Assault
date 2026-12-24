# report (E3 Computation/Certification 3) - Campaign C21: UV-wing `(GC*)/(CD-poly-W)` fine/fibre witness or barrier

**Slot:** report · **Campaign C21** · **Date:** 2026-12-23 · **Work dir:** `working archive/report/`
**Reproducibility:** `checks.py` → `checks.log` (pure Python 3 stdlib, exit 0, 27.6 s); `fibre_witness.txt` (1024 integers).
**Labels:** `PROVED`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (exact uses only; toy/finite-model results are never presented as 4D SU(2) Wilson proofs).

---

## 0. Verdict at a glance

1. **New theorem (`PROVED`, complete proof §1): bounded-density non-Gaussian all-chaos barrier.**
   Let `ν` be any product probability measure on a finite coordinate space, and let `μ ≪ ν` have density `ρ=dμ/dν` with `0<a≤ρ≤b<∞` (`κ:=b/a`). For every cube side `n`, every real `f∈L²(μ)` (nonlinear, oscillatory, block/fibre, random-environment, arbitrary chaos - no restriction),
   \[
   E_n^\mu(f):=\frac1{n^d}\sum_{x}\mathbb E_\mu\bigl[\operatorname{Var}_\mu(f\mid\mathcal F_{V_x^c})\bigr]\ \ge\ \frac{1}{\kappa}\,\operatorname{Var}_\mu(f)\ =\ \frac{a}{b}\,\operatorname{Var}_\mu(f).
   \tag{0.1}
   \]
   Hence `λ_n(μ)≥1/κ` and no measure with uniformly bounded density ratio to a product measure can witness `(GC*_1)` along any sequence. This extends the product-measure theorem (`κ=1`) and the report bounded-spectrum Gaussian all-chaos barrier (`m/M`) to a **non-Gaussian bounded-density class**. The constant `1/κ` is valid for all `n,d,L`; exact finite computations show `λ_n κ ≥ 1` with substantial margin (`≥1.6` in exhaustive 3-bit binary tests; parity family `→2.66`), so `1/κ` is not claimed sharp beyond being the proved universal bound. The parity counterexample shows that `κ`-uniform positive lower bounds without a density-ratio assumption are impossible: densities must degenerate (unbounded `κ`) for a witness.

2. **New certified finite-volume computation (`PROVED` finite-model certificate, pure integer interval arithmetic): genuine pure-fibre BP witness in 2D Z2 gauge.**
   On the 2D Z2 lattice gauge torus `L=3`, cube side `n=2`, weak-coupling weight `q=e^{-2β}=1/8` (`β=ln8/2≈1.03972`), there is an explicit integer gauge-invariant function `f` on the 1024 gauge orbits (`fibre_witness.txt`, values in `[-7,7]`, support 40) such that:
   - **pure fibre:** for every one of the 256 plaquette configurations `p`, the average over the four global-holonomy sectors `(H,V)∈{0,1}²` is exactly `0` (`Σ_{(H,V)} f(p,H,V)=0`); hence `f` is orthogonal in `L²(μ)` to every plaquette-visible coarse local function;
   - **BP failure:** `E_2(f)/Var(f) ≤ 0.2805449496 < 1/2` (exact integer inequality in §2 and `checks.log`; `2Z·numE2_hi = 30153148351727488551365553074551652352 < S²n²·numVar = 53740315757581959168000000000000000000` at `S=10^9`).

   Thus the BP(2,1/2) failure of 2D Z2 gauge is carried by a **genuinely fibre-dominated (global-holonomy) observable**, not by local plaquette/coarse variables nor averaged loops. Earlier report frozen witness had ratio bound `0.28735` and nonzero plaquette component; its exact fibre projection `f4=4w−holonomy-average` improves the bound to `0.280545` and is exactly pure fibre. This is a 2D Z2 toy certification only; it does not establish or refute 4D SU(2) Wilson `(GC*_1)/(CD-poly-W)` or `(SVG-W)`.

3. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)` remain open for actual Wilson along the UV-wing sequence; full-range `(H2)_diag` no-go remains `PROVED-CONDITIONAL` on quoted v7 Cor. 166/102 + `(GC*)`/`(CD-)`. No a breakthrough claim. The exact density theorem and 2D Z2 fibre witness are class-level/toy results with correct scope.

---

## 1. Theorem A: bounded-density non-Gaussian all-chaos barrier (`PROVED`)

**Setting.** Finite `d`-dimensional torus `Λ_L=(Z/LZ)^d`, `n|L` or any translated cube family `{V_x}_{x∈Λ_L}` with `|Λ_L|` origins; `P_x^μ f=E_μ[f|F_{V_x^c}]`, `E_n^μ(f)=n^{-d}Σ_x E_μ[(f-P_x^μ f)^2]`. Let `ν=⊗_{i∈Λ_L}ν_i` be a product probability measure and `μ=ρν` with `0<a≤ρ≤b<∞`; write `κ=b/a`. (The product case includes the `β=0` SU(2) Wilson product Haar measure, and finite-product Rademacher/Bernoulli models; it is not an actual finite-`β` Wilson measure.)

**Theorem A.** For every real `f∈L²(μ)`,
\[
E_n^\mu(f)\ \ge\ a\,E_n^\nu(f)\ \ge\ a\,\operatorname{Var}_\nu(f)\ \ge\ \frac{a}{b}\,\operatorname{Var}_\mu(f)=\frac{1}{\kappa}\operatorname{Var}_\mu(f).
\tag{1.1}
\]
In particular `λ_n(μ):=inf_{f∈L²(μ),Var_μ(f)>0} E_n^μ(f)/Var_μ(f) ≥ 1/κ` for every cube family with the product-measure normalization.

**Proof (`PROVED`, 5 steps).**
1. *One-sided form comparison.* Fix `x`, and put `g:=P_x^μ f`, an `F_{V_x^c}`-measurable function. Since `μ≥aν` on every event/function (`E_μ[h]=E_ν[ρh]≥aE_ν[h]` for `h≥0`), and `g` is admissible in the ν-variational formula for conditional variance,
   \[
   E_\mu[(f-P_x^\mu f)^2]=E_\nu[\rho(f-g)^2]\ge a\,E_\nu[(f-g)^2]\ge a\inf_{h\in L^2(\nu;F_{V_x^c})}E_\nu[(f-h)^2]=a\,E_\nu[(f-P_x^\nu f)^2].
   \]
2. *Average.* Divide by `n^d` and sum over `x`: `E_n^μ(f) ≥ a E_n^ν(f)`.
3. *Product-measure theorem (report Thm. A1 / report Thm. 2.1).* For every product probability measure `ν` and all `f∈L²(ν)`, `E_n^ν(f) ≥ Var_ν(f)` (block Efron-Stein averaged over block partitions; exact normalization `n^{-d}Σ_x`, independently replicated here and in report).
4. *Variance comparison.* `Var_μ(f)=inf_{t∈R}E_μ[(f-t)^2] ≤ inf_t b E_ν[(f-t)^2]=b Var_ν(f)`, so `Var_ν(f) ≥ Var_μ(f)/b`.
5. Combine steps 2-4: `E_n^μ(f) ≥ a Var_ν(f) ≥ (a/b) Var_μ(f)=Var_μ(f)/κ`. ∎

**Remarks and scope.**
- `κ=1` (`μ=ν` product) recovers the sharp product theorem `λ_n=1` (attained by a single-coordinate function in the full `L²` space; gauge-invariant sector lower bound `≥1`).
- *Random-environment mixtures:* any measure of the form `μ=∫ μ_ω dπ(ω)` whose averaged density `ρ=dμ/dν` satisfies `0<a≤ρ≤b` is covered regardless of the complexity of the environment (the theorem applies to `μ` directly). A non-degenerate mixture can have unbounded `κ` along a sequence; then the bound degrades and a witness is not excluded.
- *Sharpness not claimed; exact/ numerical tests (§3):* `1/κ` is a valid universal lower bound of the right `κ`-scale (parity family has `λ≈2.66/κ`, and exhaustive 3-bit binary densities `{1,4}` have `min λκ=1.6`); whether the optimal universal constant is `>1/κ` is left `OPEN` (no counterexample to `λ≥1/κ` found).
- *Why density matters:* the parity-boundary counterexample of report (uniform on `{x∈{±1}³:x_1x_2x_3=1}`, covariance `I`, `λ_1=0`) has density `0` on odd configurations (`a=0`, `κ=∞`), and the mixture `(1-ε)Unif(even)+ε Unif(odd)` has `κ=(1-ε)/ε→∞` with `λ_1(X_1)=4ε(1-ε)→0`. Thus no density-free non-Gaussian extension is possible; any `(GC*_1)` witness must have density condition number diverging (or non-product/non-bounded-density structure).
- *Not Wilson transfer:* at finite `β>0` SU(2) Wilson has density `ρ(U)∝exp(βΣ_p ReTr U_p)` relative to product Haar. On a `L⁴` torus with `β=β_k`: `max ρ/min ρ = exp(2β·N_plaq) = exp(2β·C(4,2)L⁴)` (since `|ReTr U_p|≤2` and `ReTr∈[-2,2]`; `N_plaq=6L⁴`), so `a/b=exp(-24β L⁴)→0` along the UV wing. Theorem A therefore gives only a trivial lower bound for Wilson and no actual-Wilson input.

---

## 2. Certified pure-fibre BP witness in 2D Z2 gauge (`PROVED` finite-model certificate)

**Model and normalization (matching report).** `Λ=(Z/LZ)²`, `L=3`, `2L²=18` links, gauge orbits labelled by `E=L²+1=10` GF(2) invariants: 8 independent plaquette bits `p`, plus two global holonomy bits `H,V` (9th plaquette bit = XOR of the 8). `2^{10}=1024` orbits. Gibbs orbit weight `W(o)=8^{L²-N_-(o)}` (i.e. `q=e^{-2β}=1/8`, `β=ln8/2≈1.03972`). For cube side `n=2`, `E_2(f)/Var(f)=(L²/n²)(1-λ_1)=(9/4)(1-λ_1)`; BP(2,1/2) fails iff `E_2(f)/Var(f)<1/2`.

**Pure-fibre witness.** Let `w` be the report frozen integer witness (`working archive/report/z2_witness_M1.txt`). Define the integer vector
\[
f(p,H,V)\ :=\ 4w(p,H,V)-\sum_{(H',V')\in\{0,1\}^2} w(p,H',V').
\]
By construction `Σ_{H',V'} f(p,H',V')=0` for every `p∈{0,1}^8` (checked in `checks.py` §B). `f` (`fibre_witness.txt`) has values in `[-7,7]`, support 40, and under the Gibbs measure (which is independent of `(H,V)` because `W` depends only on `p`) has `S1=Σ_o W(o)f(o)=0` exactly.

**Exact certificate.** With `Z=855548192`, `S2=Σ_o W(o)f(o)²=15703474176`, `numVar=Z·S2=13435078939395489792` (`Var=numVar/Z²`), and `numQ_lo=Σ_{z,o} W(o)⌊(|N_o^{(z)}|S/D_o^{(z)})⌋²` at `S=10^9` from the exact 16-configuration cube conditionals,
\[
E_2(f)\le \frac{L^2 S^2 S_2-\text{numQ\_lo}}{S^2 n^2 Z},\qquad
\frac{E_2(f)}{\operatorname{Var}(f)}\le 0.2805449496<\frac12,
\]
certified by the exact integer comparison
`2Z·numE2_hi = 30153148351727488551365553074551652352 < S² n² numVar = 53740315757581959168000000000000000000`.
(Compare report's original `w`: ratio bound `0.28735`, with nonzero plaquette average; its plaquette-visible average `p4=4w` has ratio bound `0.82180>1/2`, whereas the pure-fibre part `f4` has `0.280545`.) The eigenvalue/eigenvector computation (`z2_fast.py`, `z2_probe.py`) also shows the unrounded top eigenfunction at `q=1/8` is numerically pure fibre (plaquette-visible projection variance `≈4.6×10^{-13}` vs total `1`; holonomy character sector norms: trivial `2.5×10^{-9}`, `H`: `1.413`, `V`: `55.573`, `HV`: `1.182`).

**Scope and interpretation.** This is a genuine gauge-invariant fine/fibre observable **in the 2D Z2 gauge testbed**: it lies entirely in the fibre of the plaquette map (global holonomies), is not a function of local plaquette/coarse variables, and is not an averaged winding loop; it certifies failure of `BP(2,1/2)` at `L=3,q=1/8`. It is **not** a 4D SU(2) Wilson witness and does not contradict any actual-Wilson `OPEN` status; 2D Z2 gauge has no UV-wing sequence, no SU(2) nonabelian structure, and no relation to quoted Cor. 166.

---

## 3. Exact/ numerical sanity checks for Theorem A (`checks.py` §A, `checks.log`)

- Exhaustive enumeration of all `254` binary densities `ρ∈{1,4}^{8}` on 3 bits (`κ=4`, `n=1`, 1D ring): exact-formula symmetric Jacobi eigenvalues give `min λ_1(μ)·κ = 1.600000000000 ≥1` (all pass Theorem A; no violation).
- Parity mixture `μ_ε=(1−ε)Unif(even)+ε Unif(odd)` on `{±1}³`, `n=1`: `κ=(1−ε)/ε`, `λ_1` values and ratios:

| `ε` | `κ` | `λ_1` | `λ_1κ` | `λ_1κ²` |
|---:|---:|---:|---:|---:|
| 0.4 | 1.5 | 0.9255437353 | 1.388316 | 2.082 |
| 0.2 | 4.0 | 0.5151142198 | 2.060457 | 8.242 |
| 0.1 | 9.0 | 0.2630683123 | 2.367615 | 21.309 |
| 0.05 | 19.0 | 0.1325205669 | 2.517891 | 47.840 |
| 0.01 | 99.0 | 0.0266365011 | 2.637014 | 261.064 |
| 0.001 | 999.0 | 0.0026663698 | 2.663703 | 2661.040 |

  `λ_1≥1/κ` holds throughout while `λ_1κ²→∞`, confirming the **linear-in-`1/κ` barrier scale** and refuting the weaker `1/κ²` transfer bound from a naive two-step argument. (The values are `NUMERICAL` eigenvalues of exact rational matrices; inequality `λ_1≥1/κ` is corroborated numerically, not used as a proof of Theorem A, which is proved analytically in §1.)

---

## 4. Relation to report campaign results and consumer bridge

- **report X2 (`PROVED`):** bounded-spectrum Gaussian all-chaos barrier `E_n(f) ≥ (m/M)Var(f)`; our Theorem A covers **non-Gaussian bounded-density** measures (`≥(1/κ)Var(f)`), and our Section 3 parity family + report parity boundary show both hypotheses (Gaussianity or bounded density ratio) are essential. The two theorems are independent and complementary; neither applies to actual Wilson at `β_k=k+2` (`β_k` height makes `κ` exponentially huge).
- **report/313/314/315/317:** our fibre witness realizes the report dichotomy's fibre branch concretely in the 2D Z2 toy (the witness is pure global-holonomy fibre), while Theorem A formalizes the bounded-density side of the `β=0`/product barrier and explains why non-product correlations with diverging density ratio are needed for `(GC*_1)`.
- **Consumer guidance:** for any Gaussian/RG or random-environment surrogate with uniform spectral/density control, `λ_n` is bounded below by `1/κ` (or `m/M`), so proving `(GC*_1)` requires a mechanism producing either degenerate density (`κ_k→∞`) with controlled geometry (e.g. massless low-momentum mode) or genuine non-Gaussian non-product correlations. For actual 4D SU(2) Wilson the only surviving targets remain a bounded gauge-invariant fine/fibre witness with `E_{n_k}/Var→0` outside coarse pullbacks, or `(CD-subexp-subseq-W)`/`(SVG-W)` near-vacuum spectral weight; all are `OPEN`.

---

## 5. Files and reproducibility

- `working archive/report/REPORT.md` - this report (public-safe candidate; submission only via `release-process/submit_public.py --wave report --slot report`; `public repository` never edited).
- `working archive/report/checks.py` - pure-stdlib deterministic checks: §A exhaustive 3-bit binary density enumeration + parity family; §B pure-fibre integer certificate `E_2/Var≤0.280545<1/2` on 2D Z2 `L=3,n=2,q=1/8`. Run `python3 checks.py > checks.log` (exit 0, 27.6 s).
- `working archive/report/checks.log` - captured output (all checks passed).
- `working archive/report/fibre_witness.txt` - frozen 1024-integer pure-fibre witness `f=4w−holonomy-average`.
- `working archive/report/fibre_witness.py`, `z2_fast.py`, `z2_probe.py`, `inspect_fibre.py` - derivation/probe scripts (report's `z2_gauge.py` used read-only for orbit/P construction; own copy of needed routines is embedded in `checks.py`).
- All writes confined to `working archive/report/`; no shared files or `public repository` touched; no external code/data copied.

**Exact labels.** Theorem A and its proof (§1): `PROVED`. Exact integer certificate for the 2D Z2 pure-fibre witness and its pure-fibre property (§2): `PROVED` finite-model certificate. 2D Z2 BP(2,1/2) failure with pure-fibre witness: `COUNTEREXAMPLE` to BP(2,1/2) in the 2D Z2 toy / genuine fibre witness in that toy (not 4D SU(2) Wilson). Exhaustive/parity tables (§3): `NUMERICAL` eigenvalues of exact rational matrices (not a proof of Theorem A). Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`: `OPEN`. Full-range `(H2)_diag` no-go: `PROVED-CONDITIONAL` on quoted v7 Cor. 166/102 + `(GC*)`/`(CD-)`. Clay/Yang-Mills mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
