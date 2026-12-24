# Corrected Series, Public Errata Register, and Consumer Constants Card for the Exact Series / Borel / H2 Chain

## Integrator card

- **One-line public summary:** The public "full beta^18 / complete cost<=18 jet" series and the formalized beta^16/beta^18 constants are boundary-support-only values superseded by the attached even-spin counterexample; the corrected cost<=16 series and Borel jet are recorded here, together with the public errata register, CSV audit, and the consumer-ready scope card for E, mass gap, H2, O4c, and the block-averaging route.
- **Exact claims and labels:**
  1. `ERRATUM` / `COUNTEREXAMPLE` (finite spin-network series): the old boundary-support (`partial S = B0`) expansion omits connected odd-spin supports decorated by even-spin faces with nonzero mod-2 boundary. The nine known missing monomials (costs 10, 14, 16) change beta^10 from `509/1105920` to `1153/2211840`, beta^12 to `-185797/849346560`, beta^14 to `1692667/11890851840`, beta^16 from `-3427667/11415217766400` to `+51396613/11415217766400` (sign flip), and the cost<=16 Borel leading log from `-8,372,560/pi` to `-10,477,264/pi`. Every public report, index entry, Lean declaration, or results entry that calls the old values "full beta^18", "complete beta^18", or "complete cost<=18 jet" is stale.
  2. `PROVED` (exact rational recomputation; beta^10/beta^12 exhaustive, beta^14/beta^16 connected-odd supports with residual disconnected-component caveat) corrected cost<=16 series `beta^10..beta^16` as above, plus cost<=16-only coefficient of beta^18 `-3455397773/136982613196800` and, including the area-18 all-fundamental leading term, `-8580682517/547930452787200` (still missing the unenumerated cost-18 even-spin insertions).
  3. `PROVED` (exact formal Borel algebra, same series caveat) corrected cost<=16 `t=2` jet: `Q0=-10,477,264`, `Q1=-457,158,936`, `Q2=-4,768,567,617`, `G0=342,938`, `G1=-8,234,652`, `E_u/(2C_log)=57,144,867/2,619,316=21.8167136...`, leading lateral amplitude `2|Q0|=20,954,528`. Corrected-partial cost<=18 (all old-support cost<=18 terms plus the known cost<=16 missing sector): `Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597`, `G0=1,000,234`, `G1=-25,981,644`; complete cost<=18 jet remains `OPEN`.
  4. `PROVED` (finite exact enumeration/algebra): `c_*=3*pi^2/11=2.691710291206...>2`; dyadic slope `s=log(2)/c_*=0.257511806833...`; `1-2/c_*=0.256977986623...`; dyadic excess at `k=40` is `2^(40(1-2/c_*))=1242.5769...`. The termwise graph/character Borel expansion cannot give a uniform lateral Borel-Laplace remainder with rate `c_r>c_*`.
  5. `PROVED` finite / `OPEN` general: area<=18 connected supports `122,029` (`1,16,96,308,3424,16568,101616`), area-18 amplitude sum `41081/16384` with 128 negative Möbius supports (`-1/262144` each, 4 orbits of 32), edge-manifold finite scan `576 = 572 positive + 4 negative` (0 mismatches); closed-support positivity and all-area sign theorem `OPEN`. Legal-torus action-2 exclusions are finite-channel only (`{0,pi}` central real, constant link, constant abelian flux, lifted nonlegal `(2,2,1,1)`); general `2 in V_crit(L)` and nonlinear H2 convolution collisions `OPEN`.
  6. `PROVED-CONDITIONAL`: legal-torus H2 `t=2` cancellation follows from named unproved hypotheses (C1) no physical pushforward singularity at `a=2` in the bifurcation sense, (C2) analyticity of the full nonlinear Borel expression near `2`, and (B0) zero-mode/log separation. None is proved for the actual Wilson measure.
  7. `OPEN`: full beta^18, complete cost<=18 connected-odd Borel-Stokes jet and Stokes jump, all-area/all-spin Borel cancellation/persistence, closed-support lattice positivity, and every actual 4D SU(2) Wilson E / mass gap / H2 / O4c / block-averaging-route / existence / Clay statement.
- **Scope:** exact finite strong-coupling spin-network series, finite support/orbit/sign data, formal Borel algebra, and a public-archive errata/scope audit. Nothing here is an actual 4D SU(2) Wilson theorem.
- **Key constants:** corrected cost<=16 `(Q0,Q1,Q2)=(-10,477,264, -457,158,936, -4,768,567,617)`; missing cost<=16 `Delta Q=(-2,104,704, -96,880,704, -1,064,856,696)`; old boundary-support cost<=16 `(-8,372,560, -360,278,232, -3,703,710,921)`; old boundary-support cost<=18 `(-32,035,216, -1,531,579,704, -17,612,915,901)`; corrected-partial cost<=18 `(-34,139,920, -1,628,460,408, -18,677,772,597)`; `c_*=3*pi^2/11`.
- **Files:** `audit_l8.py` -> `audit_l8.log` (pure Python 3 stdlib, exact `Fraction`, `AUDIT_L8 PASS`), `audit_l8_summary.json`, `public_errata_register.csv`, `public_stale_hits.csv`, `REPORT.md`, `CLAIM.md`.
- **Opening exploited:** the certified-series counterexample (missing even-spin sector) confronted with the published boundary-support beta^16/beta^18, cost<=18/20, and Borel-jet reports and the formalized C09 Lean core; plus the earlier stale `-5008/pi` and old orbit-CSV erratum lineage.
- **Ledger item moved:** C17-L8 (bridge/errata/public CSV audit and no toy-to-Wilson leak) moved from OPEN/in-progress to closed: public errata register, CSV mismatch audit, scope-leak findings, and consumer card delivered. C17-L7 (Borel/legal-torus consequences for actual-Wilson H2/O4c/block-averaging) remains OPEN on actual Wilson, with its consumer-ready theorem statements and constants supplied in section 4.

---

## 1. Opening -> result -> ledger status change

The certified-series audit's missing even-spin counterexample shows the published boundary-support expansion is not the connected-odd coarse activity from beta^10 onward. A snapshot scan of 932 text files in the public archive finds **zero** occurrences of any corrected value (`1153/2211840`, `185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`, `-3455397773/136982613196800`, `-8580682517/547930452787200`, `10,477,264`, `457,158,936`, `4,768,567,617`, `34,139,920`) and no even-spin supersession in `ERRATA.md`; meanwhile the old boundary-support constants occur across 40 public files (e.g. the old beta^16 string alone in 103 lines), including the formalized Lean core. The result is the errata register in section 3 plus the consumer card in section 4. No public file was edited (out of lane).

## 2. Independent exact recomputation

`audit_l8.py` re-derives the Bessel ratios `rho_{n/2}=(n+1)I_{n+1}/I_1` from the defining series, sums the old boundary-support terms and the nine missing monomials, and independently implements the exact product-rule Borel jet at `t=2`. All assertions pass (`audit_l8.log`, `AUDIT_L8 PASS`).

| power | old boundary-support | missing even-spin | corrected connected-odd |
|---:|---:|---:|---:|
| 10 | `509/1105920` | `+1/16384` | `1153/2211840` |
| 12 | `-165277/849346560` | `-19/786432` | `-185797/849346560` |
| 14 | `1515833/11890851840` | `+12631/849346560` | `1692667/11890851840` |
| 16 | `-3427667/11415217766400` | `+65267/13589544960` | `+51396613/11415217766400` |
| 18 (cost<=16 only) | `-2733896513/136982613196800` | `-12025021/2283043553280` | `-3455397773/136982613196800` |
| 18 (incl. area-18 leading `41081/2^32`) | `-5694677477/547930452787200` | same | `-8580682517/547930452787200` |

`beta^4,beta^6,beta^8` are unchanged (`1/128`, `-1/768`, `1/1536`). The beta^18 row is partial: cost-18 missing even-spin insertions were never enumerated. beta^10/beta^12 corrections are exhaustive; beta^14/beta^16 are exhaustive over connected odd supports with the documented residual disconnected closed-component caveat at cost>=14.

Borel jet `Q_N=pi*A_N` in `B f(t)=sum_N A_N u^N log u + analytic`, `u=1-t/2`:

| object | `Q0` | `Q1` | `Q2` | `G0` | `G1` |
|---|---:|---:|---:|---:|---:|
| old boundary-support cost<=16 | -8,372,560 | -360,278,232 | -3,703,710,921 | 266,042 | -6,316,284 |
| old boundary-support cost<=18 | -32,035,216 | -1,531,579,704 | -17,612,915,901 | 923,338 | -24,063,276 |
| missing even-spin cost<=16 | -2,104,704 | -96,880,704 | -1,064,856,696 | 76,896 | -1,918,368 |
| **corrected cost<=16** | **-10,477,264** | **-457,158,936** | **-4,768,567,617** | **342,938** | **-8,234,652** |
| corrected-partial cost<=18 | -34,139,920 | -1,628,460,408 | -18,677,772,597 | 1,000,234 | -25,981,644 |

All nine missing monomials have strictly negative `Q0,Q1,Q2`; the known corrections are sign-aligned and create no finite-order cancellation. The old cost<=16 and old cost<=18 jets remain exact statements about the boundary-support expansion only.

## 3. Public errata and overclaim register

### 3.1 Old-support "full/complete" claims superseded

Exact per-line hits are in `public_stale_hits.csv`; curated findings are in `public_errata_register.csv`. Counts below are old-token line counts per file at the audit snapshot.

| public file | old-token lines | representative stale claims | required correction |
|---|---:|---|---|
| `research/COST18_COMPLETENESS_BETA18_BOREL_JET.md` | 11 | title/L7 "full beta^18"; L10-13 old series; L33-35 old cumulative `-32,035,216/pi`; L45 re-confirms old beta^16 | retitle/relabel boundary-support-only; insert corrected-partial series and jet; state cost-18 even-spin `OPEN` |
| `research/EXACT_SERIES18.md` | 9 | L1 "complete beta^18"; L26-41 old beta^18 and old beta^16 re-confirmation; L59 old `-8372560/pi` | add erratum header; relabel "complete" as boundary-support; link corrected values |
| `research/EXACT_BETA18_BOREL_COST18_AUDIT.md` | 18 | complete beta^18 and cost-18 mixed emptiness on old support; old Borel constants | add erratum: cost-18 missing even-spin sector not enumerated; old beta^18 incomplete |
| `research/AREA18_SERIES_BOREL.md` | 8 | old beta^18 and cost-18 cumulative; "complete beta^18" | add erratum pointer; keep surviving area-18 census/Mobius content |
| `research/AREA18_SERIES_BOREL_143.md` | 9 | old beta^16/beta^18 and cost-18 Borel cumulative | add erratum pointer |
| `research/AREA18_SERIES_BOREL_SYNTHESIS.md` | 5 | L17 old beta^18; L19/L42 old cost-18 cumulative | add erratum pointer |
| `research/NEGATIVE_AREA18_AND_BETA18.md` | 10 | old beta^18 and cumulative `-32,035,216` | add erratum; negative-Mobius data survive |
| `research/W38_C09_EXACT_SERIES_BOREL.md` | 10 | old beta^16 ledger and `-8372560/pi` | add erratum pointer; beta<=12 values also superseded from beta^10 |
| `research/W38_C09_BOREL_STOKES_TRANSFER.md` | 5 | L10-39, L95, L138: old cost<=16 jet `-8,372,560/pi`, descendants, lateral jump `16,745,120` | add erratum: corrected `-10,477,264/pi`; descendants and jump must be recomputed; unbounded level-set theorem survives |
| `research/BOREL_T2_JET_AND_LEGAL_TORUS_U1.md` | 9 | L19-L37,L78,L96,L106,L108,L152,L162: full `t=2` singular jet for old polynomial | label boundary-support-only; superseded by corrected jet |
| `research/BOREL_CLOSURE_LEGAL_TORUS_AUDIT.md` | 5 | L14 "inherited constants confirmed without correction"; L41 old cumulative | add erratum supersession |
| `lean/YM/C09CORE/C09Core.lean` | 9 | L131-L136 `beta10`,`beta12`,`beta14`,`beta16_full`,`beta18_partial`; L144-L151 `beta18_full`,`beta16_decomposition`; L175-L185 old cumulative `8,372,560`/`32,035,216`; L204 `C_old=-5008` | kernel proofs remain valid for the encoded boundary-support polynomial; rename/annotate as boundary-support-only and add corrected companion theorems or supersession note in the module docstring |
| `RESULTS.md` | 20 | L167, L278-L285, L502, L525: old beta^16 and `-8372560/pi` entries stated as current | add supersession note to affected lines and Recent additions |
| `research/INDEX.md` | 7 (+ historical rows) | L184-185, L298, L302, L550-L556, L558, L561, L563: summaries say "complete beta^18", "full beta18 closure", old beta^16 | update summaries to boundary-support / superseded and point to corrected card |
| `research/W38_C09_F2_RERUN_SERIES_BOREL.md` | 1+ | L40 old cost<=16 Borel constant | add erratum pointer |
| public legacy verification script (`research/`, beta^16 check at L405-406) | 2 | L405-406 asserts old beta^16 | mark check superseded; corrected check is `51396613/11415217766400` |
| `research/CONSTRUCTIVE_RG_BRIDGE_ENVELOPE_AND_BETA10_CUMULANT.md` | 1 | L106 beta^10 completeness argument claims a lone even-spin face has two degree-1 links; the attached even-spin face has none | add erratum: minimal cost-10 even-spin sector is nonzero and changes beta^10 |
| `research/BOREL_CANCELLATION.md` | 1 | L10 stale `224R^10`/`-5008/pi`; L14 "exact 4D t=2 branch is absent/cancels" | replace L10 with `672R^10`/`-13968/pi`; narrow L14 to the classified real `{0,pi}` channels, with complex/noncentral/convolution `OPEN` |
| `ERRATA.md` | 0 series-sector entries | no mention of even-spin faces or corrected beta^10/beta^16/Borel constants | add a spin-network series entry with the table from section 2 |

Pending integration-queue series reports (cost-18 jet, cost-20 mixed families, area-20 completion) must not be published with the old-support "complete beta^18/beta^20" and old-support Borel constants; their surviving parts are the Möbius support topology/signs, cost-20 family C/D amplitudes (`35/216`, `27/1024`), and the area-18/20 support censuses.

### 3.2 CSV audit

- Working orbit table `orbit_amps_16.csv` (433 orbits) vs the certified re-evaluation table (433 orbits): **52 amplitude mismatches**; per-area sums at areas 4,8,10 agree, but areas 12/14/16 give `235/1536`, `1651/1152`, `137023/36864` against corrected `77/512`, `89/64`, `15007/4096` (area-16 total `137023/36864` vs `15007/4096`). Do not promote this file to the public archive; the legacy evaluator fails `integral chi_{1/2}^4=2`.
- Public archive CSV/JSON scan: **zero** old-series-token hits; no public series/orbit CSV exists to patch. Public text `W36Cavalry.lean` L752-759 is a clean historical correction note that explicitly marks `235/1536` as superseded.

### 3.3 No toy-to-Wilson leak

No public report in this chain claims an actual 4D SU(2) Wilson E / mass-gap / H2 / O4c / existence theorem from finite series, toy worldsheets, or constrained pure-link classes. The overclaims found are internal to finite scope: "full/complete" labels on the boundary-support series, the real-saddle wording at `research/BOREL_CANCELLATION.md:14`, and the beta^10 exhaustion sentence above. Two scope guards are reiterated: (i) `2 notin V_m` in the one-vertex constrained `C_m` toy does not imply legal-torus `2 notin V_crit(L)`; (ii) repaired non-flat finite-group separators are constrained pure-link counterexamples only and do not touch actual Wilson Gibbs measures. Also, on anisotropic legal torus shapes `(79,8,8,8)` a constant-abelian flux action can lie below 2 (`1.9988907565`), so the cubic `>=19.72` flux bound must not be quoted as universal for all legal shapes.

## 4. Consumer-ready theorem statements and constants (E / mass gap / H2 / O4c / block-averaging route)

**Card A (actual Wilson, `OPEN`).** Actual 4D SU(2) Wilson E, mass gap, existence, H2, O4c, and the block-averaging-route targets remain `OPEN`. No constant in this report enters an actual-Wilson bound or counterexample.

**Card B (corrected finite series, `PROVED` for beta^10/beta^12; `PROVED-CONDITIONAL` for beta^14/beta^16/partial beta^18).** Connected-odd one-step coarse activity:
`beta^4 1/128`, `beta^6 -1/768`, `beta^8 1/1536`, `beta^10 1153/2211840`, `beta^12 -185797/849346560`, `beta^14 1692667/11890851840`, `beta^16 +51396613/11415217766400`; partial beta^18 `-3455397773/136982613196800` (cost<=16 only) or `-8580682517/547930452787200` including area-18 leading. Missing hypotheses for full beta^18: cost-18 missing even-spin insertions and (for the last row) the area-18 mixed corrections beyond the all-fundamental leading term.

**Card C (Borel `t=2` jet and Stokes jump, finite formal algebra).** With `z=1/beta`, `u=1-t/2`, `B f(t)=sum_N A_N u^N log u+analytic`, `Q_N=pi A_N`:
corrected cost<=16 `Q0=-10,477,264`, `Q1=-457,158,936`, `Q2=-4,768,567,617`, `G0=342,938`, `G1=-8,234,652`.
Corrected-partial cost<=18 `Q0=-34,139,920`, `Q1=-1,628,460,408`, `Q2=-18,677,772,597`, `G0=1,000,234`, `G1=-25,981,644`.
Lateral jump for a jet `C_log log u+E_u u log u+...`: `Delta G(beta)=2*pi*i*exp(-2*beta)[C_log - E_u/(2*beta)+O(beta^-2)]`.
Corrected cost<=16: `C_log=Q0/pi`, `E_u=Q1/pi`, `E_u/(2C_log)=57,144,867/2,619,316=21.8167...`, leading `2|Q0|=20,954,528`. Corrected-partial cost<=18: ratio `203,557,551/8,534,980=23.8498...`, leading `2|Q0|=68,279,840`. Old boundary-support values (`Q0=-32,035,216`, ratio `191,447,463/8,008,804`, leading `64,070,432`) are exact only for that expansion and are superseded. Missing hypothesis for an all-in cost<=18 Stokes coefficient: the cost-18 even-spin jet. Full all-order cancellation/persistence remains `OPEN`.

**Card D (legal-torus `t=2` membership).** `PROVED` finite-channel exclusions only: all-central real critical points have action `0` or `>=4` (cube parity forbids one `-I` face); nonlegal `(2,2,1,1)` action-2 saddle lifts to `2 L3 L4 >= 128`; constant-link non-flat actions `>=2L^4>=8192`; constant abelian flux never equals 2 and on cubic `L^4` is `>=19.72` (but anisotropic legal `(79,8,8,8)` can be `1.9988907565`); 2D U(1) flux actions never equal `2/L^2`. `PROVED`: complexified action level sets at every `a in C` are unbounded on every legal torus, so fiber compactness cannot exclude `a=2`; the needed condition is an asymptotic critical/bifurcation value with nonzero Stokes weight. `OPEN`: general noncentral real or complex `2 in V_crit(L)` on the unitary slice, nonlinear H2 convolution coincidences at `2`.

**Card E (finite spin-network sign/topology).** `PROVED` finite: area-18 census `101,616` supports and amplitudes summing `41081/16384`; 128 boundary-`B0` Möbius bands (4 orbits of 32) with amplitude `-1/262144`, `V=22,E=40,F=18`, `chi=0`, giving a `COUNTEREXAMPLE` to positivity over all connected lattice-embeddable boundary-`B0` graph terms. Edge-manifold finite scan areas 4-18: `576` reps, `572` positive/orientable and `4` negative/nonorientable, `0` mismatches. Capping each Möbius band gives positive closed supports (`1/65536`; pair XORs `1/262144` to `1/1024`). `OPEN`: closed-support lattice-embeddable negativity/global positivity and any all-area sign theorem.

**Card F (H2 / mass-gap route transfer constants, `PROVED-CONDITIONAL`).** `c_*=3*pi^2/11=2.691710291206...`; `s=log(2)/c_*=0.257511806833...`; `1-2/c_*=0.256977986623...`; dyadic excess at `k=40`: `2^(40(1-2/c_*))=1242.5769...` (`8x=9940.6155...`). Because `t=2<c_*`, the termwise graph/character Borel transform cannot supply a uniform lateral Borel-Laplace remainder with rate `c_r>c_*`. A non-termwise route requires cancellation of the full `t=2` log or an explicit Stokes coefficient. Legal-torus H2 `t=2` cancellation holds `PROVED-CONDITIONAL` on `(C1)` no physical pushforward singularity at `a=2` in the bifurcation sense, `(C2)` neighborhood analyticity of the full nonlinear Borel expression (no convolution accumulation), `(B0)` zero-mode/log separation; all three are unproved for actual Wilson.

**Card G (O4c and block-averaging route).** Unchanged and `OPEN` for actual Wilson. Finite-group/constrained-class separator counterexamples (including the repaired non-flat separator requiring generating rank `d(G)<=3L0^4`) are non-transferable to actual Wilson; no C17 finite-series constant supplies an O4c, H2, or block-averaging estimate.

## 5. Reproduction, scope, and credits

`audit_l8.py` (pure Python 3 stdlib, exact `Fraction`) writes `audit_l8.log`, `audit_l8_summary.json`, `public_errata_register.csv`, `public_stale_hits.csv`; final line `AUDIT_L8 PASS`. Sections: (1) Bessel-ratio series and corrected coefficients; (2) independent exact Borel jet and descendant arithmetic; (3) public/working stale-constant scan, CSV mismatch audit, scope findings; (4) transfer constants. Read-only inputs: certified series audit tables (`missing_monomial_sums.json`, `allhalf_orbits.csv`, `series_corrected.csv`), the previous stale-CSV re-evaluation, the public archive, and the campaign adjudication constants; no sibling code imported. All arithmetic is exact rational; no external 4D theorem is used.

**Final labels:** `ERRATUM`/`COUNTEREXAMPLE` for the boundary-support-only "full/complete beta^18" and cost<=18/20 claims and for the stale beta^16/beta^18 Lean names and old orbit CSV; `PROVED` for exact recomputation of corrected series/jet arithmetic and finite area-18/Mobius/edge-manifold data; `PROVED-CONDITIONAL` for corrected cost<=16 (and connected-odd caveat) series/Borel/no-cancellation and the legal-torus H2 route; `OPEN` for full beta^18, complete cost<=18 jet, general legal-torus `2 in V_crit`, closed-support positivity, all-order Borel cancellation, and every actual 4D SU(2) Wilson E / mass-gap / H2 / O4c / block-averaging-route statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
