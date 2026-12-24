# Cost-18 Borel-Stokes Jet: Independent Certificate and Missing Even-Spin Erratum

## Integrator card

- **Exact claims / labels:**
  1. `PROVED` (exact rational independent reproduction) - the cost≤18 jet of the boundary-support one-step activity `E_c1` is `πA_0=-32,035,216`, `πA_1=-1,531,579,704`, `πA_2=-17,612,915,901`, `G_0=923,338`, `G_1=-24,063,276`; every per-term entry, both descendant families and the Stokes ratio `191,447,463/8,008,804` are reproduced exactly by a fresh implementation.
  2. `ERRATUM` / `PROVED` (exact correction) - that "complete cost≤18 jet" is the jet of the old `∂S=B_0` boundary-support expansion only. The connected-odd expansion has nine additional even-spin monomials of costs 10, 14, 16 with exact total jet shift `ΔQ_0=-2,104,704`, `ΔQ_1=-96,880,704`, `ΔQ_2=-1,064,856,696`, `ΔG_0=76,896`, `ΔG_1=-1,918,368`. The corrected-partial jet is `Q_0=-34,139,920`, `Q_1=-1,628,460,408`, `Q_2=-18,677,772,597`, `G_0=1,000,234`, `G_1=-25,981,644`.
  3. `PROOF SKETCH WITH GAPS` / `OPEN` - a complete cost≤18 connected-odd jet is blocked by exactly one unenumerated input: the cost-18 missing even-spin insertions (never enumerated in the seed work). Known corrections are sign-aligned (strictly more negative), so they create no cancellation, but the exact all-in cost≤18 jet and its Stokes jump remain `OPEN` pending that finite enumeration.
- **Scope:** exact finite formal power-series / Borel-algebra statements for connected graph supports in the strong-coupling expansion of the one-step coarse plaquette activity. No actual 4D SU(2) Wilson existence, `(H2)`, mass-gap or legal-torus claim is made.
- **Constants:** see tables in §§1-3; all are exact rationals (`Fraction`), no floating-point input.
- **Files:** `REPORT.md`, `jet_cert.py`, `jet_cert.log`, `CLAIM.md`.
- **One-line public summary:** Independent exact reproduction of the cost-18 Borel-Stokes jet plus an exact missing-even-spin correction that shifts the jet and isolates the one remaining cost-18 input.
- **Opening exploited:** the cost≤18 Borel jet certificate (old boundary-support series) confronted with the missing even-spin counterexample and its exact monomial sums.
- **Ledger item moved:** cost≤18 Borel-Stokes jet/log terms - old jet reproduced; corrected-partial jet computed; exact remaining obstruction named.

---

## 1. Independent reproduction of the boundary-support cost≤18 jet

Conventions: `z=1/β`, `u=1−t/2`, and near `t=2`
`B f(t)=Σ_{N≥0} A_N u^N log u + analytic`, with `Q_N := π A_N ∈ Q`.
For `S_ν(z)=Σ_k b_k^(ν) z^k`, `b_k^(ν)=(ν+1/2)_k(1/2−ν)_k/(k! 2^k)`, `ρ_{n/2}=(n+1)S_{n+1}/S_1`.
The hypergeometric log coefficients are `Q_N(S_ν)=(-1)^ν (ν+1/2)_N(1/2−ν)_N/(N!)²`, and the product rule is
`Q_N^{fg}=N!^{-1} Σ_{n+m=N} (-1)^m 2^m n! (Q_n^f a_m^g + Q_n^g a_m^f)`, `a_m^f=[z^m]f`.
Solving `S_{n+1}=(S_{n+1}/S_1)S_1` recursively gives `Q_N(R_{n/2})`, then `Q_N(ρ_{n/2})=(n+1)Q_N(R_{n/2})`.
All formulas were reimplemented from these definitions in `jet_cert.py`; no seed code was imported.

Term-by-term exact results (each `Q_N=πA_N`; coefficient of `1/π`):

| term | `Q_0` | `Q_1` | `Q_2` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|
| area 4 | -16 | -120 | -165 | 2 | -12 |
| area 8 | -512 | -9,984 | -43,680 | 32 | -384 |
| area 10 | -13,440 | -342,720 | -2,013,480 | 672 | -10,080 |
| area 12 | -14,784 | -465,696 | -3,434,508 | 616 | -11,088 |
| area 14 | -637,952 | -23,923,200 | -212,318,400 | 22,784 | -478,464 |
| area 16 | -7,683,584 | -334,235,904 | -3,467,697,504 | 240,112 | -5,762,688 |
| mixed A `ρ_{1/2}^4 ρ_1^6` | -11,520 | -777,600 | -12,042,000 | 1,440 | -43,200 |
| mixed B `ρ_{1/2}^{13} ρ_{3/2}` | -10,752 | -523,008 | -6,161,184 | 384 | -10,368 |
| area 18 | -23,662,656 | -1,171,301,472 | -13,909,204,980 | 657,296 | -17,746,992 |
| **total cost≤18 (old)** | **-32,035,216** | **-1,531,579,704** | **-17,612,915,901** | **923,338** | **-24,063,276** |

Every entry matches the seed jet report exactly (`jet_cert.log`, section `OLD cost<=18`), including the cost≤16 subtotal `Q_0=-8,372,560`, `Q_1=-360,278,232`, `Q_2=-3,703,710,921`.

## 2. Missing even-spin sector: exact jet shift and β-series audit

The boundary-support expansion omits connected odd-spin supports decorated by even-spin faces with nonzero mod-2 boundary. Nine such monomials have cost ≤16 and exact amplitude sums (from the missing-even-spin certificate); their independent jet contributions are:

| missing monomial | amplitude | cost | `Q_0` | `Q_1` | `Q_2` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|---:|---:|
| `ρ_{1/2}^8 ρ_1` | 1/8 | 10 | -1,536 | -43,776 | -286,560 | 96 | -1,536 |
| `ρ_{1/2}^{10} ρ_1^2` | 1/32 | 14 | -5,760 | -248,256 | -2,528,712 | 288 | -6,624 |
| `ρ_{1/2}^{12} ρ_1` | 9/32 | 14 | -82,944 | -3,331,584 | -31,669,056 | 3,456 | -76,032 |
| `ρ_{1/2}^4 ρ_1^5` | 2/81 | 14 | -768 | -44,160 | -578,160 | 96 | -2,496 |
| `ρ_{1/2}^{10} ρ_1^3` | 1/144 | 16 | -3,840 | -199,296 | -2,462,256 | 192 | -5,184 |
| `ρ_{1/2}^{12} ρ_1^2` | 7/48 | 16 | -129,024 | -6,300,672 | -73,368,960 | 5,376 | -139,776 |
| `ρ_{1/2}^{14} ρ_1` | 349/256 | 16 | -1,876,224 | -86,440,320 | -950,089,680 | 67,008 | -1,675,200 |
| `ρ_{1/2}^8 ρ_1^4` | 1/108 | 16 | -3,072 | -170,496 | -2,243,520 | 192 | -5,376 |
| `ρ_{1/2}^3 ρ_1^5 ρ_{3/2}` | 2/81 | 16 | -1,536 | -102,144 | -1,629,792 | 192 | -6,144 |
| **total shift (known)** | | | **-2,104,704** | **-96,880,704** | **-1,064,856,696** | **76,896** | **-1,918,368** |

The `Q_0` shift total `-2,104,704` independently reproduces the missing leading-log numerator `K=2,104,704` of the counterexample report (largest entries `-1,876,224`, `-129,024`, `-82,944`).

**Corrected-partial cost≤18 jet (old + known missing):**

\[
Q_0=-34,139,920,\qquad Q_1=-1,628,460,408,\qquad Q_2=-18,677,772,597,
\]
\[
G_0=1,000,234,\qquad G_1=-25,981,644.
\]

**β-series cross-check.** An independent exact Bessel-ratio power series through β²⁰ reproduces the corrected coefficients β¹⁰…β¹⁸ exactly:

| power | old | missing correction | old + missing |
|---|---:|---:|---:|
| 10 | 509/1105920 | 1/16384 | 1153/2211840 |
| 12 | -165277/849346560 | -19/786432 | -185797/849346560 |
| 14 | 1515833/11890851840 | 12631/849346560 | 1692667/11890851840 |
| 16 | -3427667/11415217766400 | 65267/13589544960 | 51396613/11415217766400 |
| 18 | -5694677477/547930452787200 | -12025021/2283043553280 | -8580682517/547930452787200 |

The β¹⁸ old value is the one still quoted by the cost-20 mixed-family work; the connected-odd partial value (including the area-18 leading term) is `-8,580,682,517/547,930,452,787,200`. The value is partial because cost-18 missing even-spin insertions are not included.

## 3. Stokes jump and descendants

With `C_log=Q_0/π`, `E_u=Q_1/π` and `ΔG(β)=2πi e^{-2β}C_log[1−(E_u/(2C_log))β^{-1}+O(β^{-2})]`:

- **Old series:** `E_u/(2C_log)=191,447,463/8,008,804=23.904625834269…`, leading magnitude `2π|C_log|=64,070,432`. Both `Q_0,Q_1<0`.
- **Corrected partial:** `E_u/(2C_log)=203,557,551/8,534,980=23.849798242058…`, leading magnitude `68,279,840`. Again `Q_0,Q_1,Q_2<0`; every known correction pushes all three coefficients more negative, so no finite-order cancellation is created.

Exact descendants under `Φ'(G_0)Q_0`, `Φ'(G_0)Q_1−2Q_0G_1Φ''(G_0)` for the corrected-partial jet:

| `Φ(G)` | `πC_Φ` | `πE_{u,Φ}` |
|---|---:|---:|
| `log(1+G)` | `-6,827,984/200,047` | `29,035,879,812,216/200,094,011,045` |
| `G/(1+G)` | `-6,827,984/200,094,011,045` | `383,840,378,863,608/200,141,033,137,595,575` |
| `2G/(1+G)^2` | `13,659,149,840,544/200,141,033,137,595,575` | `-153,571,641,625,154,047,152/40,037,613,256,076,581,992,025` |

## 4. Exact obstruction and ledger decision

The seed jet report's phrase "complete cost≤18 jet" is valid **only** for the boundary-support (`∂S=B_0`) expansion, where our independent computation confirms every constant, descendant and the Stokes correction (`PROVED`). It is not the jet of the connected-odd activity: the missing even-spin sector changes the series from β¹⁰ onward and shifts the jet by the exact rational amounts in §2 (`ERRATUM`).

The remaining gap is sharp and finite: **the cost-18 missing even-spin insertions** (connected odd supports with even-spin faces of total cost 18) were explicitly not enumerated. Their jet contributions (and their cost-18 β-series coefficient) must be added to the corrected-partial values above. Until that enumeration is supplied, the complete connected-odd cost≤18 Borel-Stokes jet and its exact Stokes jump are `OPEN` (`PROOF SKETCH WITH GAPS`). No actual-Wilson H2/mass-gap consequence is claimed.

## 5. Reproducibility

Run `python3 jet_cert.py > jet_cert.log` (pure Python 3 stdlib, exact `Fraction`; <2 s). The log ends `ALL ASSERTIONS PASS` and contains: independent rho-factor and per-term old jet tables, missing-monomial table and totals, β-series correction assertions, corrected-partial descendants and Stokes ratio. Seed inputs were read only for comparison; no sibling code was imported or modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
