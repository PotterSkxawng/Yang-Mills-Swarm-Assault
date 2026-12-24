# Integrator card

- **Exact claims / labels:**
  1. `COUNTEREXAMPLE` (exact rational, model class): the phase-selection claim `P_x φ = 0` for odd matched-line sets and the resulting per-cube norm bound `||P_x φ||² ≤ m^4` in the full-support layered sign-character separator are **false**. Minimal witness: `M=4, n=2, m=1/2` gives exact `E[(P_x φ)^2] = 1/10 > 1/16 = m^4` (also `M=6`: `31/205`; `M=8`: `5471/29930`; `M=4, n=1`: `29/224`).
  2. `PROVED` (exact formula, constrained layered model): for a basis mode carried by the sign character `χ` on all `n` inside links of a nonempty set `T` of hit direction-1 lines in one time slice, the cube conditional expectation is
     `P_x φ = m^{|T|} χ(D_T) δ_out^{|T| mod 2}` times the exterior support, where
     `δ_out = E[τ | exterior non-hit lines] = (∏_l(1+mχ(σ_l)) − ∏_l(1−mχ(σ_l))) / (∏_l(1+mχ(σ_l)) + ∏_l(1−mχ(σ_l)))`.
     For `A ⊆ links(V_x)` its squared norm is `m^{2|T|}` when `|T|` is even and `m^{2|T|} E[δ_out²] ≤ m^{2|T|}` when `|T|` is odd; the universal per-mode ceiling is `m²` (attained asymptotically by odd `|T|=1`), not `m^4`.
  3. `OPEN` (repair): the published proof of `BP_loc(n', 1−m^4)` relies on the false phase rule and is invalid. The inequality itself for gauge-invariant local `f` is **not refuted** by the non-gauge-invariant mode witness; a corrected per-mode ceiling `m²` suggests the weaker repair target `1−m²`, with the outside-support orthogonality audit handed to the proof/computation/referee lanes.
  4. `PROVED` (surviving class theorem, constrained pure-link class): the layered separator conclusion `C_A ≥ (9/16) m² L0/n0` does not use the phase bound and survives; the strengthened hypothesis `BP_loc(n', 15/16)` is withdrawn, while the separator `E+FVC+(H1)+RP+BP_loc(n',1) ⇏ (H2)_diag` survives independently (stronger `ϖ=1` input, exact witness `E'=0`, `C_A=∞`).
- **Scope:** finite-group / constrained pure-link layered models only. No actual finite-β 4D `SU(2)` Wilson theorem, no breakthrough claim is made; actual-Wilson `(H2)`, `(H1)`, `BP_loc`, `(X_avg)`, `(BL)`, UV-wing and mass gap remain `OPEN`.
- **Constants:** `m^4 = 1/16` (invalid bound), exact `1/10` witness at `m=1/2`, exact `m² E[δ²]` with `E[δ²]=2/5` at `K=2` and `m=1/2`, corrected ceiling `m² = 1/4`, surviving separator `9/64 · L0/n0` at `m=1/2`, surviving `BP_loc(n',1)`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (pure Python 3 stdlib, deterministic, exact `Fraction` arithmetic).
- **One-line public summary:** Exact erratum and repair of the odd-line phase-selection lemma in layered finite-group separators: the `1−m^4` bound is false (minimal rational witness `1/10 > 1/16`), the corrected per-mode ceiling is `m²`, and the pure-link `(H2)` separator survives via the stronger `ϖ=1` model.
- **Opening exploited:** the phase-selection proof of fine-scale `BP_loc(n', 1−m^4)` for full-support layered finite-group separators with a sign character, plus the exact odd-parity probe on the `M`-line toy.
- **Ledger item moved:** C08-L2 (`BP_loc` margins: invalid proof / exact erratum), C08-L3 (layered separator scope and real class-function repair), C08-L7 (separator implication survives with `BP_loc(n',1)`, `15/16`-specific version withdrawn).

---

# Erratum and repair of the layered phase-selection bound

## 1. Setting and the inherited claim

The previous-wave layered separator (constrained pure-link class, no temporal plaquettes) fixes a finite group `G` with a nontrivial homomorphism `χ: G → {±1}` (`g = χ`, `Gmax = 1`, `v = 1`), `b = 2^k ≥ 2`, `n0 ≥ 2`, even `L0 ≥ 2n0 + 4`, `M = b L0`, `n' = b n0`, and `0 < m < 1`. On each time slice `t`, a latent `τ_t ∈ {±1}` is uniform; conditional on `τ_t`, independent line holonomies `σ_y ∈ G` have density `q_{τ_t}(h) = (1 + τ_t m χ(h))/|G|` relative to Haar; conditioned on `σ_y`, the `M` links on each direction-1 line `ℓ_{y,t}` are i.i.d. Haar subject to product `σ_y`. Temporal links are i.i.d. Haar and time slices are independent. Any box of side `≤ M/2` meets each line in a proper subset and has product-Haar marginal.

The inherited phase-selection lemma asserted: for a product-Haar/Peter-Weyl basis mode `φ` with nonempty support `A` and any cube translate `V_x`, either `V_x ∩ A = ∅` (so `P_x φ = φ`), or `A ∩ V_x` is exactly the union of the full inside segments of `V_x` on a nonempty even set `T` of direction-1 lines, each link carrying `χ`, in which case `||P_x φ||² = m^{2|T|} ≤ m^4`; otherwise `P_x φ = 0`.

The error is the cancellation claim for odd `|T|`: non-hit lines contribute **odd** exterior subsets to the numerator while the normalisation has **even** exterior subsets. Their ratio is the nonzero posterior mean `δ_out = E[τ | exterior non-hit line holonomies]`, not `1`.

## 2. Exact corrected formula (`PROVED`, constrained model)

Fix one time slice `t`. Let `H_t` be the `n'^2` direction-1 lines met by cube `V_x`, and let the exterior non-hit line products be `χ_l := χ(σ_l) ∈ {±1}` for the `K = M² − n'^2` non-hit lines of that slice. Define the even/odd exterior sums and the latent posterior mean
\[
E_{\rm out} = \sum_{S \le \text{non-hit},\,|S|\text{ even}} m^{|S|}\prod_{l\in S}\chi_l,\quad
O_{\rm out} = \sum_{S \le \text{non-hit},\,|S|\text{ odd}} m^{|S|}\prod_{l\in S}\chi_l,
\quad
\delta_{\rm out} = \frac{O_{\rm out}}{E_{\rm out}} = \mathbb E[\tau_t \mid \{\chi_l\}].
\]
For a basis mode `φ` whose inside support is exactly the union of all `n'` inside links of a nonempty set `T ⊆ H_t` of lines, every one carrying `χ`, with arbitrary exterior support `φ_out`, averaging the interior Haar variables gives
\[
P_x \phi = m^{|T|}\,\delta_{\rm out}^{\,|T|\bmod 2}\;\chi(D_T)\,\phi_{\rm out},
\qquad
\chi(D_T):=\prod_{l\in T}\chi(D_l),
\]
where `D_l` is the product of the `M − n'` exterior links of hit line `l`. Consequently, when `A ⊆ links(V_x)` (so `φ_out = 1`):
\[
\|P_x\phi\|_2^2 = \begin{cases}
m^{2|T|}, & |T| \text{ even},\\
m^{2|T|}\,\mathbb E[\delta_{\rm out}^2], & |T| \text{ odd}.
\end{cases}
\]
Since `δ_out = E[τ_t | exterior] ∈ [−1,1]`, `E[δ_out²] ≤ 1`, and `|T| ≥ 1`:
\[
\|P_x\phi\|_2^2 \le \max(m^4, m^2) = m^2 \qquad (0 < m < 1).
\]
Thus the universal per-mode ceiling is `m²`, not `m^4`. For odd `|T| = 1` it is `m² E[δ_out²]`, which increases to `m²` as `K → ∞` because the latent `τ_t` is consistently identifiable from many non-hit line products. For even `|T| ≥ 2` the inherited `m^{2|T|} ≤ m^4` part is correct.

## 3. Exact counterexample to the inherited lemma (`COUNTEREXAMPLE`)

Take the simplest single-line mode: `T = {line 0}`, `|T| = 1`, `n = 2` inside links carrying `χ`, and `M = 4` lines in the one-slice line toy (`K = M − n = 2` non-hit lines), with `m = 1/2`. Under the marginal of the `K` non-hit observations, `P(χ_1, χ_2) = ½[∏(1+mχ_i)+∏(1−mχ_i)]/2^K`, and `δ_out = O_out/E_out`. Exact enumeration (`checks.py`) gives `E[δ_out²] = 2/5`, hence
\[
\|P_x\phi\|_2^2 = m^2\,\mathbb E[\delta_{\rm out}^2] = \frac14\cdot\frac25 = \frac{1}{10} = 0.1 \;>\; \frac{1}{16} = 0.0625 = m^4.
\]
Further exact values at `m = 1/2`: `(M,n)=(6,2)` gives `31/205`; `(8,2)` gives `5471/29930`; `(4,1)` gives `29/224`. All equal `m² E[δ²]` with `K = M − n` and all exceed `m^4`.

**Why the prior two-line check missed it.** The inherited exact check used only two lines with a cube hitting one line, i.e. `K = 1` non-hit line. For `K = 1`, `δ_out = m χ_1`, so `E[δ_out²] = m²` and `m² E[δ_out²] = m^4` exactly. The two-line toy is therefore degenerate: it sits precisely where the missing posterior factor equals `m²` and cannot distinguish `m² E[δ²]` from `m^4`. In every legal 4D geometry `K = M² − n'^2 ≥ 240` (minimum `b=2, n0=2, L0=8`: `n'=4, M=16, K=240`), so the amplification is generic.

## 4. What breaks and what survives

1. **Broken:** the proof of `BP_loc(n', 1−m^4)` via the per-cube bound `||P_xφ||² ≤ m^4` is invalid, because the bound is false already for a mode contained in the cube. The strengthened statement `E+FVC+(H1)+RP+BP_loc(n',15/16) ⇏ (H2)_diag` for this sign-character layered family is therefore **withdrawn** pending a valid proof or a gauge-invariant counterexample. The mode used in the probe is a product of `χ` on an open line segment and is not gauge-invariant, so it refutes the phase-selection lemma but not the `BP_loc` inequality for gauge-invariant local functions. Status of `BP_loc(n', 1−m^4)` for gauge-invariant local `f`: `OPEN` (repair/counterexample in progress).
2. **Corrected target:** the per-mode calculation gives a legitimate weaker ceiling `m²` for modes wholly inside the cube; at `m=1/2` this corresponds to `ϖ = 1−m² = 3/4`, not `15/16`. Extending this to crossing modes needs an exterior-orthogonality audit because `δ_out` correlates with non-hit-line modes that extend outside the cube; that audit is explicitly delegated.
3. **Survives (separator):** the `C_A` obstruction `C_A ≥ (9/16) m² L0/n0` (`= 9L0/(64n0)` at `m=1/2`) uses only the winding-line witness `f_4`, `Var(f_4) ≥ m²` and `E'_{n'}(f_4) ≤ (16/9)(n0/L0)`, and is independent of the phase rule. Hence `E+FVC+(H1)+RP ⇏ (H2)_diag` remains `PROVED` in the constrained pure-link layered class for every finite `G` with a nontrivial `Z2` quotient (including nonabelian `S3, D8, S4`).
4. **Survives independently with stronger `BP_loc`:** the deterministic common-mode layered separator on any compact `G` with a nontrivial character (including `SU(2)`) proves `BP_loc(n',1)` with `ε=(n0/L0)^4` and has the global witness `f_4` with `E'_{n'}(f_4)=0`, `Var(f_4)=v>0`, `C_A=+∞`. Thus
   \[
   E+\mathrm{FVC}+(H1)+\text{RP/rank-one transfer}+BP_{\rm loc}(n',1)\ \not\Rightarrow\ (H2)_{\rm diag}
   \]
   is `PROVED` in the constrained pure-link class. Since `ϖ=1` is the maximal possible `BP_loc` rate and strictly stronger than `15/16`, the campaign-level C08-L7 counterexample verdict does not depend on the withdrawn sign-character `m^4` estimate. (The deterministic model has singular spatial support; it is not an actual finite-β Wilson measure.)
5. **Unaffected:** the full-support nonabelian layered theorem without `BP_loc` (`C_AΓ ≥ (1−b^{-2})² m² L0/n0`) is independent of the phase rule, and the two-line two-point constant check `max ||P_x f_A||² = m^4 = 1/16` remains valid in its `K=1` toy.

## 5. Campaign verdict card and scope

| Item | Status after this erratum | Evidence / next |
|---|---|---|
| C08-L1 actual-Wilson `(H2)` on `A'` / full space | `OPEN` | no actual-Wilson proof; class separators do not transfer |
| C08-L2 actual-Wilson `(H1)`, `BP`, `BP_loc`; class `BP_loc` margins | actual-Wilson `OPEN`; class sign-character `1−m^4` proof **refuted**; `BP_loc(n',1)` deterministic common-mode `PROVED`; repair target `1−m²` | exact formula + witness `1/10 > 1/16`; delegate full repair |
| C08-L3 layered separators, real class functions / `SU(2)` classes | `Z2`-quotient sign character layered separator `PROVED` (no `BP_loc` input); arbitrary real class function `ϖ(g,m)` `OPEN` | proof/computation lanes |
| C08-L4 gauge compression, full vs invariant `H2`, `λ_min^⊥` | finite-torus algebra `PROVED` (`C_A^{min,full}=max(C_A^{min,gi},1/λ_min^⊥)`, `λ_min^⊥≤1`); actual-Wilson values `OPEN` | inherited exact theorem; no new Wilson input |
| C08-L5 `(X_avg)/BL` via `(LD)+(SC)` | algebra `PROVED`; product-measure `(SC)` finite geometry `PROVED`; actual-Wilson `(LD)/(SC)/(X_avg)/(BL)` `OPEN` | ladder separations proven in toy class |
| C08-L6 UV-wing `(GC*)/(CD-poly-W)/(SVG-W)` | actual Wilson `OPEN`; Gaussian all-chaos barrier `PROVED`; parity/degenerate boundary `COUNTEREXAMPLE` abstract models | no Wilson witness or no-go |
| C08-L7 composite constants and separators | `COUNTEREXAMPLE` in constrained pure-link class with `BP_loc(n',1)` and `C_A=∞` (`PROVED` class theorem); `15/16` full-support version withdrawn; `9/64·L0/n0` survives | deterministic common-mode `BP_loc(n',1)` model survives; sign-character layered hypothesis corrected |
| C08-L8 bridge to C01/C05/C06/C07/E | `OPEN` for actual Wilson | exact missing input: finite-β isotropic temporal-spatial plaquette curvature coupling controlling nonlocal/wrapping hidden holonomy; plus every actual-Wilson leaf `(H2)`, `(H1)`, `BP_loc`, Gram/SDPI, total trace, gap |

**Scope ceiling.** Every positive or negative result above is a finite-group, finite-dimensional, or constrained pure-link layered statement. None is a finite-β 4D `SU(2)` Wilson Gibbs-measure theorem, top-tier/a candidate result, or Clay mass-gap claim.

## 6. Reproducibility

`checks.py` is pure Python 3 standard library with exact `Fraction` arithmetic. It reproduces the four probe values from the closed formula `m² E[δ²]`, certifies `1/10 > 1/16`, checks the degenerate `K=1` two-line case `E[δ²]=m²`, prints the `K=1..11` ladder showing `E[δ²]` increasing from `1/4` toward `1`, checks the corrected per-mode ceiling `≤ m²` over a rational grid, checks legal 4D geometries have `K = M² − n'^2 ≥ 240`, and audits the surviving constants `9/64` and `1`. Run `python3 checks.py`; expected `SUMMARY: 7 sections PASS, 0 FAIL` and exit 0.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
