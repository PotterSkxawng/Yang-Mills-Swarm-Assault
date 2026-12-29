# Fresh external-source watch: late Yates lattice-gauge preprints, credit/licence register, and revised conditional 4Y-M repository

## Integrator card

- **Exact claims / labels:**
  1. **PROVED (source metadata and checksums):** 23 new Brandon Yates Zenodo records were posted after the previous external-watch snapshot (2026-12-23 18:50 UTC): 22 records 25582607..25582900 at 22:03:07-22:21:09 UTC on 23 Dec, plus record 25584932 at 00:32:05 UTC on 24 Dec. Creator query returns 480 unique ids (426 created 22-24 Dec: 25 on 22 Dec, 400 on 23 Dec, 1 on 24 Dec; API total 481, one pagination/total artifact), all listed with `license.id = cc-by-4.0`, 884 distinct file MD5s, 0 duplicate-MD5 groups in the listing. Eleven late PDFs were downloaded and **MD5-verified 11/11 PASS**.
  2. **Source-line verdict on the strongest late lattice preprints (external unrefereed claims; checkable constants independently replayed):** see Section 2. Primary item **Zenodo 25582850**: SU(2) Wilson measure at beta>=1 on a periodic d>=2 lattice, scale-invariant plaquette-curvature norm K_p on a box of side L has typical size T_p=L^(d/p) beta^(-1/2) (p=d/2 gives T_p=L^2 beta^(-1/2)), with crossover side L~beta^(1/4), explicit small-ball and upper/lower tail exponents. All theorem claims are author hand proofs, unrefereed, no Lean; none is a 4D continuum or mass-gap theorem.
  3. **PROVED (source metadata):** `anaxia-research/4Y-M` PR #385 merged at 2026-12-24T01:41:53Z; repository HEAD advanced from `6cc48089cedaf719cde2911d0058bbf42b922460` to `3c9668e2b7a7`. Fresh README is 505 lines / 149,696 bytes, paper title *The Yang-Mills Mass Gap at One Physical Scale*. Status remains **PROVED-CONDITIONAL**: mass gap given one pressure bound (P) / orbit bound (A), Conjecture R.3 beyond beta_W=0.3626 still conjectured, rotated slab bound for 0<beta_W<2/3 proved in the paper not in Lean, analytic inputs enter Lean as hypotheses. Not an unconditional mass-gap proof; kernel replay OPEN.
  4. **PROVED (source/licence facts):** consolidated 34-row credit/licence register covers all load-bearing external source families. Confirmed: Yi Yu Zenodo 25530047 version 10 declares **no licence** (`license` field null) -> cite-only; an external public claim informal/QCD/chiral companion repositories have `license: null` -> cite-only; Balaban CMP articles are Springer TDM metadata only -> cite-only; wirkung-research/ym4d-all13 is PolyForm-NC-1.0.0 with a Noan external system addendum -> cite-only; Alpoge-Sussman, arhancanli, math-commons have no licence -> cite-only.
  5. **Fresh-watch status:** arXiv latest relevant remains `2612.30552v1` (published 2026-12-18, conditional); no new Dec 23-24 4D Yang-Mills mass-gap/existence paper. rStation still 20 papers (no #21). Hexagon 2612 max id `2612.06749` (64 ids beyond 06685), no new Yang-Mills/gauge/mass-gap title found in the new ids. Clay page reads Unsolved; KITP still "November 25, 2026 Update"; Shoal public map page live (title states uniqueness and mass gap open); Other Mindset table live, unverified.
  6. **Actual 4D SU(2) Wilson existence, continuum limit, mass gap: OPEN** (no change from any external item here).
- **Scope:** external source monitoring, line-locked source/constant verification, credit and licence audit, continuity synthesis; no proof lane and no claim of new Wilson estimates. Labels PROVED apply only to source metadata/checksum/line-lock facts; theorem statements from external preprints are explicitly unrefereed external claims.
- **Constants:** late SU(2) curvature norm `T_p=L^{d/p} beta^{-1/2}`, `p=d/2 -> L^2 beta^{-1/2}`, crossover `L~beta^{1/4}`, small-ball `P(K_p<=eps T_p)<=(C1 eps^3)^{L^d/2}`, upper tail `e^{-N}` for `p<=2` / `N e^{-N^{2/p}}` for `p>2` (`N=L^d`), lower tail `exp[-C3(1+C^2)L^d min(1,2/p)]` under `beta>=C3 C^2` (`p<=2`) or `beta>=C3 C^2 L^{2d/p}` (`p>2`); collective heat-bath moves `sum O_{v,S} <= C_d H`, `gap(H)<=gap(H+)<=(1+C_d)gap(H)`; planar transfer `2 sinh(omega_j/2)=alpha_j`, `r_j=(sqrt(alpha_j^2+4)-alpha_j)/(sqrt(alpha_j^2+4)+alpha_j)`, SU(2) charge-J ratio `->r_*^J`, semisimple gauge-invariant ratio `->r_*^2`; strong-coupling Langevin first-passage percolation `E_t W_R-(kappa beta)^n P(T_R<=ct)` bounded by `C beta^{n+1}`, `P(T_1x2<=s)=1-3e^{-4s}+2e^{-6s}`, `P(T_2x2<=s)=1-11e^{-4s}+24e^{-6s}-(14+12s-8s^2)e^{-8s}`, `a_R=208/3`, SU(2) 4th derivative `1664(3beta/4)^4=1053/2`; chi-squared electric energy mgf `prod(1-theta_e)^{-m/2}`, SU(2) dim-tail `2^{3/2} exp[-(D^2-1)/(4gamma+2D+2)]`; electric-flux moment `exp[(2/N) sum s_e Tr(cosh(rho(H_e)/2)-1)]`, mean Casimir `<=s_e C_rho/2`; SU(2) spin-network bound `|psi|^2 <= e^{1+12/(5(V-1))} prod d_e` (`V=9` exponent `13/10`), character moments `2eps(1-1/d)<=log|chi_d|^{2+eps}<=2eps(1-1/d)+35eps^2`; short-memory error per spin/time `<=pi c gamma Delta^2 theta^m`, 3D SU(2) `100x100x1000` at gamma=10^4, 24 steps error `<0.002`; 4Y-M `Delta=t0^{-1} log(63/32)` given (P)/(A), rotated slab bound `>=1/2 log(2/(3 beta_W))` for `0<beta_W<2/3`, Conjecture R.3 beyond `0.3626`.
- **Files:** `REPORT.md`, `CREDITS_LEDGER.tsv`, `LICENCE_AUDIT.md`, `FRESH_WATCH.md`, `fresh_watch.json`, `yates_all_summary.json`, `yates_late_meta.json`, `evidence/yates_late/` (11 MD5-verified late PDFs), `checks.py`, `checks.log`.
- **One-line public summary:** A fresh watch after the 23 December snapshot found 23 new CC-BY-4.0 lattice-gauge preprints by Brandon Yates (checked constants and checksums), a new merged revision of the conditional 4Y-M Lean repository, and a consolidated source-credit/licence register confirming cite-only boundaries for unlicensed sources.
- **Opening exploited:** the shared external-research continuity log ended at a 2026-12-23 ~18:50 UTC snapshot; credit/licence findings were scattered across separate source audits, and the overnight window (arXiv, GitHub merges, Zenodo late posts, rStation, Hexagon, Shoal, Other Mindset) was unmonitored.
- **Ledger item moved:** external-source audit item of the counterexample/obstruction sweep: OPEN -> line-locked source verdict and consolidated credit/licence register delivered (supporting the final synthesis); no actual-Wilson ledger item closed.

---

## 1. Opening -> result -> ledger change

**Opening.** The previous watch ended 2026-12-23 ~18:50 UTC with 457 Yates records / 403 created 22-23 Dec, latest record 25561414 at 12:39 UTC; 4Y-M pinned at `6cc48089...`; no consolidated licence/credit register for all imported external sources.

**Result.** A fresh primary-source sweep over 2026-12-23 18:50 UTC to 2026-12-24 03:25 UTC (metadata and arithmetic checks in `checks.py` -> `checks.log`; watch facts in `fresh_watch.json` and `FRESH_WATCH.md`) found:
1. **23 late Yates records** (22 posted 22:03-22:21 UTC on 23 Dec + 25584932 at 00:32 UTC on 24 Dec); creator query now 480 unique ids, 426 created 22-24 Dec, all CC-BY-4.0; 11 late PDFs fetched with MD5 11/11 PASS.
2. **Line-locked source verdicts** for 9 late lattice-relevant records (Section 2) and a catalogue of the other 14 late records.
3. **4Y-M new HEAD** `3c9668e2b7a7` after PR #385 merged 2026-12-24T01:41:53Z; still conditional; changed title and new paper-only claims.
4. **Consolidated 34-row licence/credit register** (`CREDITS_LEDGER.tsv`, `LICENCE_AUDIT.md`) with unlicensed/restricted sources marked cite-only.
5. Fresh confirmation that no new 4D SU(2) Wilson existence/continuum/mass-gap proof appeared on arXiv, rStation, Hexagon, Shoal, Clay, KITP in the window.

**Ledger change.** External-source audit item: OPEN -> line-locked source verdict + credit/licence register delivered. Actual-Wilson items remain OPEN.

---

## 2. Late Yates records: line-locked statements (external unrefereed claims)

All records: sole author Brandon Yates; CC-BY-4.0; PDF plus `scripts.zip`; AI assistance acknowledged in the series; no human peer review or Lean verification. Citation form: Brandon Yates, title, Zenodo DOI `10.5281/zenodo.<id>`, 2026, CC-BY-4.0, unrefereed.

| Record | Posted (UTC) | Short title | Key line-locked content/constants | Scope boundary |
|---|---|---|---|---|
| 25582850 | 23 Dec 22:18:34 | Scale-invariant norm of SU(2) lattice curvature on a box | SU(2) Wilson beta>=1 periodic d>=2; K_p = l_p norm of plaquette curvatures on cube side L; T_p=L^{d/p} beta^{-1/2}; p=d/2 gives L^2 beta^{-1/2}; Cor.2: K_{d/2}->0 iff L/beta^{1/4}->0, ->inf iff ratio->inf; small-ball `(C1 eps^3)^{L^d/2}`; upper tail `e^{-N}` (p<=2) or `N e^{-N^{2/p}}` (p>2); lower tail `exp[-C3(1+C^2)L^d min(1,2/p)]` | finite-lattice thermal tail; not mass gap/continuum |
| 25582717 | 23 Dec 22:09:07 | Joint rotations accelerate SU(2) heat bath by at most constant factor | SU(2) Wilson periodic L>=3 any d>=2 beta>=0; sum_{v,S} O_{v,S}(f)<=C_d H(f); gap(H)<=gap(H+)<=(1+C_d)gap(H) | constant-factor speedup only; no new gap bound |
| 25582742 | 23 Dec 22:11:42 | Complete weak-coupling spectrum of planar lattice gauge transfer matrix | compact connected G, finite connected plane graph; 2 sinh(omega_j/2)=alpha_j; r_j=e^{-omega_j}; spectrum converges in l1 to product r_j^{dim(G)/2+n_j}; semisimple gauge-invariant ratio ->r_*^2; SU(2) charge-J ratio ->r_*^J | planar/2+1D fixed graph; not 4D continuum |
| 25582647 | 23 Dec 22:04:50 | Wilson loops under strong-coupling Langevin relax as first-passage percolation | SU(N)/U(N), Haar start; planar disc n plaquettes: `E_t W_R-(kappa beta)^n P(T_R<=ct)<=C beta^{n+1}`; square threshold mu q/(2c); exact P(T_1x2), P(T_2x2); a_R=208/3; SU(2) 4th derivative `1664(3beta/4)^4` | strong-coupling dynamics; not gap/continuum |
| 25582662 | 23 Dec 22:05:42 | Chi-squared bounds for electric energy of links | compact connected G dim m; `E exp(sum theta_e tau_e C_{pi_e})<=prod(1-theta_e)^{-m/2}`; independent (1/2)chi^2_m bound; SU(2) dim>=D probability `<=2^{3/2} exp[-(D^2-1)/(4gamma+2D+2)]` | electric-basis tail; not continuum/gap |
| 25582704 | 23 Dec 22:08:15 | Exponential moments of electric flux | links no two sharing plaquette: mean product `chi_{pi_e}(e^{H_e})/d_{pi_e} <= exp[(2/N) sum s_e Tr(cosh(rho(H_e)/2)-1)]`; SU(N) highest weight `<=prod d_lambda exp(-2J(lambda))`; mean Casimir `<=s_e C_rho/2` | thermal flux tail; not gap |
| 25582729 | 23 Dec 22:09:58 | Pointwise size of SU(2) spin networks; absolute character moments | periodic square lattice V>=9: `|psi|^2<=e^{1+12/(5(V-1))} prod d_e`; without gauge invariance sharp `e prod d_e^2`; D>=4 exponent `2-3/D`; 3D exponent 1; character moments `2eps(1-1/d)<=log|chi_d|^{2+eps}<=2eps(1-1/d)+35eps^2`; 2D-slice Wilson gamma>=64 probability `<=5 gamma^{3/2}(20/sqrt gamma)^V` | 2D slice/D>=4 estimates; not 4D continuum |
| 25582731 | 23 Dec 22:10:50 | Integrating out half vertical links leaves short memory in time | pinned-spin chain error/spin/time `<=pi c gamma Delta^2 theta^m` plus exponentially small cycle term; 3D SU(2) gamma=10^4 on 100x100x1000, 24 memory steps error `<0.002` | 3D SU(2) transfer application; not 4D gap |
| 25582622 | 23 Dec 22:03:59 | Matrix Harnack inequality for random walks on compact Lie groups | conjugation-invariant steps `Hess log k_i>=-kappa_i` give `Hess log u>=-K`, `1/K=sum 1/kappa_i`; bounds `u(x)>=||u||_inf e^{-K d^2/2}`, `|grad log u|<=K d`; SU(2)=S^3 von Mises-Fisher application | auxiliary analysis; not YM proof |

The other 14 late records (25582607, 25582674, 25582685, 25582756, 25582768, 25582778, 25582792, 25582805, 25582823, 25582838, 25582862, 25582881, 25582900, 25584932) are probability/analysis or unrelated: optimal-transport holonomy, conjugation-invariant maps, entropy loss under synchronized updates, spin cutoff, covariance TV bounds, f-divergence monotonicity, gradient spreading, low eigenvalues vs marginal, slow-mode power law, passive memory entropies, semiconvexity along Langevin, low-level truncation, Krylov residual, Fisher-law slowest mode. Catalogue only; no 4D Yang-Mills proof claim.

---

## 3. Credit and licence audit

Full register: `CREDITS_LEDGER.tsv` (34 rows). Summary in `LICENCE_AUDIT.md`.

- **Permissive reuse with attribution:** CC-BY-4.0: Smith Zenodo 24094979; all 480 listed Yates records; Hexagon where stated; hairer/humanise-yang-mills. Apache-2.0: an external public claim formal YM package (preserve NOTICE; no endorsement), Goldstein-Guevara qed3-mass-gap (credit authors + Scott Armstrong for 28 unchanged balaban-lean files), ColinBundschu mass-gap, scottnarmstrong balaban-lean, bharathsrivats fisher-lorentz-formalization. MIT: 4Y-M at new HEAD 3c9668e2b7a7.
- **Cite-only / no reuse grant:** Yi Yu Zenodo 25530047 v10 (license null; do not redistribute package/paper); an external public claim informal/QCD/chiral repositories (license null); arhancanli (no licence file); math-commons/sym (no licence); Alpoge-Sussman (license None); wirkung (PolyForm-NC + Noan external system); Balaban CMP (Springer TDM metadata only); rStation/Shoal/Other Mindset (no explicit reuse licence captured; cite-only/watch).
- **Corrections to prior continuity notes:** late Yates batch supersedes 457/403 count and latest 25561414; four duplicate-twin pairs still resolve individually by record endpoint with identical MD5s but the creator listing returns one of each pair (cite record id used, do not double-count); 4Y-M pin `6cc48089...` superseded by `3c9668e2b7a7`; an external public claim companion licences null confirmed; bharathsrivats README "664 theorems" remains unsupported (304 line-start theorem+lemma tokens over 41 files / 6,028 lines).

---

## 4. Fresh non-Yates watch (2026-12-23 18:50Z to 2026-12-24 03:25Z)

- **4Y-M:** PR #385 merged 2026-12-24T01:41:53Z -> HEAD `3c9668e2b7a7` (commit 21:47:34Z). README 505 lines / 149,696 bytes, title *The Yang-Mills Mass Gap at One Physical Scale*. Still conditional on pressure bound (P) / orbit bound (A); Conjecture R.3 beyond beta_W=0.3626 states "conjectured"; rotated slab bound 0<beta_W<2/3 nonzero electric-flux levels `>=1/2 log(2/(3 beta_W))` "proved in the paper" not Lean; Bessel/probabilistic estimates enter Lean only as abstract-function hypotheses. Other pinned repos unchanged: arhancanli `f81981ce12f3` (07:31Z 23 Dec, no licence); wirkung `64d401c10876` (05:26Z, Noan external system); qed3 `ae798153b56c` (22 Dec 23:23Z, Apache-2.0); math-commons `ee6a34a4bdc8` (02:16Z, no licence).
- **arXiv:** latest relevant `2612.30552v1` published 2026-12-18T11:39:18Z; no new item published >= 2026-12-23 in the Yang-Mills + mass gap query.
- **rStation:** 20 papers, max id 20, no #21.
- **Hexagon 2612:** max id `2612.06749` (64 new ids beyond 2612.06685); scan of new titles found no Yang-Mills/gauge/mass-gap/glueball/Wilson/confinement paper.
- **Shoal:** public page live; title states an external public claim's 2026 Lean construction, uniqueness and mass gap open, Clay problem unsolved; code sign-in gated; prior conclusion (same-account rerun PR #954 not independent) unchanged.
- **Clay/KITP:** Clay page Unsolved; KITP statement still "November 25, 2026 Update" (no 5th statement).
- **Other Mindset:** live markdown table, user-generated unverified content, watch only.
- **Non-Yates Zenodo q="Yang-Mills":** top recent hits are speculative/no-bearing (Dualverse, Hamzah Lean/info-geometry, wormhole, etc.); Yi Yu 25530047 appears with license null confirmed; no new SU(2) continuum/gap proof.

---

## 5. Reproducible checks

`checks.py` is pure Python standard library; output `checks.log` is **51 PASS / 0 FAIL**. It verifies: 34-row ledger schema/uniqueness and licence-boundary rules; corruption tests reject blank licence, unlicensed reuse, duplicate id; 11 late PDFs exist and match Zenodo MD5 checksums 11/11; fresh-watch fields (4Y-M HEAD, arXiv, rStation, Hexagon, Clay/KITP, Shoal); Yates summary counts (480 unique, 481 API total, 400/25/1 by day, 23 late records, 884 file MD5s, 0 duplicate groups); exact arithmetic for late constants (transfer frequency map, FPP probabilities, exit-forest 208/3, SU(2) 4th derivative 1053/2, scale-invariant exponents and crossover, chi-square mgf, spin-network exponent 13/10 at V=9, character moment bounds, Harnack K=4/7, 4Y-M eta identity 1/28684); and public-safety of this report (no slot ids/private paths/internal tool names). Corruption mutations inside the checker confirm altered MD5, stale 4Y-M head, and malformed ledger rows are detected.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
