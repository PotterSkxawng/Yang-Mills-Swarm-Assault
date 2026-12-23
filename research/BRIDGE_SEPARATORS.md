# report - Opening 38 (B3 Breach-Constructive/Adversarial): Wall bridges SC-W/FT-W, finite-group separators, and exact trace budgets

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Wave:** report · **Status:** FINAL

---

## 0. Verdict at a glance

1. **Actual finite-β 4D SU(2) Wilson: both wall bridges remain `OPEN`.** `SC-W*` (`E/FVC + actual-Wilson locality ⇒ (H2)`) and `FT-W*` (`(H2)+BP_loc + actual-Wilson thermal/multiplicity control ⇒ E`) are unproved in both directions; the Clay problem remains `OPEN`. No result below closes or refutes an actual-Wilson step, and no top-tier/a breakthrough is claimed.
2. **Literal `FT-W` is refuted in the abstract positive-transfer class; repaired `FT-W*` is a valid `PROVED` consumer of `E` and is sharp in its class.** I independently verify all counterexample arithmetic and budgets: literal counterexamples give `D = 7.49393, 28.22325, 10.35982, 14.71244` versus `2/137 = 0.01459854`; the repaired total-trace + full-gap + FVC budget rejects all four (`14.22, 38.22, 19.33, …`) and accepts the sample `Θ=0.87, m=3, τ=2.5` (`D_bound=0.01443203`). The `7` flux states in counterexample B are exactly the seven nonzero sectors of `K=Z(SU(2))^3 ≅ (Z_2)^3`, `M=8` (`checks.log` G1), so the multiplicity count is correct.
3. **New exact finite-group strengthening (`PROVED`, constrained pure-link class).** For the flat-constraint Haar-refinement model on any nontrivial finite group `G`:
   \[
   D=15\log\frac{N_G}{|G|},\qquad N_G=|\mathrm{Hom}(\mathbb Z^4,G)|=\#\{\text{commuting 4-tuples}\},
   \]
   and in general dimension `d` with weights `2^d`, `D_d=(2^d-1)\log(N_d/|G|)`. Splitting the first element and its centralizer gives the **universal lower bound**
   \[
   N_G=\sum_{[g]}\frac{|G|}{|C_G(g)|}\,|\mathrm{Hom}(\mathbb Z^3,C_G(g))|
   \ge \sum_{[g]}\frac{|G|}{|C_G(g)|}|C_G(g)|=|G|\,k(G)\ge 2|G|,
   \]
   hence `D ≥ 15 log 2 = 10.397208… > 2/137` for **every** nontrivial finite group `G` - no case-by-case threshold check is needed. Exact enumerations add `N_{S_3}=126` (`D=45.667837`), `N_{A_4}=576` (`D=58.068015`), and reproduce `N_{Q_8}=736` (`D=67.826829`), `N_{2T}=5856` (`D=82.457523`); brute-force 2D flat counts (`Z_2: 32`, `Z_3: 243`) confirm `|G|^{V-1}N_G^{(2)}`. Single-orbit control `D=-15\log|G|<0` is reconfirmed.
4. **Sharp multiplicity-gap and two-time trace budgets (`PROVED` arithmetic).** For `M` excited states (with multiplicity) all at eigenvalue `e^{-x}` on each torus, `D=15[2\log(1+Me^{-x})-\log(1+Me^{-2x})]=:D_{\rm ex}(M,x)`. Solving `D_{\rm ex}(M,x)=2/137` gives exact thresholds `x_{\min}(M)=7.627544, 8.320813, 8.726319, 9.237177, 9.930349, 12.232956, 14.535543` for `M=1,2,3,5,10,100,1000`, strictly below the standard sufficient threshold `log(M/η_*)` (`=7.627788, 8.320935, …`); `D_{\rm ex}(M,\log(M/η_*))<2/137` (e.g. `0.01459676 < 0.01459854` at `M=2`). In the opposite direction, `30\log(1+x)` is saturated as `M→∞` by `M` degenerate states at gap `m` with `t_*=0` (`D→30\log(1+x)`), so the uniform `η_*` budget is sharp when `Θ`/multiplicity is allowed large. If one uses the finer FVC lower envelope `f(x)=2\log(1+x)-\log(1+x^2)`, the single-time `f`-threshold is `x_f=0.000486854994 > η_*=0.000486736423` (relative `2.44×10^{-4}`); this is a sharper variant, not an error in report/285/287.
5. **Level-uniform SC-W audit.** The sample repaired SDPI/Schur constants `C_A^0=2, m=1, K_0=K_1=1` give `K=K_0+2K_1+4C_A^0K_1/m=11`; the exact dyadic product over `k=12`, `n_0=2` is `27.9358 ≤ exp(K/n_0)=244.69` (for `K=4`, `4.766134`). Level-dependent `K_j=n_j` gives `C_{B,j}=2` and product `2^k→∞`. I propagate the report minor boundary-form erratum: `K=K_0+2K_1+8K_1/(1-a)` (at `a=0`, `K_0+10K_1`), confirmed in `checks.log` D5.
6. **Finite-group forward separator corollary (`PROVED`, constrained class).** The report layered pure-link construction works verbatim for any finite group with a nontrivial irreducible character; for `S_3` the standard character has mean `0`, variance `1`, and the link/spacing checks give `E'/Var ≤ c_b n/L`, hence `C_A ≥ (1-b^{-2})^2 L/n` (for `b=2`, `(9/16)L/n→∞`). This does not refute actual Wilson.
7. **report integration: no new usable external estimate closes `E`, `(H1)`, `(H2)`, or `P`.** External survey confirms Clay still Unsolved; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) gives Wightman existence with no unique infinite-volume limit and no mass gap; Alpöge-Sussman (no licence; cite only) is SU(2), subsequential, one observable, no gap; Shoal issues #8/#11 are verification/statement-fidelity, not gap inputs; Cohen one-phase equivalences do not settle uniqueness or gap; Goldstein-Guevara 3D abelian Higgs and rStation/Hexagon/Francescato 2D/3D results are not 4D pure Wilson; `arhancanli` conditional reduction threshold `0.058` remains unrefereed and OPEN. Credit lines are repeated in §5.

---

## 1. Literal vs repaired `FT-W`: audit and exact counterexample roster

### 1.1 Literal statement (`QUOTE`, `research/WALLS_EQUIVALENCE.md` §4)
There exist `ℓ_0, K`, `t_*<ℓ_0`, `m>0`, `Θ<∞` such that for all `N≥K`, on the four transverse tori of `(ℓ_0,2ℓ_0)`, `gap ≥ m` and `z_i(t_*) ≤ Θ` (or `D_N(h;ℓ_0)≤2/137` directly).

Three independent defects (all verified exactly in `checks.log` §A):
- **Missing quantitative scale.** Counterexample A: spectrum `{1}` in zero flux plus one flux state at `E=1`, `ℓ_0=1, t_*=1/2, m=1, Θ=1`. Literal clauses hold (`z≡0`, `θ(1/2)=e^{-1/2}=0.6065≤1`, full gap `1≥1`), yet `θ(1)=e^{-1}`, `θ(2)=e^{-2}`, `D=15[2\log(1+e^{-1})-\log(1+e^{-2})]=7.49393046 ≫ 2/137` (ratio `513.33`). Scaled version `ℓ_0=2,t_*=1` gives `D=3.53559141>2/137`. `COUNTEREXAMPLE`.
- **Zero-flux trace `z_i` is not total trace `θ_i`.** Counterexample B: no neutral excitations, seven flux states at `E=1` (the seven nonzero `K=(Z_2)^3` sectors), `ℓ_0=1,t_*=1/2,m=1,Θ=0`. Literal clauses hold (`z≡0`, full gap `1`), yet `D=15[2\log(1+7e^{-1})-\log(1+7e^{-2})]=28.223246 ≫ 2/137`. `COUNTEREXAMPLE`.
- **Zero-flux gap is not full gap.** Counterexample C: zero-flux gap `+∞`; one flux state at `E=0.1`; `ℓ_0=1,t_*=1/2,m=1,Θ=1`. Literal clauses hold (`z≡0`, full gap `0.1`, total trace `θ(1/2)=e^{-0.05}=0.9512≤1`), yet `D=15[2\log(1+e^{-0.1})-\log(1+e^{-0.2})]=10.359817 ≫ 2/137`. `COUNTEREXAMPLE`.
- **Unbounded flux multiplicity family (report).** `M_N=2^N` flux states at eigenvalue `1/2` per torus, `ℓ_0=1,t_*=1/2`. For all `N`, full gap `log 2≥1/2`, `z≡0≤1`, yet `D_1=15\log(8/3)=14.7124388`, `D_5=52.038`, `D_{10}=103.972`; for every fixed `ℓ_0`, `D_N(ℓ_0)→∞`. `COUNTEREXAMPLE`.

### 1.2 Repaired `FT-W*` (`PROVED` conditional consumer; `OPEN` for Wilson)
Replace `z_i` by total `θ_i`, require **full** gap `Δ_i=min(Δ_{0,i},Δ_{\rm flux,i})≥m`, and impose the explicit budget
\[
\sum_{i=0}^3 w_i\,2\log\!\bigl(1+\Theta_i e^{-m(\ell_0-t_*)}\bigr)\le\frac{2}{137},
\qquad \text{uniform form } \Theta e^{-m(\ell_0-t_*)}\le\eta_*:=e^{1/2055}-1.
\]
Then `θ_i(ℓ_0)≤Θ_i e^{-m(ℓ_0-t_*)}` and FVC Theorem 2.1(b)/Cor. 2.3 gives `E`. `checks.log` verifies `30\log(1+η_*)=2/137` to residual `3.9×10^{-79}` (`η_*=0.0004867364226148…`), rejects counterexamples A/B/C (budgets `14.2223, 38.2203, 19.3319≫2/137`) and accepts the sample (`X=4.811834×10^{-4}`, `D_bound=0.01443203`). The repaired predicate remains a deterministic consumer of `E`, not a bridge from `(H2)`/`BP_loc`; for actual Wilson it is `OPEN`.

### 1.3 Sharpness and exact variants (new exact checks)
- **Uniform upper budget is sharp in the class with free thermal trace/multiplicity.** With `M` degenerate excited states at gap `m`, `t_*=0`, `ℓ_0` chosen so `θ(ℓ_0)=x`, one has `θ(t_*)=M`, `θ(2ℓ_0)=x^2/M`, so `D=15[2\log(1+x)-\log(1+x^2/M)]→30\log(1+x)`. At `x=10^{-3}`, `D(M=10^9)=0.029985009992` versus `30\log(1+x)=0.029985009993`; at `x=5×10^{-4}` both `0.01499625125`. Thus `η_*` cannot be improved under the report/285/287 uniform total-trace+gap form.
- **Finer single-time `f`-threshold and exact multiplicity budget.** If all states lie at or below `e^{-x}` and `M` is a uniform multiplicity ceiling with `M e^{-x}` small, `D≤D_{\rm ex}(M,x)=15[2\log(1+M e^{-x})-\log(1+M e^{-2x})]`; solving `D_{\rm ex}=2/137` gives the table in §0 item 4, strictly sharper than `30\log(1+M e^{-x})≤2/137`, though only by `O((M e^{-x})^2)` in `x`. For `t_*=0`, `Θ≤1` forces `M≤Θ`, and the exact `f`-threshold is `x_f=0.000486854994` (`2.44×10^{-4}` above `η_*`). These are harmless refinements; no prior-slot conclusion changes.

---

## 2. Finite-group separators: exact formulas and universal bounds

### 2.1 Reverse separator for every nontrivial finite group (`PROVED`, constrained pure-link class)
Fix a finite group `G`, even `L_0≥2n_0+4`, block factor `b=2^k`, coarse torus `Λ_{L_0}^4` with `V=L_0^4` sites. Let `μ_G` be the Haar-refinement measure of the uniform law on flat `G`-connections (earlier working reports/report construction). Then `(H2)` holds exactly with `(1,1,1)`, `BP_loc(n_k,1)` holds, `BP` and coarse `(H1)` fail, and

\[
|\mathcal F_G|=|G|^{V-1}N_G,\qquad
Z(S)=N_G|G|^{-3V-1},\qquad
Z(2S)=N_G|G|^{-48V-1},\qquad
D=15\log\frac{N_G}{|G|}.
\tag{2.1}
\]

**Universal bound (new here).** Classify commuting 4-tuples by the first entry `g∈G` and its centralizer `C_G(g)`. Then
\[
N_G=\sum_{g\in G}|\mathrm{Hom}(\mathbb Z^3,C_G(g))|
=\sum_{[g]}\frac{|G|}{|C_G(g)|}|\mathrm{Hom}(\mathbb Z^3,C_G(g))|
\ge\sum_{[g]}\frac{|G|}{|C_G(g)|}|C_G(g)|=|G|\,k(G),
\]
because diagonal triples `(c,c,c)` are homomorphisms. Every nontrivial finite group has `k(G)≥2`, so
\[
D=15\log\frac{N_G}{|G|}\ge 15\log k(G)\ge 15\log 2=10.397208\ldots\gg\frac{2}{137}.
\]
Hence `E` fails in this class for **every** nontrivial finite group, including all unenumerated nonabelian groups; the report threshold `N_G/|G|>e^{2/2055}=1.0009737…` is automatic here. `COUNTEREXAMPLE` in the constrained pure-link class; actual Wilson untouched.

Exact table (verified in `checks.log` E2-E4, group multiplication and all commuting tuples enumerated in pure stdlib):

| `G` | `|G|` | `k(G)` | `N_G` | `N_G/|G|` | `D=15\log(N_G/|G|)` |
|---|---:|---:|---:|---:|---:|
| `Z_2` | 2 | 2 | 16 | 8 | 31.191623 |
| `Z_3` | 3 | 3 | 81 | 27 | 49.437553 |
| `Z_4` | 4 | 4 | 256 | 64 | 62.383246 |
| `Z_5` | 5 | 5 | 625 | 125 | 72.424706 |
| `Z_8` | 8 | 8 | 4096 | 512 | 93.574869 |
| `S_3` | 6 | 3 | 126 | 21 | 45.667837 |
| `A_4` | 12 | 4 | 576 | 48 | 58.068015 |
| `Q_8⊂SU(2)` | 8 | 5 | 736 | 92 | 67.826829 |
| `2T⊂SU(2)` | 24 | 7 | 5856 | 244 | 82.457523 |

All satisfy `N_G≥|G|k(G)`. Brute-force flat counts on the 2D `L=2` torus give `32` (`Z_2`) and `243` (`Z_3`), matching `|G|^{V-1}N_G^{(2)}`. The dimension-`d` identity `D_d=(2^d-1)\log(N_d/|G|)` gives `(2^d-1)(d-1)\log|G|` for finite abelian `G` (`d=2: 2\log2`; `d=3: 9.704061`; `d=4: 45\log|G|`); it is independent of `L_0,b`. Single-orbit control gives `D=-15\log|G|` (`-10.3972` for `Z_2`, `-47.6708` for `2T`), negative and losing RP.

### 2.2 Forward separator finite-group corollary (`PROVED`, constrained class)
The earlier working reports layered pure-link construction uses only a nontrivial irreducible character `χ` (put `g=Re χ`, variance `v=Var_Haar(g)>0`). For finite `G` this gives the same bound `E'/Var ≤ c_b n/L`, `c_b=b^4/(b^2-1)^2`, hence `C_A≥(1-b^{-2})^2L/n`. For `S_3` the standard character values `(size,value)=(1,2),(3,0),(2,-1)` have mean `0`, variance `1` (`checks.log` F1); `b=2` gives `C_A≥(9/16)L/n→∞`. The construction has `E`+FVC`+H1`+RP` and fails `(H2)_diag`; it is constrained (no temporal plaquettes/singular fibre), not actual Wilson.

### 2.3 Trace multiplicity budgets for SU(2)
`K=Z(SU(2))^3≅(Z_2)^3` gives `M=8` sectors and `7` nonzero sectors (`SU(3)`: `27/26`), confirmed in `checks.log` G1. Per-torus single-time roots `f(t_i)=2/(137w_i)` are `t_i=(0.0009132425, 0.0018281576, 0.0036630365, 0.0073532072)` with `Σw_i f(t_i)=8/137`; flux gap thresholds `\log(7/t_i)=(8.944419, 8.250357, 7.555373, 6.858529)` all verified (G2-G4). These are quoted FVC/report algebra rechecked here, not new Wilson input.

---

## 3. Level-uniform constants audit (`SC-W*`)

The repaired SDPI/Schur packet (report §3.3) requires constants **independent of the dyadic level `j`, torus, cutoff, cutoff depth/tuning**:
\[
\alpha_j\le C_A^0-m,\qquad \beta_{0,j}\le1+\frac{K_0}{n_j},\qquad \kappa_j\le\frac{K_1}{n_j},
\]
with `K=K_0+2K_1+4C_A^0K_1/m` and `C_{B,j}=1+K/n_j`; then `∏_{j=1}^k C_{B,j}≤exp(K/n_0)`. `checks.log` D1-D4 confirms the sample `K=11`, exact product `27.9358≤e^{5.5}=244.69`, `K=4` product `4.766134`, and the level-dependent divergence `2^{12}=4096`. report's minor boundary-form erratum is propagated: the exact boundary expression is `K_0+2K_1+8K_1/(1-a)` (at `a=0`, `K_0+10K_1`), verified in D5. As written in `WALLS_EQUIVALENCE` §4, `SC-W` is not a bridge (it already implies `(H2)_diag` via Gram closure and omits `E`); the genuine bridge `SC-W*` remains `OPEN` for actual Wilson. All constrained separators above confirm the structural obstructions: transfer purity/RP/gauge invariance/`H1` cannot imply `(H2)_diag`, and `(H2)+BP_loc` cannot imply `E` without quantitative trace/multiplicity control.

---

## 4. Open problems / blockers (explicit)
1. Actual finite-β 4D SU(2) Wilson: prove or refute `SC-W*` (level-uniform `α_j,β_{0,j},κ_j` or direct split bounds along the IR/Smith-matched tower) and `FT-W*` (full gap, total short-time trace, flux-multiplicity/twist budget on the four transverse tori or one cubic box). Both `OPEN`; `(GC*)` remains `OPEN`.
2. No actual-Wilson counterexample to either bridge and no actual-Wilson proof; all separators are constrained pure-link/layered/singular classes; no breakthrough claim is made.
3. The exact multiplicity-gap criterion in §1.3 is proved for spectra concentrated at gap `m` and verified monotone in the small-`λ` threshold regime; a fully general arbitrary-spectrum maximization proof is routine finite-dimensional monotonicity and left as a short lemma if needed.
4. External results integrated from report are context/verification only; no external estimate supplies `E`, `(H1)`, `(H2)`, or `P`.

---

## 5. Credits / external scope audit (from report, verified survey)
- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5): verification protocols, statement fidelity; no mass-gap proof.
- an external public claim, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): existence of Wightman QFT from Wilson lattice, no unique infinite-volume limit, no mass gap.
- L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment`: cite only, no licence, do not copy; SU(2), subsequential, one observable, no gap.
- KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25); Cohen, "One phase or many?" (one-phase equivalences; no gap); Shoal/AIdevsmartdata/humanise statement-fidelity comparators.
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`, `2611.00369v2`; S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0); 3D abelian Higgs, not 4D pure YM.
- rStation AI preprints (no explicit licence; cite only, unrefereed, strong-coupling calibration only); `arhancanli/yang-mills-mass-gap` (no licence; cite only; conditional, threshold 0.058, "mass gap NOT proved"); Yi Yu Zenodo 25530047 (no licence; fixed-spacing SU(3) certificates); Hexagon/Francescato 3D SU(2) (CC-BY-4.0), Misumi `2612.00849`, Shen `2611.39042`, Piazza-Shen `2610.35286`, Nissim `2510.22788`.
- Prior internal inputs: report/282/284/285/286/287/289, `research/FVC_THEOREM.md`, `research/WALLS_EQUIVALENCE.md`, `research/SDPI_GRAM_CLOSE.md`; all treated as data and rechecked only for the arithmetic/formulas listed in `checks.log`.

---

## 6. Public submission
Submitted via `the release process/submit_public.py --wave report --slot report` (private inbox; integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push). No edit to `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
