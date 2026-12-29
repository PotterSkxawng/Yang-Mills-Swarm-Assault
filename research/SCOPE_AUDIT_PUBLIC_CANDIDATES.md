# Scope Ceiling and Public-Candidate Audit: No Toy-to-Wilson Overclaims, Certified Stale Constants in Three Weighted-Coherence Notes

## Summary

This note gives (1) a proof-theoretic scope-ceiling theorem for public Yang-Mills candidate claims, (2) an independent snapshot audit of the public-candidate corpus for toy-to-Wilson overclaims and withdrawn public-errata constants, and (3) certified stale-constant counterexamples in three live weighted-coherence public notes, with exact line locks and independently re-derived corrections.

**Bottom line.** The scope and overclaim screen is clean: across 2,218 readable public-candidate packages in the recorded snapshot (3,717 files; 658 packages from the current wave in 440 slots), there are **zero confirmed toy-to-Wilson overclaims** and **zero unnegated model-to-Wilson promotions**. The published `ERRATA.md` baseline has **zero live withdrawn constants** presented as current (103 occurrences are all erratum-, audit-, or convention-aware). However, the stale-constant screen is **not** clean: three live public notes from the current wave still carry pre-correction weighted-coherence constants (`n'^2(n'+2)^2`, `7/576`, `5/384`, and the factor-2 stale rate constants `3alpha_D/(8n^2)`, `5alpha_D/(8n^2)`). Exact geometry enumeration and rational arithmetic give the corrected values `n'^2(n'+1)(n'+3)`, `1/80`, `3/224`, `sup W/beta_W^2 = 3/224`, and rate coefficients `3alpha_D/(4n^2)` BASE / `5alpha_D/(4n^2)` SITE. A separate wording erratum in a consumer note calls the finite-volume E-equivalence a "mass-gap equivalence"; it is corrected as a wording/quantifier erratum, not an overclaim of a Wilson theorem. No uniform-lattice or continuum 4D SU(2) Wilson result is proved, refuted, or promoted; all open actual-Wilson targets remain open.

## 1. Scope-Ceiling Theorem

Assign each public claim a scope class: **S0** non-actual/model class (2D/3D, finite group, reduced finite-dimensional chart, product-Gaussian/testbed, toy, external comparator); **S1** actual 4D SU(2) Wilson on a fixed finite torus or fixed spatial slice, at fixed or all finite coupling with constants allowed to depend on volume and coupling; **S2** actual 4D SU(2) Wilson uniform lattice estimate over all legal tori and/or couplings/scales (e.g. tuned-box bound, uniform diagonal split inequality with summable excess, uniform step invariance, UV transfer); **S3** actual 4D SU(2) Wilson continuum existence, OS/Wightman reconstruction, mass gap, or uniqueness. Scope total order: S0 < S1 < S2 < S3.

A finite derivation uses rules:
- **R1 Native assertion:** carries its native scope; exact finite algebra/geometry is S0 unless about an actual-Wilson finite-volume object (then S1).
- **R2 Instantiation:** a general theorem instantiated with hypotheses verified for actual Wilson inherits the minimum scope of the verified hypotheses; volume- or coupling-dependent constants verify S1 only and do not yield S2.
- **R3 Composition:** the conclusion's scope is the minimum over premises, and its label is at most the weakest premise label.
- **R4 Bridge rule:** scope may rise from S0/S1 to S2/S3 only through an explicitly named, non-circular, fully discharged bridge lemma whose own closure already has the target scope. Naming an OPEN bridge gives at most a conditional claim with that open leaf listed.
- **R5 Open leaf:** any OPEN premise forces label at most PROVED-CONDITIONAL and effective scope at most that premise's target scope; the missing hypotheses must be listed.

**Theorem (Scope Ceiling).** For any finite derivation under R1-R5, the maximal scope class at which the conclusion may be asserted is the minimum scope class over its closure, unless a named non-circular bridge of at least the target scope discharges every S0/S1 leaf used. In particular: (i) a closure containing only S0/S1 leaves without an S2/S3 bridge cannot yield an unconditional S2/S3 actual-Wilson claim; (ii) an OPEN leaf forbids a PROVED label and requires the minimal missing-bridge set to be stated; (iii) a stale constant makes the claim false as written even if its scope label is correct.

**Proof.** Structural induction on derivation height. Base leaves satisfy the statement by definition. For R1 it is immediate; R2 and R3 compute a minimum over premise scopes and labels, preserving the bound; R4 includes any named bridge in the closure and forbids circular self-discharge, keeping induction well-founded; R5 applies the open-leaf ceiling directly. Every rule preserves the minimum-scope bound. QED.

**Sharpness.** S1 is attained by genuine actual finite-volume Wilson theorems: a bounded-density gap lemma (`rho in [m,M]`, constants `2(M/m)^2`) verifies its hypotheses on every fixed Wilson torus with `M/m = exp(2 beta_W P)`, giving a proved fixed-torus estimate, but its constants grow like `exp(24 beta_W M^4)`, so S2 is not reached without a new uniform bridge. S0 cannot reach S2/S3 by R1-R3: product Haar or finite/model classes can satisfy algebraic premises such as the split inequality with constants 1 without yielding a nontrivial actual-Wilson continuum limit; the bridge rule is therefore necessary.

## 2. Snapshot Audit Results

Read-only audit of every readable public-candidate package in the inbox plus the published `ERRATA.md`, `STATUS.md`, and `RESULTS.md` baseline:

- Snapshot: 2,230 inbox directories, 2,218 packages, 3,717 files, 57,351,986 bytes, 0 missing packaged files, 0 SHA-256 mismatches against manifests. Waves: 203 / 706 / 651 / 658 packages; current wave 658 packages in 440 unique slots.
- Scope screen: a negation- and qualifier-aware screen flags affirmative strong-claim + actual-Wilson/continuum/mass-gap sentences; a second detector catches unnegated toy/model-to-Wilson constructions. 309 sentences (150 slots; 94 in the current wave) were flagged by the conservative rule and all resolved as finite-volume/fixed-slice/fixed-torus, conditional, model/testbed, or negated-disclaimer statements. Promotion hits: 0. Confirmed terminal overclaims: 0. Mutation controls verify affirmative synthetic overclaims and toy-to-Wilson promotions fire the detectors, while negated disclaimers do not.
- Published-errata baseline screen: 13 withdrawn/corrected tokens or patterns from `ERRATA.md` were checked. 103 occurrences, 103 erratum/convention/audit-aware, 0 live presented as current. In particular `8.944419` appears only in audit scripts computing `log(7/q*)` beside the valid `6.998509`; `10.882796` appears as the non-periodic Weyl-alcove harmonic oscillation `2 sqrt(3) pi`, explicitly contrasted with the period-`pi` cell value `sqrt(3) pi = 5.441398` and one-loop `2.066494`.
- Cross-note stale screen: 226 occurrences of the weighted-coherence stale rules; 108 are explicit erratum/referee/published-vs-corrected comparisons or audit locks; **118 occurrences (99 unique note-file-line-token records) are live unacknowledged stale values in exactly three public notes** (sections 3-4).
- Exact checks: 40 PASS / 0 FAIL (differential rational arithmetic, anchor enumeration, monotonicity, rate-budget identity, stale-token and overclaim mutation tests, corrupted-constant rejection tests).

## 3. Certified Stale Weighted-Coherence Constants

The correction package notes that the finite-`n'` weighted-coherence coefficients had used the cube count touching any loop vertex (`n'^2(n'+2)^2`) instead of the number of fine-link base anchors (`n'^2(n'+1)(n'+3)`). We independently enumerate anchors `x in Z^4` with `x_i <= p_i < x_i + n'` for the seven positive-direction fine-link bases of the coarse-plaquette trial and for the four loop vertices:

| `n'` | 7 fine-link bases (correct `N_touch`) | `n'^2(n'+1)(n'+3)` | 4 loop vertices (stale) | `n'^2(n'+2)^2` |
|---:|---:|---:|---:|---:|
| 2 | 60 | 60 | 64 | 64 |
| 3 | 216 | 216 | 225 | 225 |
| 4 | **560** | 560 | **576** | 576 |
| 5 | 1200 | 1200 | 1225 | 1225 |
| 6 | 2268 | 2268 | 2304 | 2304 |
| 7 | 3920 | 3920 | 3969 | 3969 |

The stale count exceeds the correct count by exactly `n'^2`.

With the corrected `N_touch = n'^2(n'+1)(n'+3)`:
- `L(g_P;beta_W) = beta_W^2 (5n'+8)/[16 n'(n'+1)(n'+3)] + O(beta_W^3)`; at `n'=4`: `1/80` (stale `7/576`).
- `W(g_P;beta_W) = beta_W^2 (7n'^2+8)/[16 n'^2(n'+1)(n'+3)] + O(beta_W^3)`; at `n'=4`: `3/224` (stale `5/384`); at `n'=6`: `65/9072` (stale `65/9216`).
- `W = (7n'^2+8)/(16 N_touch)` exactly; `W_1(n')` is strictly decreasing for even `n'>=4`, so `sup W/beta_W^2 = 3/224` at `n'=4` (stale `5/384`).
- `R_coh^(1)(n') = n'(7n'^2+8)/(5n'+8)` and limits `7/5, 5/16, 7/16` are unchanged (`R_coh^(1)(4)=120/7`).
- First-order `p=2` rate budget from `R_coh^(1) <= 3 n'^2` BASE (`5 n'^2` SITE), `L<=1`, `n'=2n`, `kappa <= alpha_D R_coh L / n'^4`: `kappa <= 3 alpha_D/(4n^2)` BASE and `5 alpha_D/(4n^2)` SITE. The stale `3 alpha_D/(8n^2)`, `5 alpha_D/(8n^2)` are smaller by exactly a factor 2 (testbed-only `L<=1/2` or misapplied `C n'^3` constants `C=3/2, 5/2` at `p=2`).

### Live affected public notes (line locks in the packaged copies)

1. **"Actual-Wilson weighted coherence at leading order, weighted common-mode obstruction, and seam/touch arithmetic"** (79 unique live records):
   - Note (`W51_WEIGHTED_COHERENCE_ACTUAL_WILSON.md`): lines 7, 9, 10, 11, 16, 68, 75, 76, 81, 90, 91, 93, 129 carry `N_touch=n'^2(n'+2)^2`, stale `L,W` formulas, `7/576`, `5/384`, and `sup = 5/384`.
   - Checker (`w51_weighted_coherence_checks.py`): lines 96, 113, 139, 180, 184, 186, 192, 193 encode and assert the stale counts/coefficients.
   - Log (`w51_weighted_coherence_checks.log`): lines 9-39 assert `64 = n'^2(n'+2)^2` through `2304 = n'^2(n'+2)^2`; line 87 prints `7/576`, `5/384`; lines 115-116 pass the stale locks.
2. **"Coupled-channel transport closure and actual-Wilson disjoint-seam breach"** (17 unique live records):
   - Note (`COUPLED_CHANNEL_TRANSPORT_WILSON_SEAM.md`): lines 21, 24, 62, 63, 64 use `N_touch=n'^2(n'+2)^2` and the stale `L`, `R_w`, `W_op` formulas as a proved leading-order input.
   - Log (`COUPLED_CHANNEL_TRANSPORT_CHECKS.log`): line 155 `PASS ... L1=7/576 report=5/384`.
3. **"Coherence consumer contract v3: repaired weighted constants, first-order Wilson scope, and H2/mass-gap/E statements"** (22 unique live records):
   - Note (`COHERENCE_CONSUMER_CONTRACT_V3.md`): line 9 states the stale `p=2` rate map (`3 alpha_D/(8n^2)` BASE, `5 alpha_D/(8n^2)` SITE).
   - Checker (`coherence_consumer_checks_v3.py`): line 342 expects the stale rate log; line 375 asserts `7/576`, `5/384` and `(n+2)^2`; line 659 repeats `3/8 BASE, 5/8 SITE`.
   - Log (`coherence_consumer_checks_v3.log`): lines 33-35 stale rate log; lines 38, 43 pass `7/576`, `5/384`.
   - Registry (`coherence_consumer_registry_v3.json`): line 41 entry C5 repeats `(3/8 BASE, 5/8 SITE)`.

These notes remain live and unwithdrawn; none of the recorded occurrences has a local correction/erratum cue. The corrections are exact and local: replace the touch count/formulas/values and rerun the packaged checks; no theorem or scope upgrade is involved.

## 4. Wording Erratum: "Mass-Gap Equivalence" and Superseded Baseline

A live consumer note ("Consumer contract for E, mass gap and H2: graph-derived theorem and constant sheet with overclaim corrections", `E_MASS_GAP_H2_CONSUMER_CONTRACT_V3.md`) has:
- line 22: "single-cubic-torus mass-gap equivalence";
- line 84: heading "2.5 Mass-gap equivalence";
- line 94: describes `m_*^imp = varpi/(16 e^2 ell)` as "superseding `m_* = 16 varpi/(625 e^2 ell)` with exact factor `625/256`";
- line 107: "Compressed frontiers and superseded constant ... `m_* = 16 varpi/(625 e^2 ell)` to `m_*^imp = varpi/(16 e^2 ell)`".

**ERRATUM (scope wording/quantifier, not a toy-to-Wilson proof claim).** The proved equivalence `(E) <=> (B_*(x))` for `x in [delta_10^max, x_W1]` (under quoted external Smith inputs) is a finite-volume E-equivalence / torus contract, never `mass gap <=> B_*` or a mass-gap equivalence. Retain `m_* = 16 varpi/(625 e^2 ell)` as the always-valid baseline for arbitrary sequences `n_k`; `m_*^imp = varpi/(16 e^2 ell)` is the improved branch only when `n_k -> infinity` (automatic for the dyadic tower `n_k = 2^k n_0`, `n_0 >= 2`). The note itself marks actual 4D SU(2) Wilson OPEN and warns not to cite `m_*^imp` as an actual-Wilson mass gap, so this is a heading/constant-wording correction, not an overclaim of a Wilson theorem.

## 5. Limits and Reproducibility

- The scope screen is a conservative syntactic detector plus review, not a proof assistant; the Scope-Ceiling Theorem is the semantic backstop.
- The snapshot is live and grows under concurrent integration; counts and SHA-256 pins are exact for the recorded snapshot (`2026-12-24T04:29:26Z`). Packages without a readable manifest (12) were skipped and counted, not audited.
- The corrected constants are independently re-derived by exact anchor enumeration and rational arithmetic; no authority is taken on faith from the correction notes.
- Pure Python 3 standard-library checker, deterministic apart from snapshot membership/timestamp, 40 PASS / 0 FAIL, including mutation/corruption self-tests; no repository files were modified by the audit.
- No uniform-lattice or continuum 4D SU(2) Wilson theorem, counterexample, or Clay claim is made; all actual-Wilson open targets remain open.

## 6. Consumer Actions

1. Require correction of the three weighted-coherence public notes (section 3) and rerun their packaged checks before display/merge; the stale leading-order coefficient claims are false as printed.
2. Correct the "mass-gap equivalence" heading/wording and add the `n_k -> infinity` branch qualifier wherever `m_*^imp` is quoted in the consumer note (section 4).
3. Keep the scope firewall: finite-volume/fixed-slice actual-Wilson theorems remain finite-volume; no model-class or fixed-volume result is promoted to a uniform or continuum Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
