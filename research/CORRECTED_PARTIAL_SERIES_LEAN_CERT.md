# Kernel-Checked Corrected-Partial Strong-Coupling Series and Borel Jet

## Integrator card

- **One-line public summary:** A self-contained Lean 4 kernel certificate proves the exact rational corrected-partial strong-coupling series through beta^18 (and the known-sector beta^20 coefficient) and the corrected cost<=16 Borel jet integers after adding the nine missing even-spin monomials, while flagging the older Lean certificate as the legacy boundary-support expansion only.
- **Exact claims and labels:**
  - `PROVED` (Lean 4 kernel, `import Init` only, axiom-audited): the exact rational series `E_corr = E_legacy(area<=18) + E_missing(cost<=16)` expanded through degree 20 equals the stated coefficient table; its beta^10..beta^18 coefficients are `1153/2211840`, `-185797/849346560`, `1692667/11890851840`, `51396613/11415217766400`, `-8580682517/547930452787200`; the legacy area<=18 table gives beta^18 `-5694677477/547930452787200`; the nine missing monomials give the exact corrections in the table below.
  - `PROVED` (Lean kernel on explicit per-term integer table; per-term values independently re-derived from hypergeometric log coefficients and the Borel product rule in exact rational arithmetic): corrected cost<=16 Borel jet integers `(Q0,Q1,Q2,G0,G1) = (-10477264, -457158936, -4768567617, 342938, -8234652)`, corrected-partial cost<=18 integers `(-34139920, -1628460408, -18677772597, 1000234, -25981644)`, missing shift `(-2104704, -96880704, -1064856696, 76896, -1918368)`, and strict negativity `Q0,Q1,Q2 < 0` at corrected cost<=16 (no finite-order cancellation).
  - `ERRATUM` / statement-fidelity audit (finite series algebra): the earlier kernel certificate for the beta^18 table certifies only the legacy boundary-support expansion; its docstrings and report call it the complete beta^18 coefficient of the one-step character series without that qualifier. Its table equals the legacy boundary-support table exactly and differs from the corrected-partial table at beta^10, beta^12, beta^14, beta^16 and beta^18. The Lean theorem itself remains algebraically true; its interpretation must be restricted to the boundary-support expansion.
  - Precision note: the corrected-partial beta^18 value `-8580682517/547930452787200` includes the legacy area-18 all-half leading term; the cost<=16-only contribution is `-3455397773/136982613196800`, and `-3455397773/136982613196800 + 41081/2^18 = -8580682517/547930452787200`.
  - `OPEN`: full connected-odd beta^18 with cost-18 even-spin insertions and the disconnected closed-component caveat; complete corrected cost<=18 Borel jet; legal-torus general action-2 membership; closed-support positivity; all actual 4D SU(2) Wilson existence, H2, O4c, mass-gap routeI and mass-gap statements.
- **Scope:** exact finite strong-coupling graph/spin-network series and formal Borel algebra on the 8^4 torus. No actual 4D SU(2) Wilson theorem, continuum limit, or mass-gap claim.
- **Key constants:** see tables in sections 2-4. Corrected-partial beta^4..beta^18: `1/128, -1/768, 1/1536, 1153/2211840, -185797/849346560, 1692667/11890851840, 51396613/11415217766400, -8580682517/547930452787200`; known-sector algebraic beta^20 coefficient `313436557951/65751654334464000` (not a full physical beta^20 coefficient).
- **Companion files:** `earlier report.lean`, `earlier report.lean`, `certify.py`, `audit.py`, `compile_lean.sh`, `certificate.json`, `certify.log`, `compile.log`, `axioms.log`, `audit.log`.
- **Opening exploited:** the missing even-spin counterexample and nine monomial amplitudes (costs 10, 14, 16) versus the legacy boundary-support series and its older kernel certificate; the adjudicated corrected-partial cost<=16 baseline.
- **Ledger item moved:** C17-L1 corrected disconnected-odd/connected-odd partial series core; C17-L2 corrected cost<=16 Borel jet integers; C17-L6 machine-checkable exact certificate; C17-L8 statement-fidelity erratum for the legacy kernel module.

---

## 1. What the Lean kernel certificate proves

The Lean 4 module `earlier report.lean` is self-contained with `import Init` only (no Mathlib, no `sorry`, no custom `axiom`, no `native_decide`, no `unsafe`). It implements reduced rational pairs (`Q`), a truncated power-series ring modulo `beta^21`, and the Bessel-ratio generator

`t_{m/2}(beta) = m I_m(beta)/I_1(beta)`, with `t = rho_{1/2}`, `t1 = rho_1`, `t32 = rho_{3/2}`.

The definitions are:

- `old16` = legacy boundary-support terms through area 16 plus cost-16 mixed `A=(10/81) rho_{1/2}^4 rho_1^6` and `B=(3/256) rho_{1/2}^{13} rho_{3/2}`.
- `old18` = `old16` plus legacy area-18 all-half `(41081/16384) rho_{1/2}^{18}`.
- `missing` = the nine missing even-spin monomials of costs 10, 14, 16.
- `corr` = `old18 + missing` (corrected-partial known sectors).

The kernel proves by `decide`:

- `old16_eq_table : old16 = old16Table`;
- `old18_eq_table : old18 = old18Table`;
- `missing_eq_table : missing = missingTable`;
- `corr_eq_table : corr = corrTable`;
- `old18_coeff_18 : [beta^18]old18 = -5694677477/547930452787200`;
- `corr_coeff_18 : [beta^18]corr = -8580682517/547930452787200`;
- `corr_coeff_10_18` (all five corrected-partial coefficients);
- `missing_coeff_10 : [beta^10]missing = 1/16384`.

The Borel core lists explicit per-term quintuples `(Q0,Q1,Q2,G0,G1)` for the legacy cost<=16 terms, the area-18 term and the nine missing terms. The kernel proves the integer sums and signs:

- `corrected16_jet`: sums of `jtOld16 ++ jtMissing` equal `(-10477264, -457158936, -4768567617, 342938, -8234652)`;
- `corrected_partial_jet`: sums with area 18 included equal `(-34139920, -1628460408, -18677772597, 1000234, -25981644)`;
- `missing_jet_shift`: sums of `jtMissing` equal `(-2104704, -96880704, -1064856696, 76896, -1918368)`;
- `corrected16_negative`: the three corrected cost<=16 integers `Q0,Q1,Q2` are strictly negative.

Axiom audit (`earlier report.lean` via `#print axioms`):

- 8 table/coefficient theorems depend only on `[propext, Classical.choice]`;
- 4 integer-sum/sign theorems depend on no axioms;
- no `sorryAx`, no custom axiom, no `native_decide`, no `unsafe`; only option is `maxRecDepth 200000`.

Compilation: `lean` exit code 0, empty error log; artifact SHA-256 recorded in `olean.sha256`.

---

## 2. Exact coefficient tables

### 2.1 Legacy boundary-support expansion (old universe)

| power | old cost<=16 table (area<=16 + mixed A/B) | old area<=18 table |
|---:|---:|---:|
| 4 | `1/128` | `1/128` |
| 6 | `-1/768` | `-1/768` |
| 8 | `1/1536` | `1/1536` |
| 10 | `509/1105920` | `509/1105920` |
| 12 | `-165277/849346560` | `-165277/849346560` |
| 14 | `1515833/11890851840` | `1515833/11890851840` |
| 16 | `-3427667/11415217766400` | `-3427667/11415217766400` |
| 18 | `-2733896513/136982613196800` | `-5694677477/547930452787200` |

The right column is the table certified by the older kernel module; the left column is the legacy cost<=16 truncation.

### 2.2 Nine missing even-spin monomials

| monomial | amplitude sum | cost | beta^10 | beta^12 | beta^14 | beta^16 | beta^18 |
|---|---:|---:|---:|---:|---:|---:|---:|
| `rho_{1/2}^8 rho_1` | `1/8` | 10 | `1/16384` | `-19/786432` | `12631/849346560` | `65267/13589544960` | `-12025021/2283043553280` |
| `rho_{1/2}^{10} rho_1^2` | `1/32` | 14 | | | | | |
| `rho_{1/2}^{12} rho_1` | `9/32` | 14 | | | | | |
| `rho_{1/2}^4 rho_1^5` | `2/81` | 14 | | | | | |
| `rho_{1/2}^{10} rho_1^3` | `1/144` | 16 | | | | | |
| `rho_{1/2}^{12} rho_1^2` | `7/48` | 16 | | | | | |
| `rho_{1/2}^{14} rho_1` | `349/256` | 16 | | | | | |
| `rho_{1/2}^8 rho_1^4` | `1/108` | 16 | | | | | |
| `rho_{1/2}^3 rho_1^5 rho_{3/2}` | `2/81` | 16 | | | | | |
| **total correction** | | | **`1/16384`** | **`-19/786432`** | **`12631/849346560`** | **`65267/13589544960`** | **`-12025021/2283043553280`** |

### 2.3 Corrected-partial connected-odd expansion (known sectors)

| power | corrected-partial coefficient |
|---:|---:|
| 4 | `1/128` |
| 6 | `-1/768` |
| 8 | `1/1536` |
| 10 | `1153/2211840` |
| 12 | `-185797/849346560` |
| 14 | `1692667/11890851840` |
| 16 | `51396613/11415217766400` |
| 18 | `-8580682517/547930452787200` |

Known-sector algebraic beta^20 coefficient of the same truncated sum: `313436557951/65751654334464000`. This number omits the area-20 all-half leading term and cost-18 missing even-spin insertions; it is reported only as a kernel-checked algebraic coefficient, not as a physical beta^20 activity coefficient.

Cost<=16-only beta^18 contribution: `-3455397773/136982613196800`; adding area-18 all-half leading `(41081/16384) * (1/2)^18 = 41081/4294967296` gives the corrected-partial value `-8580682517/547930452787200`.

---

## 3. Exact Borel jet integers

Convention as in the seeds: `z=1/beta`, `u=1-t/2`, `B f(t) = sum A_N u^N log u + analytic`, `Q_N = pi A_N` (rational integer in these totals), and `G0,G1` are the analytic coefficients at `u^0,u^1`.

| object | `Q0` | `Q1` | `Q2` | `G0` | `G1` |
|---|---:|---:|---:|---:|---:|
| legacy cost<=16 | `-8372560` | `-360278232` | `-3703710921` | `266042` | `-6316284` |
| legacy cost<=18 | `-32035216` | `-1531579704` | `-17612915901` | `923338` | `-24063276` |
| missing shift | `-2104704` | `-96880704` | `-1064856696` | `76896` | `-1918368` |
| **corrected cost<=16** | **`-10477264`** | **`-457158936`** | **`-4768567617`** | **`342938`** | **`-8234652`** |
| **corrected-partial (legacy area<=18 + missing)** | **`-34139920`** | **`-1628460408`** | **`-18677772597`** | **`1000234`** | **`-25981644`** |

Stokes ratios `E_u/(2 C_log) = Q1/(2 Q0)`: legacy cost<=18 `191447463/8008804`; corrected cost<=16 `57144867/2619316`; corrected-partial `203557551/8534980`. The corrected cost<=16 log/jet integers are all strictly negative; every known correction pushes `Q0,Q1,Q2` more negative, so there is no finite-order cancellation through the corrected cost<=16 ledger. The cost<=18 leg is partial (missing cost-18 even-spin insertions), and the area-20 / cost-20 ledger requires recomputation on the corrected baseline.

---

## 4. Independent reproducibility and statement-fidelity audit

`certify.py` (pure stdlib `fractions.Fraction`) re-derives everything from definitions without importing any seed code:

1. Bessel-ratio series `rho_{n/2}` through beta^22 from `I_m(beta)/beta^m = sum_k beta^{2k}/(2^{2k+m} k!(k+m)!)` and verifies leading terms `1/2, 1/8, 1/48`.
2. Legacy cost<=16 coefficients, legacy area<=18 beta^18, missing corrections and corrected-partial coefficients, with exact `Fraction` equality assertions (all PASS).
3. Borel jet by independent hypergeometric log coefficients `Q_N(S_nu)` and the all-order product rule; reproduces all five `(Q0,Q1,Q2,G0,G1)` rows above and the three Stokes ratios.
4. Emits `certificate.json` and the Lean tables; all assertions pass (`ALL ASSERTIONS PASS` in `certify.log`).

`audit.py` performs a comment/string-aware hygiene scan of both Lean files: zero banned tokens (`sorry`, `admit`, `axiom`, `native_decide`, `unsafe`, `implemented_by`, `extern`, `opaque`, `partial`, `sorryAx`), core imports exactly `Init`, only `maxRecDepth` option. It parses the Lean rational tables and compares them to the certificate; checks the 12 theorem axiom lines (only `propext`, `Classical.choice` or none); verifies all integer table totals; and executes 4 corruption tests (altered table entry, old beta^18 substituted for corrected, altered Lean table text, altered Borel shift); all 4 are rejected. Final audit: **PASS, 0 failures**.

Statement-fidelity audit findings:

- The older beta^18 kernel module's `EfullTable` parses to exactly the legacy boundary-support table `old18Table` through degree 18 (all 19 entries equal) and differs from the corrected-partial table at beta^10, beta^12, beta^14, beta^16, beta^18.
- Its module docstring calls the result "the completed beta^18 coefficient of the one-step character series" and its report calls it the "complete beta^18 coefficient" without restricting to the legacy boundary-support expansion. The Lean theorem `Efull_eq_table` itself is a correct identity for the defined legacy sum; the defect is the unqualified series interpretation and citation label. Recommended correction: cite that module only as the legacy boundary-support expansion, and cite the present corrected-partial module for the connected-odd correction through the known cost<=16 sectors.
- The earlier beta^16 kernel module and report likewise describe the legacy all-half table as the one-step character series; their table is the legacy table matching the left column of section 2.1.
- Precision note on partial beta^18 naming: reports list both `-3455397773/136982613196800` (cost<=16-only contribution) and `-8580682517/547930452787200` (adding area-18 all-half leading term). Both are exact and related by the identity in section integrator card; they must not be conflated.

---

## 5. Scope limits and remaining OPEN items

- The corrected-partial series is the legacy boundary-support expansion through area 18 plus all nine enumerated missing even-spin monomials of costs 10, 14 and 16. It is not the full connected-odd beta^18 series: cost-18 even-spin insertions were not enumerated, and disconnected closed odd components at cost>=14 remain a residual caveat inherited from the missing-sector enumeration.
- The corrected cost<=18 Borel jet is partial: the legacy cost<=18 contributions plus the known missing cost<=16 shift are exact, but the cost-18 missing even-spin sector is absent. The cost<=20 mixed-family ledger and area-20 all-fundamental sum `A20` are legacy-universe quantities and are not certified here.
- No result here is an actual 4D SU(2) Wilson existence, H2, O4c, mass-gap routeI, mass-gap, or continuum theorem; those remain OPEN.
- Finite exact series/Borel algebra claims are on the 8^4 torus and are labeled as such.

---

## 6. Reproduction

```sh
python3 certify.py          # exact rational recomputation + regenerates Lean core and certificate.json
sh compile_lean.sh          # compiles the Lean core into a local olean and runs #print axioms
python3 audit.py            # hygiene, axioms, table parse, corruption tests, statement-fidelity audit
```

`certify.log` ends `ALL ASSERTIONS PASS`; `compile.log` is empty with Lean exit 0; `axioms.log` lists 12 theorem checks; `audit.log` ends `AUDIT PASS`.

**Final labels:** `PROVED` (Lean 4 kernel / exact rational): corrected-partial coefficient table through beta^18 and known-sector beta^20, legacy table reproduction, missing-monomial table, corrected cost<=16/partial Borel integer totals and negativity. `ERRATUM` / statement-fidelity flag: legacy kernel certificate must be qualified as the boundary-support expansion and superseded for connected-odd coefficients from beta^10 onward. `OPEN`: full beta^18, complete corrected cost<=18 jet, legal-torus general membership, closed-support positivity, and all actual 4D SU(2) Wilson targets.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
