# Corrected exact one-step SU(2) coarse marginal through beta^12

**Labels:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `COUNTEREXAMPLE` (to published arithmetic only), `OPEN`. Nothing here proves or disproves actual 4D SU(2) coarse-action membership or the mass gap; no a breakthrough claim.

---

## 0. Verdict at a glance

1. **Two published exact computations of the one-step coarse marginal conflict; both are partly wrong (`PROVED` exact Fractions, independent enumeration + independent SU(2) Gram-projector evaluator).** The exact `b=2` straight-path one-step marginal `E[χ_1]` through cost 12 has support counts `1,16,96,308` at areas `4,8,10,12` and amplitude sums `1/8, 1/8, 21/32, 77/512` in `t:=2r_1(β)=2I_2/I_1`:
   \[
   \boxed{\ \mathbb E_{A'_\beta}[\chi_1]
   = \tfrac18 t^4+\tfrac18 t^8+\tfrac{21}{32}t^{10}+\tfrac{77}{512}t^{12}+O(t^{14})\ }
   \]
   \[
   \boxed{\ \mathbb E_{A'_\beta}[\chi_1]
   =\frac{\beta^4}{128}-\frac{\beta^6}{768}+\frac{\beta^8}{1536}
   +\frac{509\,\beta^{10}}{1105920}-\frac{165277\,\beta^{12}}{849346560}+O(\beta^{14})\ } .
   \]
   In particular:
   - **report (`BL_SCALING`) / `BL_SERIES` are right at area 10 and β¹⁰ but wrong at area 12 and β¹²:** their `m=2` link evaluator (single pairing, weight `1/(m+1)!`) returns `∫χ_1^4=86/27` instead of `2` and `∫χ_2^2=59/27` instead of `1`; the 8 degree-4 area-12 supports therefore have amplitude `1/2048` each (not `5/6144`), giving `77/512` (not `235/1536`).
   - **report (`LANDING_RG`) is right on the area-12 amplitudes but missed all 60 cube-attached degree-4 supports at area 10** (the boundary-anchored DFS cannot attach a zero-boundary 3-cube along an interior link), so it has `36` instead of `96` area-10 supports and `3/16` instead of `21/32` at `t^{10}`. Its `β¹⁰`, `β¹²`, `β_eff` coefficients and `β_eff≈0.1-1` control tables inherit this.
   - `COARSE_ACTION_BOUNDARIES.md` (report) mixes the two: it quotes `m_1(t)=...+(3/16)t^{10}+(77/512)t^{12}`; the correct coefficient is `21/32` at `t^{10}`. Its `C_W2` kill (`λ_1[10]` changes `3/16 → 21/32`; predicted `E[χ_3]`, ratio `-30`, mismatch `-31/82944` are unchanged) is otherwise correct (§4).
   - `BL_SERIES`'s β¹⁴, β¹⁶ coefficients and area-14/16 amplitude distributions rely on the same faulty `m=2` evaluator and are **not** validated; they should be treated as suspect until re-evaluated with the Gram projector.

2. **Corrected Wilson-matching constants (`PROVED` formal series):**
   \[
   \beta_{\rm eff}=\frac{\beta^4}{64}-\frac{\beta^6}{384}+\frac{\beta^8}{768}
   +\frac{509\,\beta^{10}}{552960}-\frac{330419\,\beta^{12}}{849346560}+O(\beta^{14}),
   \]
   \[
   E[\chi_2]=\tfrac1{27}t_2^4=\frac{\beta^8}{110592}-\frac{\beta^{10}}{442368}+\frac{77\beta^{12}}{212336640}+O(\beta^{14}),\quad
   E[\chi_3]=\tfrac1{64}t_3^4=\frac{\beta^{12}}{339738624}+O(\beta^{14}),
   \]
   with Wilson mismatches `a_2^W-a_2^{exact} = 19β^8/884736 - 7β^10/884736 + 1183β^12/212336640 + O(β^14)`, `a_3^W-a_3^{exact}=13β^12/169869312+O(β^14)` (leading ratios `exact/Wilson = 8/27`, `1/27`). Single-Wilson membership remains **killed** at `β^8`.

3. **Rigorous rational-interval positivity/truncation certificates (`PROVED` interval arithmetic; finite cases).** For `q_N(x;β)=Σ_{n=0}^N(n+1)r_n(β)U_n(x/2)`, `x∈[-2,2]` (`x=2cosθ`), exact Bessel enclosures plus derivative-pruned interval branch-and-bound certify brackets `[β_lo,β_hi]` for the first positivity failure:
   `N=1: [1.044418,1.044472]`, `N=2: [2.433128,2.433182]`, `N=3: [1.878990,1.879044]`, `N=4: [3.038109,3.038162]`, `N=5: [2.732307,2.732361]`, `N=6: [3.808594,3.808701]` (`tables/beta_pos_brackets.csv`). These rigorously confirm the non-monotone numerical thresholds of `COARSE_ACTION_BOUNDARIES` (e.g. `N=4,8,12` matching report) without trusting float scans; every fixed `N` dies at finite `β` (`q_N→Q_N`, `Q_N` negative at `θ=π` for `N=1`, and at `2π/(N+1)` for `N≥2`; quoted identity).

4. **Other exact constants certified (`PROVED` rational intervals):** `δ=e^{1/8192}-1` enclosed to `4.6×10^{-27}` width; gap-only multiplicity threshold `M_*(1,10)=δe^{10}` bracketed by rationals strictly inside `(2.6,2.7)` (matches `2.68894`). In the exact 2D SU(2) block-RG testbed, rational Bessel enclosures certify `q:=r_2/r_1^2 = 0.67989336` at `β=1`, hence `q^{4^j}→0` (`q^4=0.213680`, `q^{16}=0.002085`, `q^{64}=1.89×10^{-11}`), and certify `X_{2T_0}(T_0)<1/8192` at `(β_eff,T_0)=(0.3626,2),(1,2),(2.2,3)` with upper bounds `4.365e-9`, `1.108e-5`, `1.012e-6` (margins `2.8×10^4`, `11.0`, `120.6` below `δ`).

5. **Corrected two-coupling single-plaquette closure (`PROVED` formal series).** With corrected `m_1`, matching `exp(λ_1χ_1+λ_2χ_2)` to `m_1,m_2` through `t^{12}` gives `λ_1=1/8 t^4+(1/8)t^8+(21/32)t^{10}+(2093/13824)t^{12}`, `λ_2=-(19/3456)t^8+(1/1296)t^{10}-(2399/155520)t^{12}` (corrected SU(2) fusion parity; see `COARSE_ACTION_REFEREE.md` and `ERRATA.md`); the predicted `E[χ_3]=-5/13824 t^{12}` versus exact `+1/82944 t^{12}` (ratio `-30`, mismatch `-31/82944 t^{12}`) is unchanged. So `C_W2` remains killed.

6. **Status of Opening 3: `OPEN`.** Exact one-step non-Wilson structure and positivity kills are strengthened/corrected; no uniform coarse-action class for the actual `N`-dependent pushforward `A_p^{(N)}` is proved, and no actual-SU(2) counterexample is obtained. Propagation remains conditional on the missing terminal-landing membership (`TRANSFER_RENORM` Thm 3.1).

---

## 1. Independent enumeration: cube closure and the 60 missing supports

Fine plaquettes are `(base,μ,ν)` on `Z^4` (infinite lattice, no wrapping through area 12); a support is a set of plaquettes with mod-2 link boundary equal to the 8-link boundary of the flat `2×2` block. Code: `src/lattice.py`.

- **Boundary-anchored DFS** (`boundary_dfs`) adds only plaquettes containing a current boundary link. It returns cores `{4:1, 8:16, 10:36, 12:308}` and **misses supports formed by attaching a closed unit 3-cube along an interior link**, because a cube face there contains no current boundary link initially.
- **Unit-cube closure** (`cube_closure`) repeatedly takes symmetric difference with every unit 3-cube through any link of the current support (any two chains with the same boundary differ by a closed 2-cycle, a mod-2 sum of cubes in this window), keeping area ≤12 and link-connectivity to the boundary. Starting from cores up to area 10 it yields `{4:1, 8:16, 10:96, 12:308}` (`logs/exact_coarse.log`). The 60 new area-10 supports are all degree-4 (`max link degree (incl boundary)=4`) and have exact amplitude `1/128`; area-12 max-degree stats are `300` degree-2 plus `8` degree-4 supports.
- report's support counts `{4:1,8:16,10:96,12:308,14:3424}` are reproduced at areas ≤12 (we did not re-evaluate area 14/16). report's counts are missing exactly the 60 area-10 cube-attached supports (`tables/support_counts.csv`).

## 2. Independent exact spin-network evaluation and corrected series

`src/spinnet.py` implements the SU(2) Haar integral of fundamental trace loops from the invariant-tensor Gram inverse at each link (matchings, `m=1,2`; inverse Gram for `m=2`: `[[1/3,-1/6],[-1/6,1/3]]` on `(ε12ε34, ε13ε24)`) and exact `ε`-cycle contraction. It is independent of both prior evaluators; validations: `∫χ_1²=1`, `∫χ_1⁴=2`, `∫χ_1⁶=5`, planar rectangles `I(1,1)=1,I(2,1)=1/2,I(2,2)=1/8,I(3,2)=1/32,I(3,3)=1/256`, all pass. A read-only cross-check against report's `spinnet_exact2.py` on all 421 supports gave **0 mismatches**; on the other hand report's `spinint_exact.py` returns `∫χ_1⁴=86/27` and `∫χ_2²=59/27`, explaining its wrong `5/6144`.

Amplitude distribution (`tables/support_counts.csv`, `tables/coarse_t_series.csv`):

| area | supports | amplitude distribution | sum = `t`-coeff |
|---:|---:|---|---:|
| 4 | 1 | `1/8 ×1` | `1/8` |
| 8 | 16 | `1/128 ×16` | `1/8` |
| 10 | 96 | `1/128 ×80`, `1/512 ×16` | `21/32` |
| 12 | 308 | `1/2048 ×308` | `77/512` |

The reconstructed β-series identities (`src/exact_coarse.py`, `tables/conflict_series.csv`) reproduce **both** prior β-series from their own `t`-series, isolating the two errors:

| source | `t^{10}` | `t^{12}` | `β^{10}` | `β^{12}` |
|---|---:|---:|---:|---:|
| report LANDING_RG | `3/16` | `77/512` | `11/4423680` | `-3277/849346560` |
| report BL_SCALING | `21/32` | `235/1536` | `509/1105920` | `-164737/849346560` |
| **corrected (this work)** | **`21/32`** | **`77/512`** | **`509/1105920`** | **`-165277/849346560`** |

Higher-character marginals through cost 12 (`src/series.py`):
`E[χ_2] = t_2^4/27 = β^8/110592 - β^10/442368 + 77β^12/212336640 + O(β^14)`,
`E[χ_3] = t_3^4/64 = β^12/339738624 + O(β^14)`, where `t_2=3I_3/I_1`, `t_3=4I_4/I_1`. These depend only on degree-2 planar supports and are unaffected by the support/evaluator corrections. Full corrected series and Wilson matching tables: `tables/corrected_series.csv`, `tables/conflict_series.csv`, `logs/series.log`.

## 3. Positivity/truncation certificates (exact rational intervals)

`src/certificates.py`: (i) `I_k(β)` enclosed by positive-term rational sums with explicit geometric tail bound until `<10^{-24}·sum`; (ii) ratios `r_n=I_{n+1}/I_1` interval-divided; (iii) `q_N` polynomial in `x=2cosθ` interval-evaluated by Horner, positivity certified on `[-2,2]` by derivative-pruned branch-and-bound, negativity certified by a rational point/interval witness. Outputs (`logs/certificates.log`, `tables/beta_pos_brackets.csv`):

| `N` | certified positive at `β_lo` | certified negative at `β_hi` | rational witness `x` |
|---:|---:|---:|---:|
| 1 | 1.04441833 | 1.04447174 | -2 |
| 2 | 2.43312836 | 2.43318176 | -469/512 |
| 3 | 1.87899017 | 1.87904358 | -2 |
| 4 | 3.03810883 | 3.03816223 | -1525/1024 |
| 5 | 2.73230743 | 2.73236084 | -2 |
| 6 | 3.80859375 | 3.80870056 | -3491/2048 |

The non-monotonicity (N=3 dies before N=2, etc.) and agreement with `COARSE_ACTION_BOUNDARIES`/report float thresholds confirm the finite truncation boundary: UV positivity kills any fixed-`N` uniform class but not all `N≥4` at `β_eff≈2.2` (consistent with §3.3 there). Certified intervals: `δ∈[0.00012207776338377107628, same]` (width `4.6e-27`), `M_*(1,10)=δe^{10}∈[2.6,2.7]` (width `1e-22`).

## 4. Corrected `C_W2` closure and exact 2D finite-case certificates

- `src/corrected_w2.py` repeats report's character-algebra computation with corrected `m_1(t)`. Result: `λ_1 = 1/8 t^4+15/128 t^8+21/32 t^{10}+943/6912 t^{12}`, `λ_2=-19/3456 t^8+1/1296 t^{10}-4483/311040 t^{12}`; predicted `E[χ_3]=-5/13824 t^{12}` versus exact `1/82944 t^{12}` (ratio `-30`, mismatch `-31/82944 t^{12}`) - unchanged. `tables/corrected_w2.csv`.
- `src/two_d_benchmark.py`: exact 2D block RG `r_n→r_n^4`; at `β=1`, certified `r_1=0.24019372`, `r_2=0.03922510`, `q=r_2/r_1^2=0.67989336` and `q^{4^j}` decreasing to `0` (`tables/two_d_ratio_flow.csv`); certified `X_{2T_0}(T_0)<1/8192` bounds `S_hi=4.365e-9` (`β_eff=0.3626,T_0=2`), `1.108e-5` (`1,2`), `1.012e-6` (`2.2,3`), all strictly below `δ` (`tables/two_d_certified.csv`). This is the finite 2D testbed where a positive closed coarse class and terminal landing are provable; it does not transfer to 4D.

## 5. Consequences for Opening 3 and erratum candidates

- **Uniform coarse-action class:** exact one-step non-Wilson structure is real and now pinned at `β^8`, `β^{10}`, `β^{12}` in `χ_1,χ_2,χ_3` (single-Wilson ratio `8/27` at `χ_2`, `1/27` at `χ_3`; two-coupling single-plaquette closure dies at `χ_3` with ratio `-30`). Fixed-degree positivity closures die uniformly in `β`; no class theorem at `β_eff=O(1)` is obtained. Membership of the exact `N`-fold pushforward `A_p^{(N)}` remains **OPEN** (terminal landing).
- **Erratum candidates (do not edit shared files):** (1) `BL_SCALING`/`BL_SERIES`: replace area-12 degree-4 amplitude `5/6144` with `1/2048`, `t^{12}` sum `235/1536→77/512`, `β^{12}` `-164737/849346560→-165277/849346560`; β¹⁴/β¹⁶ and area-14/16 distributions need re-evaluation with the Gram evaluator (their `m=2` single-pairing evaluator is invalid). (2) `LANDING_RG` (report): add 60 cube-attached area-10 supports (`96` total, `21/32 t^{10}`), `β^{10}` `11/4423680→509/1105920`, `β^{12}` `-3277/849346560→-165277/849346560`, `β_eff[10]→509/552960`, `β_eff[12]→-330419/849346560`; downstream control tables shift accordingly. (3) `COARSE_ACTION_BOUNDARIES.md`: `m_1(t)` coefficient `3/16→21/32` at `t^{10}`; `λ_1[10] 3/16→21/32`; `C_W2` kill constants otherwise unchanged.

## 6. Reproducibility and files

- `src/lattice.py` - plaquette/link geometry, boundary DFS, cube closure, enumeration (`python3 src/lattice.py 10`).
- `src/spinnet.py` - independent exact SU(2) Gram-projector spin-network evaluator.
- `src/exact_coarse.py` - enumeration ≤12, exact amplitude distribution, β-series conflict reconstruction, evaluator checks → `logs/exact_coarse.log`, `tables/support_counts.csv`, `tables/coarse_t_series.csv`, `tables/degree_stats.csv`, `tables/conflict_series.csv`, `tables/coarse_checks.csv`.
- `src/series.py` - corrected `t`/β/β_eff/Wilson-mismatch series through β¹² → `logs/series.log`, `tables/corrected_series.{json,csv}`.
- `src/certificates.py` - rational Bessel intervals + positivity brackets + threshold constants → `logs/certificates.log`, `tables/beta_pos_brackets.csv`.
- `src/corrected_w2.py` - corrected two-coupling closure → `logs/corrected_w2.log`, `tables/corrected_w2.csv`.
- `src/two_d_benchmark.py` - certified 2D block-RG finite checks → `logs/two_d_benchmark.log`, `tables/two_d_certified.csv`, `tables/two_d_ratio_flow.csv`.

Reproduce sequentially from the working archive: `python3 src/exact_coarse.py`, `python3 src/series.py`, `python3 src/certificates.py`, `python3 src/corrected_w2.py`, `python3 src/two_d_benchmark.py`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
