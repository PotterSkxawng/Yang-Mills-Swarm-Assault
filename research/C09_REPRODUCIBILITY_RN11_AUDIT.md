# Independent clean-rerun manifest for strong-coupling polymer, shell and seam-link checks

**One-line summary.** A single-command, pure-standard-library rerun bundle independently reproduces 147 exact assertions across the strong-coupling polymer, shell, link-matching, graph/Sturm and seam-tensor computations, with 86 SHA-256-pinned inputs, 22 clean-room script replays, a stdlib-only dependency audit, 10/10 corruption tests, and a corrected fixed-coupling witness margin that survives all known low shells.

**Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics, finite graph/Sturm arithmetic, exact link-matching weights, cap/shell census arithmetic, exact truncated series, and exact seam-tensor algebra. No actual 4D SU(2) Wilson mass-gap, crossover, continuum, or Clay claim is made or implied.

## Bundle

- Interpreter: CPython >= 3.8 (tested on CPython 3.9.6).
- Dependencies: Python standard library only; no third-party packages, external binaries or network access.
- Command: `python3 repro/run_all.py` (or `./rerun_all.sh`); freshly recreates its results directory; exit code 0 iff every stage passes.
- Outputs: `manifest.json` (commands, exit codes, per-check verdicts/assertions/timings, sandbox pins/patches/jobs, file/output hashes, exact dependency list), `summary.txt`, per-check JSON tables and logs, `sandbox_jobs.json`, and `corruption_tests.json`.
- Inputs: 86 read-only seed scripts, certificates, tables and reports are pinned by SHA-256; no network or third-party inputs. Independent checks reimplement the arithmetic from the stated formulas (no seed code is imported).

## Checks rerun independently (147 assertions)

| Suite | What is verified | Assertions |
|---|---|---:|
| Graph and Sturm | 78-neighbour cube graph from Z^4 vertices (1062 edges, degrees `{22:12,24:48,34:6,42:12}`); independence polynomial `P_78=(1,78,1941,19624,88479,183258,170107,62136,7332)`, 532,956 independent sets, alpha=8; exact rational Sturm proof of 8 simple positive roots, nearest modulus `0.024190252493511...`; certified brackets KP/Shearer/FP/local-zero/tree all `<2.2`; at beta=2.2, `w_cube=0.040165819655...`, `w_cube/r_min=1.660413`, `P_78(w_cube)=8.786124232...` | 23 |
| Entropy and weighted family | `N_k=12(k!)^12((k-1)!)^6`: `N_2=49152`, `N_3=1,671,768,834,048`, `N_4=20,446,719,959,719,867,318,272 > 3*5^23`, `N_7 > 3*5^41`; first exceeds `3*5^(6k-1)` at k=4; exact weighted cube sums `8.485432613772e-10` at beta=539/1000 and `8.676287882060e-10` at 54/100; doubled/tripled counterexamples | 13 |
| Link matching, degree-3 closed form, infinite rank, R(t), B_deg2 | Exact `nadm`/`L(kvec)=2^m/(m+1)! nadm`: `L(k,k)=2^k/(k+1)`, `L(2,2,2)=8/3`, `L(1,1,2)=4/3`, `L(2,2,2,2)=8`, `L(1^6)=5`; degree-3 closed form matches recursion on all 62 even-sum triples 1..5; all-twos seam values r=2..6 = `4/3,8/3,8,1088/45,4832/63`; infinite-rank minor `L(2r,j,j)` upper triangular with diagonal `2^(2r)/(2r+1)`, nonzero determinant, parity-even; polynomial `P(1+u)=9900+37980u+56439u^2+42352u^3+17094u^4+3540u^5+295u^6`; `R(t)^2=3,720/49,700/9,8643600/20449` t=1..4; local cap factor `256/81`; Bessel certificate `sum h_k=0.0284622410123151`, `B_deg2=1.538812106e-5` at beta=539/1000 | 30 |
| Caps, anomaly, two-doubled/new shells, beta^20 | Six F=18 one-doubled cap subgroups (4,056 caps, k0-sum 31,632, total `11491264/27`); anomalous 24 caps weight 3 vs 960 normal `260/27` at identical profiles (ratio `260/81`, `4`); `R_caps18` coefficients `670784/9, 8467712/27, 1011200/27`; F=12 `5200/3`, F=16 `538720/9`; two-doubled shell 540 pairs, `C28=7362320/81`, `C29=646816/81`, sum `889904/9`, 1,019,904 states; F=16 k in {1,2} 984 configs, aggregate `5406080/81`; F=18 k in {1,2} 4756 configs, aggregate `1182320096/2187`; exact beta^20 partial `57453578057/21917218111488000`, mixed Borel numerators `-11520/-10752/-483840/-497664`, cumulative `-33016720`, thresholds `A20 > -412709/524288` and `-57453578057/20901888000` | 37 |
| Portal and wrapping | Exact e/Bessel enclosures: `U(783)=0.01426947233 < 2/137 < 0.01485015988=U(782)`, so `n_crit=783`; `beta_eff/2.2=2.7566e7`, `beta_eff/1.96162=3.0916e7`; exact wrapping holds at `T=11608` and fails at `11607`; `log(63/32)/T_0 >= 5.8356204651e-5` | 14 |
| Corrected R_n11 witness and shells | Complete caps12/16/18 + `R_n11=4x^12*4800+4x^16*39,321,600` row: total `0.014998992241382946`, exact margin `1.007758617e-6 > 1e-6`; erratum: the earlier headline `0.014998990690`/`1.00931e-6` omitted `R_caps16+R_caps18=1.551395646e-9`; with `R_caps18_2d=2.916580e-11` and new low terms `R_caps16^(2)=9.813575e-11`, `R_caps18^(3a)=1.100113e-12`, `R_caps18^(3b)=1.938394e-12`: total `0.014998992371723`, exact margin `1.007628277e-6 > 1e-6`; beta=0.556 margin `4.571304882e-5`; at 0.600203 the pre-R_n11 margin `+3.2446896e-6` minus `R_n11=1.8578574e-5` is `-1.5333885e-5 < 0` (crossing withdrawn) | 21 |
| Seam tensor, 6j, Temperley-Lieb | Exact rank 4 of `{A,B,C,D}`, `T=P0xP0+(1/3)P1xP1` on all 256 tuples, unique pairing coefficients `(1/3,-1/6,-1/6,1/3)`, negative mass `1/3`; `6j {1/2 1/2 1; 1/2 3/2 1}=-1/3` and twice-spin 1..4 scan `363` nonzero/`180` negative; `tr(J^q)=2(-1)^(q/2)`, `tr(J^2)=-2`, `-2*kappa<0` for all positive kappa; support-count counterexample `105>30` and `>15` | 9 |

All 147 assertions pass. The beta^20 arithmetic is conditional on the quoted all-half area-amplitude table through area 18; the partial fraction and Borel ledger are exact given that table.

## Clean-room sandbox replays (22/22 pass)

Twenty-two pinned campaign scripts are copied into a fresh sandbox (four documented path-relocation-only patches for portability), run with `python3 -B` in a minimal environment and empty HOME/TMPDIR, and checked for exit status, expected summary lines and exact regeneration of committed artifacts (volatile timing keys ignored). The replay includes the 78-cube Sturm/certificate engines, seam-link obstruction checks, two-doubled shell certifier, cap census checks, consumer certificate/scope engines, consumer DAG checks, profile certificate verifiers with corruption suites, the representation-classification checks, and the latest formalization/certificate audits; all 22 required jobs pass. Details are in `repro/results/sandbox_jobs.json`.

## Corruption and negative tests (10/10 pass)

- Unmutated input tree passes the SHA-256 audit; appending one byte to the pinned cap table is detected and only that path flagged; deleting a pinned report is detected.
- Mutating the expected constant in the entropy, link-matching, cap-total, portal, corrected-witness or seam-tensor checks each makes the corresponding check exit nonzero with verdict FAIL.
- A clean fast check rerun in a fresh temporary output directory exits 0 with verdict PASS.

## Reproducibility findings and notes

1. **Non-breaking erratum in the earlier R_n11 headline.** The earlier reconciliation row `total=0.014998990690`, margin `1.00931e-6` retained only the F=12 cap term and omitted the F=16 and F=18 one-doubled cap shells, which contribute `1.551396e-9`. Including all three cap shells and `R_n11` gives `total=0.014998992241382946`, margin `1.007758617e-6 > 1e-6 > 0`; adding the two-doubled and new low shells gives margin `1.007628277e-6 > 1e-6`. The witness survives; the corrected margin should be cited.
2. **Propagation note.** Some earlier consumer text quotes the pre-`R_n11` row `0.014991710657798652`, margin `8.289342e-6`; representation theorems are unaffected and the certificate headline is superseded by the complete row above. Independent exact interval certificates tighten the corrected ceilings to F4* `[0.600170,0.600180]` and Hcorr `[0.5567,0.5568]`.
3. **Rounding.** `beta_eff/2.2 = 2.756620428e7` is below 2.76e7 strictly, so use `>2.75e7`; `B_deg2=1.538812106e-5` is 27.9x below the 0.539 margin `4.29e-4` (not two full orders).
4. The complete cap/two-doubled arithmetic confirms cap weights are not determined by link-degree profile alone (`24` anomalous caps weight 3 vs 960 normal weight `260/27`); this is a finite combinatorial counterexample, not an actual-Wilson statement.

## Reproducibility verdict

Independent clean rerun: **PASS** (7 suites, 147/147 exact assertions, 86 pinned inputs verified, stdlib-only audit clean, 22/22 clean-room script replays, 10/10 corruption tests). The bundle is a reproducibility artifact for fixed-coupling finite/exact computations; the positive weighted all-order multi-sheet tail, finite-shell completeness beyond known F<=18 sectors, crossover beta=2.2, and actual 4D SU(2) Wilson mass gap/continuum remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
