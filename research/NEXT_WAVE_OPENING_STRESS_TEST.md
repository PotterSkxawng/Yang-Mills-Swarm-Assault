# Stress-testing the next wave: a synthesis fixed-point no-go, a sharp two-sided kill test, and atom-direct opening campaigns

**Scope.** This report audits the strategy layer of the 4D SU(2) Wilson programme and supplies an exact finite-algebra result, an exact rational-arithmetic kill test for one flagship route, and a next-wave opening ledger. It proves no new 4D SU(2) Wilson theorem. Actual four-dimensional SU(2) Wilson existence, UV-OS completeness, uniqueness, continuum mass gap, and the Clay problem remain **OPEN**; no finite-dimensional, model-class, finite-slice, conditional, or adjacent-dimension result is promoted to a 4D SU(2) Wilson theorem.

## 1. Bottom line

- **Three-wave closure record: zero rows closed.** The global actual-Wilson bottleneck boards of the last three waves carry 20, 24 and 24 named bottlenecks respectively (68 row-slots; the last two boards track the same 24 bottleneck families). Every actual-Wilson status entry on all three boards is **OPEN**, and the middle board's own census records **0 promotions**. The accepted layer has grown to hundreds of reports while the number of closed actual-Wilson bottleneck rows has stayed at zero.
- **Risk to the next wave.** Repeating the same template (synthesis, conditional chaining, abstract testbeds, coordination) is not merely low-yield: under the label discipline actually in force it is provably incapable of changing any actual-Wilson row status. Section 2 states and proves the fixed-point no-go.
- **Sharp kill test for the flagship tuned-box route.** Section 3 proves that the two-sided-range bound used to attack the tuned-box ceiling is *not* a loose estimate: it is the **exact infimum** over the admissible class `mI <= K <= MI`, attained by the explicit positive operator `K_* = mI + (M-m) P_0`. At `beta=1`, spatial one-site slice (`L=1`), exact rational enclosures show that this class infimum of the transfer trace defect is `> 1/8192` at time `T=1`, but `< 1/8192` at `T=2` and `T=3` (full-space upper exponents `A_2 = 1.7131e-5 < delta = 1.22078e-4` and `A_3 = 6.526e-9 < delta`). Any next-wave proof that tries to obtain the tuned-box ceiling from `mI <= K <= MI` and the spectrum of `D` at `T >= 2` is dead on arrival; only a genuinely Wilson-specific estimate using the multiplication structure of `K`, or a certified finite-box actual-Wilson computation, can survive this kill test. (`K_*` is an operator, not the actual Wilson multiplication `K`; nothing here bounds actual Wilson `X_T` at `T >= 2`.)
- **Next-wave opening ledger.** Section 4 replaces the template with eight primary atom-direct campaigns mapped one-to-one to the repaired minimal proof-chain bundle, plus one optional all-groups campaign, each with a named frontier atom and a pre-registered falsifiable kill test. External next-wave attacks (kernel replays and dimension-transfer tests) are adopted by reference only.

## 2. Synthesis fixed-point no-go

**Setting.** Let `S` be the set of atoms already established at the label and scope required by a target, and let `Cl(S)` be the least fixed point of the accepted AND-rules: an atom enters `Cl(S)` when all premises of some accepted rule for it are already in `Cl(S)`. A rule is accepted only at the meet of the labels and scopes of its premises; a rule with an `OPEN` actual-Wilson premise cannot make its head an unconditional actual-Wilson atom.

**Theorem (Synthesis Fixed-Point No-Go).** Let `C = Cl(S)` for a set of rules `R` and initial atoms `S`. Let `Delta` be any additional finite set of rules such that every rule in `Delta` has at least one premise outside `C`. Then `Cl_R ∪ Delta(S) = C`.

**Proof.** Soundness (`C` is contained in the new closure) is monotonicity. For the reverse inclusion, suppose some rule in `Delta` is the first `Delta`-rule to fire in the least-fixed-point iteration. At that moment every one of its premises is already in the current closure. The current closure has so far been produced from `S` by rules of `R` only, hence lies in `C`. That contradicts the hypothesis that the rule has a premise outside `C`. Therefore no rule of `Delta` ever fires and the closure is unchanged. `square`

**Corollary (wave-level).** If every claim accepted in a wave has a derivation closure that meets an atom still `OPEN` at the actual-Wilson label, then the wave adds no actual-Wilson bottleneck atom to the closure. A wave of synthesis, conditional-extension, abstract-testbed, or coordination claims cannot close a bottleneck row. This is a statement about the derivation calculus and label discipline, not about Yang-Mills; it does not forbid synthesis as bookkeeping, only as a claimed route to closing a row.

**Machine-checked instance.** Instantiate the repaired minimal proof chain for existence plus mass gap. The chain has one unique minimal bundle of eight open leaves, `{BALABAN_B1_B3, R47, I2_STRESS, E_WILSON, AN_FRAME, SD_FRAME, WARD_FRAME, SHARP_TIME}`, and eight singleton cuts; the all-groups target needs one further leaf, `ALL_G_LIFT`. Starting from the constructible node `UV_FEAS` only, the closure contains neither the existence target nor the mass-gap target nor the Clay target; closing all eight leaves derives the SU(2) target; deleting any single leaf blocks it; and adding the non-load-bearing `I1_OPE` leaf changes nothing. The absorption lemma was also checked on 300 deterministic finite Horn systems, with a negative control confirming that a rule whose premises all lie inside the closure does change the closure.

## 3. Exact two-sided class extremum and the `beta=1` kill test

Let `D` be the positive diagonal link-representation operator with eigenvalues `d_0 >= d_1 >= ... > 0` on the gauge-invariant slice, `P = 3L^3` spatial plaquettes, `m = e^{-beta P}`, `M = e^{beta P}`, and `T_D = D^{1/2} K D^{1/2}` with `mI <= K <= MI`. For integer time `T >= 1`, `X_T = log(Tr(T_D^T) / lambda_max(T_D)^T)`.

The two-sided-range inequality states

`X_T >= log(1 + e^{-2 beta P T} sum_{i >= 1} (d_i / d_0)^T).`

**Theorem (exact class extremum).** For every finite-dimensional positive diagonal `D`, every `0 < m <= M`, and every positive gauge-invariant operator `K` with `mI <= K <= MI`, the right-hand side is the exact minimum of `X_T` over the class and is attained by `K_* = mI + (M-m) P_0`, where `P_0` is the orthogonal projection onto the top eigenvector of `D`. Indeed `K_*` is positive, gauge-invariant, satisfies `mI <= K_* <= MI`, and `T_{D,K_*}` has eigenvalues `M d_0` and `m d_i` for `i >= 1`, so `X_T = log(1 + sum_{i >= 1} (m d_i / (M d_0))^T)`.

**Certified exact computation at `beta=1`, `L=1`.** With `c = 1/8192 = 1.220703125e-4`, `delta = e^c - 1 = 1.2207776338377108e-4`, and `r_n = I_{n+1}(1)/I_1(1)`, outward rational enclosures from the positive Bessel series and the proved tail bound `r_n <= e^{1/8} (1/2)^n / (n+1)!` give the full-space sums `S_T = sum_{n >= 0} (2n+1)^2 r_n^T` and `A_T = e^{-6T}(S_T^3 - 1)`:

| `T` | `S_T` enclosure | `A_T` enclosure | consequence for the two-sided class at `beta=1`, `L=1` |
|---:|---|---|---|
| 1 | `(4.423925318, 4.423925318)` | `(2.121344671e-1, 2.121344671e-1)` | invariant low-sector exponent `e^{-6}(3r_1+6r_1^2+5r_1^3) > delta`, so class infimum `> c` |
| 2 | `(1.558870650, 1.558870650)` | `(1.713115041e-5, 1.713115041e-5)` | `A_2 < 0.141 delta < delta`, so class infimum `< c` |
| 3 | `(1.126231900, 1.126231900)` | `(6.526207878e-9, 6.526223088e-9)` | `A_3 < 5.35e-5 delta < delta`, so class infimum `< c` |

Because the gauge-invariant subspace is a subspace of the full link space, `log(1 + A_T)` is an upper bound on the class infimum; because the invariant low-sector states `(000), (100), (110), (111)` have multiplicities `1, 3, 6, 5`, `log(1 + e^{-6T} Q_T)` with `Q_1 = 3r_1 + 6r_1^2 + 5r_1^3` and `Q_2 = 3r_1^2 + 6r_1^4 + 5r_1^6` is a lower bound. At `T=1` the lower exponent is `2.81592899e-3` (ratio `23.036` to `c`), so the class can certify `X_1 > c`; at `T=2` the upper exponent is `1.713115041e-5` (ratio `0.1403` to `delta`) and at `T=3` it is `6.526e-9` (ratio `5.35e-5` to `delta`), so the class cannot.

**Reading.** The fixed-slice actual-Wilson ceiling `X_1 > 0.699862 = 5733.27 c` at `beta=1` uses the actual multiplication structure of `K` and beats the class infimum by orders of magnitude. The class extremum shows that this victory cannot be transported to `T >= 2` by any argument that only uses the two-sided envelope and the spectrum of `D`: the envelope-only optimum is already below `c`. The next wave must attack the actual Wilson-specific structure or compute actual finite-box quantities.

## 4. Atom-direct next-wave opening ledger

Rules: (R0) pre-register the frontier atom, exact target, and dated kill test before work; (R1) no synthesis-only or conditional-extension campaign is admitted unless it closes or kills its named atom; (R2) every accepted result carries the meet label of its premises and no toy/model/conditional/adjacent-dimension result is a 4D SU(2) Wilson theorem; (R3) a kill test must be falsifiable by one exact computation, proof, or line-locked source verdict, and failure to decide by wave close is reported as OPEN; (R4) actual-Wilson rows change only on a direct atom proof or atom counterexample.

| Atom | Campaign focus | First action | Falsifiable kill test |
|---|---|---|---|
| `BALABAN_B1_B3` | Line-locked audit and patch closure of the Balaban (B1)-(B6) printed package | Enumerate every printed hypothesis used on existence paths with page/line locators and mark proved / patched / carried by `R47` | One used (B1)-(B6) hypothesis neither proved in the package nor implied by `R47` and `UV_FEAS`, or a finite-volume violation |
| `R47` | Decide the Remark 4.7 reading of (B4): `kappa_* >= 7`, `n0 = ceil(8E/A_L)` | Re-derive the `E < 3A_L/8` discharge and isolate the exact failing window for `E >= 3A_L/8` | Explicit admissible `(A_L, E)` with `E >= 3A_L/8` where a displayed inequality fails, or close the window proof |
| `I2_STRESS` | Actual increment-birth / Ward identity and `d_C=6` channel | Recompute the weight-6 channel multiplicity and first-order stress coefficient in exact rational arithmetic | Exact weight-6 computation showing the first-order `d_C=6` coefficient vanishes, removing `kappa<1, sigma=1` |
| `E_WILSON` | Defect-bound (mass-gap route) input and tuned-box transfer, with the flagship kill test above | Decide which actual-Wilson-specific estimate at the moving principal box can beat the two-sided envelope | A claimed `X_T <= c` proof at `T >= 2` or at the moving principal box using only `mI <= K <= MI` and the `D` spectrum is refuted by the exact class extremum; must give an actual Wilson-specific estimate or certify a finite box with `X_T > 1/8192` at `T >= 2` |
| `AN_FRAME` | Two-frame annulus input for reconstruction | State the exact annulus-frame estimate, constants, and tempered matrix-element scope | A reconstruction step reaching full Wightman fields without it, or a model satisfying scalar inputs and failing the annulus frame |
| `SD_FRAME` | Schwinger-Dyson identity on frame lists | Line-lock the frame-list identity and test formal derivation from `I2_STRESS` plus `UV_FEAS` | A formal derivation removing the leaf, or a finite-dimensional counterexample |
| `WARD_FRAME` | Ward identity on frame lists | Separate what the frame-list Ward identity needs beyond `I2_STRESS` | A gauge-invariant model with `I2_STRESS` and violated frame-list Ward identity, or a derivation from `I2_STRESS` alone |
| `SHARP_TIME` | Sharp-time / spatial-coincidence fields | State the exact sharp-time construction and the estimate needed to reach full Wightman fields | A derivation of Wightman fields from the frame step without it, or a model satisfying the frame step and failing sharp-time coincidence |
| `ALL_G_LIFT` (optional) | Extend SU(2)-fundamental construction and gap to every compact simple group | Test every hypothesis for group uniformity | One compact simple group and one step using a non-uniform constant; does not affect the SU(2) Clay target |

The non-load-bearing `I1_OPE` leaf is excluded from the primary ledger; it feeds only the OPE word and is not on any existence or Clay path. External next-wave attacks (kernel replay of the two large Lean packages, the incomplete SU(2) spectral-library build, the SU(2) status of the finite-volume SU(3) Griffiths disproof, and a 3D-to-4D transfer test) are adopted by reference and are not duplicated here.

## 5. Reproduction

A pure-standard-library Python script verifies every source anchor, the 68-row closure census, the repaired proof-chain bundle and minimality, the absorption lemma on 300 finite systems plus a negative control, every rational Bessel/interval enclosure and inequality in Section 3, the exact attainment identity, and the opening-ledger schema. Run: `python3 w41_opening_checks.py > w41_opening_checks.log`. All checks pass with zero failures; the script is deterministic and reads local files only. No actual 4D SU(2) Wilson row is claimed closed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
