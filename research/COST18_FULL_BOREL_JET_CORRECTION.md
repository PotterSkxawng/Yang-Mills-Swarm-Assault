# Corrected cost-18 even-spin sector, full β^18 coefficient, and full cost≤18 Borel-Stokes jet

## Integrator card

- **Exact claims / labels:**
  1. **`ERRATUM` / `COUNTEREXAMPLE` to an unfiled draft census (exact finite arithmetic).** The draft cost-18 aggregation over 393 connected pair orbits (20,528 supports) omitted the 4 connected orbits (144 supports) produced by its own disconnected-odd-component (odd support + closed odd cube bubble bridged by even-spin faces) search. Those 4 orbits contribute exactly `1/216` to the monomial `ρ_{1/2}^{10} ρ_1^4` (two orbits, sizes 32 and 16, each amplitude `1/10368`; supports 48) and `0` to `ρ_{1/2}^{16} ρ_1` (two orbits, sizes 64 and 32, amplitudes `0`; supports 96). The draft value `-7963769717/547930452787200` for β^18 is therefore replaced by the corrected value below.
  2. **`PROVED` (certified exact rational computation, finite scope).** Full corrected connected-odd cost-18 aggregate (397 orbits, 20,672 supports): `ρ_{1/2}^8 ρ_1^5 = 10/243` (448 supports), `ρ_{1/2}^{10} ρ_1^4 = 29/1296` (240), `ρ_{1/2}^{12} ρ_1^3 = 7/1152` (112), `ρ_{1/2}^{14} ρ_1^2 = 3/32` (2304), `ρ_{1/2}^{16} ρ_1 = 275/512` (17,568). Cost-18 leading-log numerator `K_18 = 3,860,480` (connected 3,852,800 + disconnected odd-bubble 7,680); leading β^18 contribution `36757/32614907904`. Full corrected connected-odd coefficient:
     `[β^18] E_c1 = -7963164917/547930452787200` (old-support `-5694677477/547930452787200` + corrected cost≤16 tail `-12025021/2283043553280` + cost-18 `36757/32614907904`), with β^10…β^16 unchanged.
  3. **`PROVED` (certified exact Borel-Stokes jet, finite scope).** With `B E(t) = Σ A_N u^N log u + analytic`, `u = 1−t/2`, `Q_N = π A_N`, the full corrected cost≤18 jet is
     `Q = (-38000400, -1831151992, -21234143413, -629276828575/6)`, with large-β analytic jet `G(0+) = 1124746`, `[z]G = -29498956`.
     Cost-18 jet shift: `Q_18 = (-3860480, -202691584, -2556370816, -41130808256/3)`, `ΔG = (124512, -3517312)`. Cumulative leading-log numerator `K = 38,000,400 = 32,035,216 + 2,104,704 + 3,860,480`; all `Q_0…Q_3 < 0`. Lateral Stokes jump is nonzero: leading magnitude `2π|C_log| = 76000800 e^{-2β}`, ratio `E_u/(2C_log) = 228893999/9500100 = 24.0938515384…`; the quadratic truncation `2Q_0 − Q_1 x + Q_2 x^2` has `Q_2 < 0`, discriminant `-3102129929005353536 < 0`, and value `2Q_0 < 0` at `x=0`, hence is strictly negative for every `β>0` (no finite-order sign flip).
  4. **`OPEN`:** all-order resummation/cancellation, exhaustive classification of disconnected odd bubbles beyond the enumerated single-cube-bubble class, legal-torus singularity membership, and every actual 4D SU(2) Wilson / continuum / mass-gap / Clay statement.
- **Scope:** finite 4D SU(2) strong-coupling graph/spin-network formal series and Borel algebra on the local `8^4` lattice. This is a finite perturbative series statement; it is **not** an actual-Wilson, continuum, or mass-gap theorem.
- **Constants:** corrected β^18 `-7963164917/547930452787200`; cost-18 monomial sums `10/243, 29/1296, 7/1152, 3/32, 275/512`; 397 orbits / 20,672 supports; `K_18=3860480`, cumulative `K=38000400`; full jet `Q=(-38000400, -1831151992, -21234143413, -629276828575/6)`, `G0=1124746`, `G1=-29498956`; Stokes ratio `228893999/9500100`; discriminant `-3102129929005353536`; `c_*=3π²/11>2` so `t=2<c_*`.
- **Files:** `verify.py` → `verify.log` (47 PASS / 0 FAIL; exact `Fraction`, pure Python 3 stdlib); `eval_disc_check.py` → `eval_disc_check.log` (4 PASS / 0 FAIL; independent exact spin-network re-evaluation of the 4 disconnected-odd-bubble orbits); `CLAIM.md`, `REPORT.md`, `SOURCES.md` (internal provenance, not for public submission).
- **One-line public summary:** The connected-odd cost≤18 series is corrected by four previously omitted disconnected-odd-bubble orbits, giving exact β^18 `-7963164917/547930452787200` and a certified full cost≤18 Borel-Stokes jet with strictly negative leading log coefficients and a nonzero Stokes jump.
- **Opening exploited:** the unfiled draft cost-18 census (pair-orbit and disconnected-odd-bubble orbit tables, exact evaluator rows and draft aggregation) confronted with the published partial cost≤18 Borel-Stokes jet whose only open leaf was the cost-18 even-spin insertion sector.
- **Ledger item moved:** series/Borel bridge-lemma audit item of the report counterexample/obstruction sweep (stale-constant and finite-series certification lane): the cost-18 even-spin open leaf is answered at exact finite-series level, the draft β^18 value is corrected, and the downstream cost≤18 jet/Stokes constants are delivered with the scope boundary and remaining OPEN leaves explicit.

---

## 1. Opening → result → ledger change

**Opening.** The published corrected cost≤16 Borel-Stokes jet and the partial cost≤18 jet (adding only the old-support area-18 all-half term) left exactly one finite-series obstruction: the cost-18 even-spin insertion census was unfiled. A draft census in the working corpus had produced 393 connected cost-18 pair orbits (20,528 supports) with exact evaluated amplitudes and a draft β^18 value `-7963769717/547930452787200`, plus a separate search over disconnected odd supports (a connected boundary-`B0` odd support plus one closed odd cube bubble, bridged by even-spin faces) yielding 4 connected full-configuration orbits (144 supports). Its aggregation script consumed only the 393-orbit list, silently dropping those 4 orbits.

**Result.** We rebuilt the exact aggregation from the orbit/amplitude tables with `Fraction` arithmetic, confirmed the 393-orbit sums and the omission, added the 4 orbits, independently re-evaluated all 4 orbits with exact spin-network evaluators (`spin_reduce`, with reduced DSU fallback: amplitudes `1/10368, 1/10368, 0, 0`), rebuilt the β-series through β^18 with an independent exact Bessel-ratio `I_{n+1}/I_1` series engine, and recomputed the full cost≤18 Borel-Stokes jet `Q_0…Q_3`, `G_0,G_1` and Stokes invariants with the exact all-order product-rule jet engine. All inherited old-support and cost≤16 corrected constants reproduce exactly; the cost-18 sector changes β^18 and the jet as stated.

**Ledger status change.** The series/Borel audit item moves from "cost-18 even-spin insertion sector OPEN; draft census unfiled/unaudited" to: `PROVED` exact connected-odd cost≤18 monomial sums, corrected β^18, and full cost≤18 Borel-Stokes jet with Stokes sign certificate (finite spin-network scope); `ERRATUM`/`COUNTEREXAMPLE` against the draft's omitted disconnected-odd-bubble sector; `OPEN` for all-order resummation and actual-Wilson targets.

---

## 2. Cost-18 census and omission audit

The draft connected pair-orbit table has 393 cost-18 orbits (20,528 supports), split as `((1,8),(2,5)): 13 orbits/448 supports`, `((1,10),(2,4)): 4/192`, `((1,12),(2,3)): 6/112`, `((1,14),(2,2)): 44/2304`, `((1,16),(2,1)): 326/17,472`. Exact evaluated amplitudes (374 orbits by exact spin reduction, 19 orbits = 864 supports by reduction followed by exact DSU) sum to `10/243, 23/1296, 7/1152, 3/32, 275/512`.

The disconnected-odd-bubble search yields 4 connected full configurations, disjoint from the 393 orbits:

| orbit | area | size | monomial | amplitude | weighted |
|---|---:|---:|---|---:|---:|
| 0 | 14 | 32 | `ρ_{1/2}^{10} ρ_1^4` | `1/10368` | `1/324` |
| 1 | 14 | 16 | `ρ_{1/2}^{10} ρ_1^4` | `1/10368` | `1/648` |
| 2 | 17 | 64 | `ρ_{1/2}^{16} ρ_1` | `0` | `0` |
| 3 | 17 | 32 | `ρ_{1/2}^{16} ρ_1` | `0` | `0` |

They add `1/216 = 6/1296` to `ρ_{1/2}^{10} ρ_1^4` (total `29/1296`, 240 supports) and `0` to `ρ_{1/2}^{16} ρ_1` (total `275/512`, 17,568 supports). Total corrected cost-18: 397 orbits, 20,672 supports.

**β^18 assembly.** Old-support `−5694677477/547930452787200`; corrected cost≤16 tail at β^18 `−12025021/2283043553280`; cost-18 leading coefficient `36757/32614907904` (for a cost-18 monomial of amplitude `A`: `A / (2^18 ∏_n (n!)^{c_n})`). Sum: `−7963164917/547930452787200`; the draft's `−7963769717/547930452787200` differs by exactly `604800/547930452787200 = 1/905969664`, the contribution of the omitted `1/216` on `ρ_{1/2}^{10} ρ_1^4`.

---

## 3. Full corrected cost≤18 Borel-Stokes jet

Using the exact jet recursion for `S_ν(z) = Σ ((ν+1/2)_k (1/2−ν)_k/(k! 2^k)) z^k`, `ρ_{n/2} = (n+1) S_{n+1}/S_1`, and the all-order product rule, every published old-support and corrected cost≤16 constant reproduces exactly: old cost≤16 `Q=(-8372560,-360278232,-3703710921,-32160712089/2)`, `G0=266042,G1=-6316284`; old cost≤18 `Q=(-32035216,-1531579704,-17612915901,-172458078429/2)`, `G0=923338,G1=-24063276`; missing cost≤16 `Q=(-2104704,-96880704,-1064856696,-4940162796)`; partial cost≤18 `Q=(-34139920,-1628460408,-18677772597,-182338404021/2)`, `G0=1000234,G1=-25981644`.

| jet | `Q_0` | `Q_1` | `Q_2` | `Q_3` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|---:|
| corrected cost≤16 | -10477264 | -457158936 | -4768567617 | -42041037681/2 | 342938 | -8234652 |
| corrected partial cost≤18 | -34139920 | -1628460408 | -18677772597 | -182338404021/2 | 1000234 | -25981644 |
| **cost-18 shift (5 monomials, 397 orbits)** | **-3860480** | **-202691584** | **-2556370816** | **-41130808256/3** | **124512** | **-3517312** |
| **full corrected cost≤18** | **-38000400** | **-1831151992** | **-21234143413** | **-629276828575/6** | **1124746** | **-29498956** |

For each cost-18 monomial the leading-log identity `Q_0 = −K`, `K = 2 N_odd A ∏_f (n_f+1)` holds: `40,960 + 37,120 + 16,128 + 387,072 + 3,379,200 = 3,860,480`. Cumulative `K = 38,000,400`; all `Q_0…Q_3 < 0`, so there is no finite-order cancellation.

**Stokes jump.** `ΔG(β) = 2πi e^{-2β}[A_0 − (A_1/2)β^{-1} + (A_2/2)β^{-2} − (3A_3/4)β^{-3} + O(β^{-4})]` with `A_N = Q_N/π`. Leading magnitude `2π|C_log| = 2|Q_0| = 76,000,800 e^{-2β}`; exact ratio `E_u/(2C_log) = Q_1/(2Q_0) = 228893999/9500100 = 24.0938515384…`. The exact quadratic truncation `2Q_0 − Q_1 x + Q_2 x^2` (`x=1/β`) has leading coefficient `Q_2 = -21234143413 < 0`, discriminant `Q_1^2 − 8Q_0Q_2 = -3102129929005353536 < 0`, and value `2Q_0 < 0` at `x=0`; it is therefore strictly negative for all `x ≥ 0`, so no sign flip or cancellation occurs at this finite order. `t=2 < c_* = 3π²/11` (certified by `π>3.1 ⇒ 3π²/11 > 2`).

---

## 4. Independent checks and corruption sensitivity

- **47/47 exact checks pass** in `verify.py` (`verify.log`): census counts and disjointness, exact monomial sums, support counts, cost-18 leading coefficients and `K` identities, independent β-series (`β^4…β^16` old and corrected; β^18 full), full jet reproduction of all inherited constants, `Q_0=−K` per monomial, Stokes ratio, quadratic discriminant, and `c_*>2`.
- **4/4 independent exact spin-network re-evaluations pass** in `eval_disc_check.py` (`eval_disc_check.log`): discs 0,1 evaluated by reduction+DSU (`1/10368` each), discs 2,3 by exact spin reduction (`0`), matching the stored amplitudes.
- **Corruption sensitivity:** omitting the 4-orbit disconnected-odd-bubble sector reproduces the wrong draft β^18 exactly; flipping the sign of disc orbit 0, doubling any cost-18 monomial sum, or shifting `K` by 1 are all detected.
- **Residual caveats:** the 393-orbit connected census and the single-cube-bubble disconnected search are inherited finite enumerations whose internal fusion/boundary checks and exact amplitudes were audited here; a search over additional closed-bubble shapes is not claimed exhaustive. Disconnected closed odd components beyond the enumerated candidates, cost-20 terms, all-order resummation, and all actual 4D SU(2) Wilson / continuum statements remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
