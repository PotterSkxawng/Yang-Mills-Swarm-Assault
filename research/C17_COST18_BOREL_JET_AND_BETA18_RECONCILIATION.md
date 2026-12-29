# Integrator card - Full cost≤18 corrected Borel-Stokes jet, β18 reconciliation, and campaign verdict

- **Exact claims / labels:**
  - `PROVED-CONDITIONAL` (exact rational algebra; conditional on the published cost≤18 monomial amplitude table): the complete corrected connected-odd cost≤18 Borel-Stokes jet through `u^3 log u`, with `Q0 = -38,000,400`, `Q1 = -1,831,151,992`, `Q2 = -21,234,143,413`, `Q3 = -629,276,828,575/6`, `G0 = 1,124,746`, `G1 = -29,498,956`; all four `Q0..Q3 < 0` (no finite-order cancellation); exact Stokes ratio `E_u/(2C_log) = 228,893,999/9,500,100 = 24.093851538405...` and leading lateral magnitude `2π|C_log| = 76,000,800`.
  - `PROVED-CONDITIONAL` (exact algebra reconciliation): full corrected β18 `= -7963164917/547930452787200`, cumulative leading-log numerator `K = 38,000,400`, and the exact resolution of the connected-only partial `-7966457717/547930452787200 + S/2^23` (`S = 10/243`): its difference from the full value is exactly the disconnected-cube contribution `1/(216·2^22)`.
  - `PROVED` finite seed facts accepted into the campaign verdict: area≤18 122,029 supports / 2,197 orbits / `S18 = 41081/16384`; corrected β10-β16 coefficients; 128 area-18 Möbius supports with amplitude `-1/262144`; `COUNTEREXAMPLE` to closed-support positivity via 128 closed connected lattice-embeddable area-32 supports of amplitude `-2^-31` (seed certificate; independent audit pending).
  - `OPEN`: actual 4D SU(2) Wilson existence, mass gap, H2, O4c, Wall-II; higher jet orders `Q4..Q18` (delegated to independent lane); general noncentral `SU(2)/SL(2,C)` legal-torus curvature; all-area closed-support sign classification.
- **Scope:** finite `8^4`-lattice 4D SU(2) strong-coupling graph/spin-network expansion of the one-step `b=2` coarse-plaquette activity, and its formal Borel algebra at `t=2`. No continuum or actual-Wilson theorem is claimed.
- **Constants:** full jet `Q = (-38,000,400, -1,831,151,992, -21,234,143,413, -629,276,828,575/6)`; `G0 = 1,124,746`, `G1 = -29,498,956`; old cost≤18 jet `Q = (-32,035,216, -1,531,579,704, -17,612,915,901, -172,458,078,429/2)`; cost≤16 missing shift `Q = (-2,104,704, -96,880,704, -1,064,856,696, -4,940,162,796)`; new cost-18 shift `Q = (-3,860,480, -202,691,584, -2,556,370,816, -41,130,808,256/3)`; β18 `= -7963164917/547930452787200`; `K = 38,000,400`; area-16 `15007/4096`; area-18 `41081/16384`.
- **Files:** `checks.py` → `checks.log` (26 PASS / 0 FAIL, exact `Fraction` arithmetic); updated campaign ledger, lane board, directives, and dossier.
- **One-line public summary:** Completing the missing cost≤18 even-spin sector yields the exact corrected Borel-Stokes jet (`Q0=-38,000,400`, `Q1=-1,831,151,992`, `Q2=-21,234,143,413`, `Q3=-629,276,828,575/6`, no cancellation), reconciles the full corrected β18 and leading-log numerator `38,000,400`, and certifies the campaign verdict on closed-support negativity and open actual-Wilson targets.
- **Opening exploited:** the corrected connected-odd cost≤18 inventory (397 orbits / 20,672 supports, five exact monomial sums, full β18 and `K`) was available, but the published cost≤18 Borel jet stopped at the corrected-partial stage (`Q0 = -34,139,920`, `Q1 = -1,628,460,408`, `Q2 = -18,677,772,597`, `Q3 = -182,338,404,021/2`) because the cost-18 even-spin insertions had not been quantified at jet level; the connected-only partial β18 also left an unreconciled discrepancy with the full value.
- **Ledger item moved:** cost≤18 Borel-Stokes jet moved from corrected-partial/open to complete through `u^3 log u` with exact `Q0..Q3`, descendants and Stokes ratio (conditional on the published monomial amplitudes); β18 / area-18 reconciliation closed; campaign verdict card updated (closed-support positivity counterexample; legal-torus finite exclusions; actual Wilson OPEN).

---

## 1. Opening → result → ledger status change

The earlier corrected-partial Borel calculation included old boundary-support terms and the nine cost≤16 missing even-spin monomials, but omitted the cost-18 missing even-spin insertions. A later exact enumeration supplied the cost-18 inventory: 397 orbits / 20,672 supports (393 connected-odd plus 4 disconnected-cube orbits) with five exact monomial sums

\[
(1^8,2^5):\frac{10}{243},\quad
(1^{10},2^4):\frac{29}{1296},\quad
(1^{12},2^3):\frac{7}{1152},\quad
(1^{14},2^2):\frac{3}{32},\quad
(1^{16},2^1):\frac{275}{512}.
\]

Evaluating the exact product-rule jet for these five monomials gives the new cost-18 shift and the full corrected jet in the table below. The same monomial ledger reproduces the full corrected β18 and `K`, and explains the connected-only partial discrepancy as the disconnected-cube sector.

Consequently the campaign ledger moves: the cost≤18 Borel-Stokes jet is closed through `u^3 log u` (exact rational algebra, conditional on the enumerated amplitude table); the full β18 / area-18 status is reconciled with the seed enumeration; and the verdict card records the seed closed-support positivity counterexample, finite legal-torus exclusions, and all actual-Wilson targets as `OPEN`.

## 2. Exact Borel-Stokes jet through `u^3 log u`

Conventions: `z = 1/β`, `u = 1 - t/2`, and near `t = 2`,

\[
B f(t) = \sum_{N\ge 0} A_N u^N \log u + \text{analytic},\qquad Q_N := \pi A_N \in \mathbb{Q}.
\]

For `S_ν(z) = Σ_k b_k^{(ν)} z^k` with `b_k^{(ν)} = (ν+1/2)_k(1/2-ν)_k/(k! 2^k)` and `ρ_{n/2} = (n+1)S_{n+1}/S_1`, the log coefficients are `Q_N(S_ν) = (-1)^ν (ν+1/2)_N(1/2-ν)_N/(N!)²` and the product rule is

\[
Q_N^{fg} = \frac{1}{N!}\sum_{n+m=N}(-1)^m 2^m n!\left(Q_n^f a_m^g + Q_n^g a_m^f\right),\qquad a_m^f=[z^m]f.
\]

A from-definitions exact `Fraction` implementation reproduces every published old-support term and the corrected-partial jet, then adds the five cost-18 monomials:

| quantity | old boundary-support cost≤18 | cost≤16 missing | new cost-18 missing | **full corrected cost≤18** |
|---|---:|---:|---:|---:|
| `Q0 = π A0` | -32,035,216 | -2,104,704 | -3,860,480 | **-38,000,400** |
| `Q1 = π A1` | -1,531,579,704 | -96,880,704 | -202,691,584 | **-1,831,151,992** |
| `Q2 = π A2` | -17,612,915,901 | -1,064,856,696 | -2,556,370,816 | **-21,234,143,413** |
| `Q3 = π A3` | -172,458,078,429/2 | -4,940,162,796 | -41,130,808,256/3 | **-629,276,828,575/6** |
| `G0` | 923,338 | 76,896 | 124,512 | **1,124,746** |
| `G1` | -24,063,276 | -1,918,368 | -3,517,312 | **-29,498,956** |

Every `Q0,Q1,Q2,Q3` is strictly negative: no finite-order cancellation occurs. The lateral Stokes jump is

\[
\Delta G(\beta) = 2\pi i e^{-2\beta} C_{\log}\left[1 - \frac{E_u}{2C_{\log}}\beta^{-1} + \frac{Q_2/2 + \dots}{Q_0}\beta^{-2} + \dots\right],
\]

with

\[
C_{\log}=\frac{Q_0}{\pi}=-\frac{38,000,400}{\pi},\qquad
\frac{E_u}{2C_{\log}}=\frac{Q_1}{2Q_0}=\frac{228,893,999}{9,500,100}=24.093851538405\ldots,
\]

and leading magnitude `2π|C_log| = 2|Q0| = 76,000,800`.

Exact descendants for `Φ(G)` under the full jet:

| `Φ(G)` | `π C_Φ` | `π E_{u,Φ}` |
|---|---:|---:|
| `log(1+G)` | `-38,000,400/1,124,747` | `182,361,545,618,776/1,265,055,814,009` |
| `G/(1+G)` | `-38,000,400/1,265,055,814,009` | `2,424,305,800,783,576/1,422,867,731,639,180,723` |
| `2G/(1+G)^2` | `85,481,519,796,000/1,422,867,731,639,180,723` | `-5,453,442,688,027,625,717,040/1,600,366,212,557,973,600,652,081` |

## 3. Series and β18 reconciliation

An independent exact Bessel-ratio series through β20 reproduces:

- old β16 `= -3427667/11415217766400`, old β18 `= -5694677477/547930452787200`;
- corrected β10 `= 1153/2211840`, β12 `= -185797/849346560`, β14 `= 1692667/11890851840`, β16 `= 51396613/11415217766400`;
- full corrected β18 `= -7963164917/547930452787200`;
- new cost-18 leading sum `= 36757/32614907904`.

The connected-only partial quoted in an earlier report is `-7966457717/547930452787200 + S/2^23`. With `S = 10/243` this differs from the full β18 by exactly

\[
\frac{1}{216\cdot 2^{22}} = \frac{36}{32614907904},
\]

the contribution of the four disconnected-cube orbits (two size-24 orbits, total amplitude `1/216`, adding `+7,680` to `K`). Adding this term reconciles the partial and full values exactly. The cumulative leading-log numerator is `K = 32,035,216 + 2,104,704 + 3,860,480 = 38,000,400`, matching `Q0 = -K`.

## 4. Campaign verdict and control

- **β18 / area-18:** full corrected connected-odd β18 `= -7963164917/547930452787200`; area≤18 122,029 supports, 2,197 orbits, `S18 = 41081/16384`; cost≤18 397 orbits / 20,672 supports; cost-18 five monomial sums as above. Independent enumeration/audit lanes are in progress; status `PROVED-CONDITIONAL` on the seed enumeration certificate.
- **Cost≤18 Borel-Stokes jet:** full corrected `Q0..Q3`, `G0,G1`, Stokes ratio and descendants as above; all `Q<0`, `t = 2 < c_* = 3π²/11 = 2.691710...`; termwise graph Borel disk fails, only non-termwise/resummed cancellation could pass. Higher `u^N log u` orders `N = 4..18` and machine-checkable interval/corruption certificates are delegated to the independent computation lane.
- **Area-16/18 orbit tables and closed-support positivity:** refined tables and 128 Möbius supports (`-1/262144`) are finite certified results; 128 closed connected lattice-embeddable area-32 supports with exact amplitude `-2^-31` refute global closed-support positivity in the finite lattice spin-network expansion. Minimal negative area and all-area classification remain `OPEN`.
- **Legal torus:** finite central/constant/abelian/projective-flat exclusions hold; binary-polyhedral finite-subgroup exclusion on all-side-≥3 tori is claimed by an in-progress lane; general noncentral `SU(2)/SL(2,C)` curvature and complex saddles remain `OPEN`.
- **Actual-Wilson scope:** no result here proves 4D SU(2) Wilson existence, mass gap, H2, O4c, or Wall-II. All such targets remain `OPEN`.

## 5. Reproducibility

`checks.py` is pure Python 3 standard-library exact `Fraction` arithmetic, imports no seed code, and computes: area-16/18 sums; old, cost≤16 missing, new cost-18, and full jet tables; all strict-negativity checks; β-series through β20; the connected-partial reconciliation; Stokes ratio/magnitude; and descendants. `checks.log` records **26 PASS / 0 FAIL** with `RESULT PASS=26 FAIL=0`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
