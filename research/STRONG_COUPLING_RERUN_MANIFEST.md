# Independent clean-rerun manifest for strong-coupling polymer and multi-sheet checks

**One-line summary.** A single-command, pure-standard-library rerun bundle independently reproduces 95 exact assertions across the strong-coupling polymer/sheet computations, with SHA-256-pinned inputs, a stdlib-only dependency audit, and 8/8 corruption tests.

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, finite graph/Sturm arithmetic, exact link-matching weights, cap census arithmetic, and exact truncated series. No actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay claim is made or implied.

## Bundle

- Interpreter: CPython >= 3.8 (tested on CPython 3.9.6).
- Dependencies: Python standard library only; no third-party packages, external binaries, or network access.
- Inputs: eight read-only seed reports/tables pinned by SHA-256; live campaign governance documents are not pinned. All checks reimplement the arithmetic from the stated formulas (no seed code is imported).
- Command: `python3 repro/run_all.py` (freshly recreates its results directory; exit code 0 iff every stage passes).
- Outputs: `manifest.json` (commands, exit codes, per-check verdicts, assertion counts, timings, file/output hashes, exact dependency list), `summary.txt`, per-check JSON tables and logs, and `corruption_tests.json`.

## Checks rerun independently

| Suite | What is verified | Assertions |
|---|---|---:|
| Graph and Sturm | 78-neighbour cube graph from Z^4 vertices: 1062 edges, degrees `{22:12,24:48,34:6,42:12}`; independence polynomial `P_78=(1,78,1941,19624,88479,183258,170107,62136,7332)`, 532,956 independent sets, alpha=8; exact rational Sturm proof of 8 simple negative roots with nearest modulus `0.024190252493511...`; certified brackets `beta_KP in [1.4025955,1.4025956]`, `beta_Shearer in [1.4043481,1.4043482]`, `beta_FP in [1.4540861,1.4540862]`, `beta_local_zero in [1.9616204,1.9616205]`, `beta_tree in [2.1449402,2.1449403] < 2.2`; at beta=2.2, `w_cube=0.0401658196552`, `w_cube/r_min=1.660413`, `P_78(w_cube)=8.786124232` | 23 |
| Entropy and weighted family | `N_k=12(k!)^12((k-1)!)^6`: `N_2=49152`, `N_3=1,671,768,834,048`, `N_4=20,446,719,959,719,867,318,272 > 3*5^23` (ratio 5.717e5), `N_7 > 3*5^41` (ratio 3.29e33); `N_k` exceeds `3*5^(6k-1)` first at k=4; exact weighted cube-family sum `8.485432613772e-10` at beta=539/1000 and `8.676287882060e-10` at beta=54/100 (k=2 term >99% of the 0.539 sum); doubled/tripled-cube counterexamples `49152>9375`, `15,045,919,506,432>2,288,818,359,375` | 13 |
| Link matching and degree-2 certificate | Exact perfect-matching counts `nadm` and `L(kvec)=2^m/(m+1)! nadm`: `L(k,k)=2^k/(k+1)` for k=1..5, `L(2,2,2)=8/3`, `L(1,1,2)=4/3`, `L(2,2,2,2)=8`, `L(1,1,1,1)=2`, `L(1^6)=5`; Fraction+Bessel enclosure at beta=539/1000 gives `sum_{k=2}^{24} h_k=0.0284622410123...`, `5*sum h=0.142311205<1`, and certified `B_deg2=1.538812106e-5` (exact rational; tail contribution ~1e-160) | 18 |
| Cap aggregates and beta^20 | Six F=18 one-doubled-plaquette cap subgroups from the pinned table: 4,056 caps, k0-sum 31,632, every `agg_conn=k0sum*conn_w`, `agg_tot=k0sum*tot_w`, total `11491264/27`; `R_caps18` coefficients `670784/9`, `8467712/27`, `1011200/27`; F=12/F=16 aggregates `36*5*(260/27)=5200/3`, `888*7*(260/27)=538720/9`; exact truncated series reproduces beta^4..beta^18 coefficients, exact beta^20 partial `57453578057/21917218111488000` (positive, `2.621390076274574e-6`), mixed family Borel numerators A `-11520`, B `-10752`, C `-483840`, D `-497664`, cumulative `-33016720`, no-flip threshold `A20 > -412709/524288` | 27 |
| Portal and wrapping | Exact e/Bessel enclosures: `U(783)=0.01426947233 < 2/137 < 0.01485015988=U(782)`, so `n_crit=783`; `beta_eff/2.2=2.7566e7` and `beta_eff/1.96162=3.0916e7`; exact wrapping inequality holds at `T=11608` and fails at `T=11607`; 40-term rational atanh lower bound gives `T_0^{-1} log(63/32) >= 5.8356204651e-5` | 14 |

All 95 assertions pass. The beta^20 arithmetic is conditional on the quoted all-half area-amplitude table through area 18; the beta^20 partial fraction and Borel ledger are exact given that table.

## Corruption and negative tests (8/8 pass)

- Appending one byte to a pinned input table is detected by the SHA-256 audit (only the mutated path is flagged).
- Deleting a pinned input report is detected.
- Mutating the expected constant in the entropy, link-matching, cap-total, and portal checks each makes the corresponding check exit nonzero with verdict FAIL.
- A clean fast check rerun in a fresh temporary output directory exits 0 with verdict PASS.

## Notes and rounding clarifications

- The reported separation `beta_eff/beta_* >= 2.76e7` uses the crossover `beta_*=2.2`; the exact value is `2.756620428e7`, which is 2.76e7 to three significant figures (strictly above 2.75e7). Against the smallest local-zero ceiling 1.96162 the ratio is `3.09161e7`.
- The certified degree-2 bound `B_deg2=1.538812106e-5` is 27.9x (1.45 orders), not two full orders, below the 0.539 certificate margin `4.29e-4`.
- The total weighted cube-family bound at beta=0.539 matches 8.485e-10 and is >99% dominated by the k=2 family; the report's separate `3.94e-10` doubled-cube subfamily normalization is not load-bearing and was not separately rederived.
- The pinned-table subgroup arithmetic confirms the aggregate `R_caps18` coefficients and the anomalous-cap contribution `24*3=576`, i.e. cap weights are not determined by link-degree profile alone.

## Reproducibility verdict

Independent clean rerun: **PASS** (5/5 suites, 95/95 exact assertions, 8 pinned inputs verified, stdlib-only audit clean, 8/8 corruption tests). This is a reproducibility artifact for fixed-coupling finite/exact computations; the actual 4D SU(2) Wilson mass gap and continuum construction remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
