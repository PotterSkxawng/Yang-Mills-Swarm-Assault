# 4D_SERIES_HIGHER - actual 4D SU(2) block-map graph coefficients through area 14, leading mixed-spin/intersection terms, Borel singularities, `c_r>2.69` and large-cube tests

**Follow-up to:** report (`[internal archive]`)
**Working dir (all outputs):** `[internal archive]`
**Labels used strictly:** `QUOTE`, `PROVED`, `PROVED-CONDITIONAL`, `NUMERICAL`, `CONJECTURE`.

---

## 0. Verdict at a glance

1. **Exact connected graph coefficients through area 14 (`PROVED`, exact finite enumeration + exact Fraction spin networks).** On the local cluster (equal to every `L^4` torus with `L>=6` through area 14), with
   \[
   \rho_j:=\frac{a_j}{a_0}=\frac{(2j+1)I_{2j+1}(\beta)}{I_1(\beta)},\qquad
   \rho_{1/2}=2R,\quad R=\frac{I_2}{I_1},\quad \rho_1=\frac{3I_3}{I_1},\quad \rho_{3/2}=\frac{4I_4}{I_1},
   \]
   the connected-surface expansion of the coarse-plaquette fundamental character is
   \[
   \begin{aligned}
   \langle\chi_{1/2}(V_P)\rangle_{\mu^c}
   &=\frac18\rho_{1/2}^{4}+\frac18\rho_{1/2}^{8}+\frac{21}{32}\rho_{1/2}^{10}
     +\frac{77}{512}\rho_{1/2}^{12}+\frac{89}{64}\rho_{1/2}^{14}\\
   &\quad+\frac{10}{81}\rho_{1/2}^{4}\rho_{1}^{6}
     +\frac{3}{256}\rho_{1/2}^{13}\rho_{3/2}
     +\text{(all-fundamental area 16 and higher mixed terms)},
   \end{aligned}
   \tag{0.1}
   \]
   or in `R^A`: `2 R^4 + 32 R^8 + 672 R^10 + 616 R^12 + 22784 R^14`. Counts/amplitude sums by area:
   | area `A` | connected supports | amplitude distribution | amplitude sum `I_A` | coeff of `R^A` |
   |---:|---:|---|---:|---:|
   | 4 | 1 | `1/8 x1` | `1/8` | `2` |
   | 8 | 16 | `1/128 x16` | `1/8` | `32` |
   | 10 | 96 | `1/512 x16`, `1/128 x80` | `21/32` | `672` |
   | 12 | 308 | `1/2048 x308` | `77/512` | `616` |
   | 14 | 3424 | `1/8192 x800`, `1/2048 x2600`, `1/1024 x24` | `89/64` | `22784` |

   **Correction to report area 10 (`PROVED`).** report's `surface_enum.py` stopped at the first boundary closure of its fixed-min-link recursion and missed 56 connected area-10 supports (closed cube-bubble cycles attached to the 2x2 sheet; all amplitude `1/128`). Its 40 found supports and their amplitudes are a subset of the 96 and unchanged, but the exact area-10 coefficient is `21/32 rho_{1/2}^{10} = 672 R^{10}`, not `7/32 rho_{1/2}^{10}=224 R^{10}`; its Borel log coefficient is `-13440/pi`, not `-4480/pi` (`PROVED`).

2. **Exact 4^4 wrapping corrections (`PROVED`, exact finite enumeration).** On the periodic `4^4` torus, areas 4, 8, 10 are unchanged; at area 12 there is exactly **one** extra wrapping support-the `4x4` torus plane minus the coarse `2x2` block (12 plaquettes, amplitude `1/8192`)-so amplitude sum `1233/8192`, coeff of `R^12` `1233/2`, Borel log coefficient `-14796/pi`. At area 14 there is no new support; 16 pairs of distinct local lifts around the torus are identified two-to-one, giving 3408 supports, amplitude distribution `800 x 1/8192 + 2584 x 1/2048 + 24 x 1/1024`, sum `177/128`, coeff of `R^14` `22656`, log coefficient `-634368/pi`. Relative log-coefficient changes vs bulk are `+0.081%` (area 12) and `-0.562%` (area 14); for every `L>=6` torus the bulk coefficients are exact through area 14 (minimal noncontractible closed 2-cycle has area `>=24 > 18`).

3. **Evaluator correction (`PROVED` exact checks).** report's `spinint.py` lacks the oriented-epsilon sign needed at links with `>=4` slots (it gives `86/27` instead of `2` for a single loop to the fourth power). Our `spinint_fixed.py` uses oriented epsilon edges (following report's corrected pairing) and passes `int chi_{1/2}^2=1`, `int chi_{1/2}^4=2`, cube `1/16`, manifold formula `2^{V-E}`, and loop-reversal invariance. Old vs fixed discrepancy: `0/96` at area 10, `8/308` at area 12 (`5/6144` vs true `1/2048`), `288/3424` at area 14. All corrected amplitudes are positive; every manifold support (max link multiplicity 2) satisfies amplitude `2^{V-E}` (`PROVED` exact checks: area 10 16/96, area 12 308/308, area 14 800/3424).

4. **Mixed-spin and intersection terms (`PROVED` exact patch enumeration/C evaluation, `NUMERICAL` C cross-checks).** Degree-2 links force equal face spins, so mixed spins occur only on branched patches (degree-4 links). Within support area `<=14`, **no mixed-spin term exists below total activity cost 16**; the leading mixed terms at cost 16 are exactly:
   - **Bubble spin-1 (case A):** 80 area-10 supports with a 6-face free cube-bubble patch, all six bubble faces spin 1 (`n=2`), amplitude `1/648` each; sum `10/81`; term `(10/81) rho_{1/2}^4 rho_1^6`.
   - **Intersection spin-3/2 (case B):** 24 area-14 supports with four degree-4 links and patch sizes `(5,5,1)` free plus fixed patch size 3; the single size-1 face carries spin `3/2` (`n=3`), amplitude `1/2048` each; sum `3/256`; term `(3/256) rho_{1/2}^{13} rho_{3/2}`.
   Both have support area `<=14` and total activity cost `16`; their leading small-`beta` coefficient is `5/169869312 beta^16` (A) and `1/33554432 beta^16` (B). Area-14 mixed patterns next appear at extra cost `>=6` (bubble spin-1) or `>=10` (10-face free patch); area 12 supports have no free patch (all 308 forced fundamental).

5. **Nearest Borel singularities and coefficients (`PROVED` algebra from report closure + exact Stirling asymptotics; `NUMERICAL` extraction).** Every finite product/ratio of Bessel ratios in (0.1) has its nearest Borel singularity at exactly `t=2`, with no singularity in `|t|<2` (`QUOTE`/`PROVED` report hypergeometric zero-balanced `B_n(t)~(-1)^n pi^{-1} log(1-t/2)+analytic` and product/ratio rules). Normalize `hat rho_j=rho_j/(2j+1)`; its leading log coefficient at `t=2` is `-2/pi` for half-integer spin (`n=2j` odd) and `0` for integer spin (`n` even; then the next singular term is `(t-2)log(1-t/2)`, e.g. `rho_1=3I_3/I_1` has subleading `k E_k -> -48/pi`, `rho_1^6` has `k E_k -> -69984/pi`). Therefore for any term `C * prod_f rho_{n_f/2}`,
   \[
   C_{\log}(t=2)=-\frac{2 N_{\rm odd}}{\pi}\,C\prod_f(n_f+1),
   \qquad N_{\rm odd}=\#\{f:n_f\ \text{odd}\},
   \]
   and `E_k := k 2^k [z^k]/k! -> E_lim = -C_log`. Exact values:
   | term | exact leading `C_log` | exact `E_lim=-C_log` |
   |---|---|---:|
   | bulk area 4 / 8 / 10 / 12 / 14 (`R^A` part) | `-16/pi`, `-512/pi`, `-13440/pi`, `-14784/pi`, `-637952/pi` | `5.093`, `162.975`, `4278.085`, `4705.893`, `203066.429` |
   | `4^4` area 12 / 14 | `-14796/pi`, `-634368/pi` | `4709.713`, `201925.606` |
   | mixed A `(10/81) rho_{1/2}^4 rho_1^6` | `-11520/pi` | `3666.930` |
   | mixed B `(3/256) rho_{1/2}^{13} rho_{3/2}` | `-10752/pi` | `3422.468` |

   Cumulative log coefficients do not cancel: bulk through area 14 is `-666704/pi`; adding mixed cost 16 gives `-688976/pi` (`PROVED` exact sum). Raw `E_k` converges slowly (1/k and higher); `t_est(k=80)` is `1.9877-1.9975` for `R^4..R^14` and `1.977/1.984` for A/B, all approaching `2`. **Numerical correction to report's error bars (`NUMERICAL`):** its 6-point Richardson `E_lim` errors of `1e-6` were extrapolation artifacts; at `k=80` raw `E_k` is still `22%` below limit for unscaled `R^8` (`3.968` vs `16/pi=5.093`), `28%` below for `R^10` (`4.594` vs `20/pi=6.366`), and `59%/46%` below for unscaled A/B (`12282` vs `29702`; `157275` vs `292051`). A degree-3 fit in `1/k` over `k=50..90` recovers A/B limits to `1.2%/0.4%` and `R^10` to `3e-5`; exact algebra fixes the coefficients.

6. **Uniform `c_r>2.69` test (`PROVED` algebra/arithmetic; full-4D resummation `CONJECTURE`/not proved).** Because the nearest graph-term Borel singularity is exactly `t=2 < c_*=3pi^2/11=2.691710`, **no uniform Borel disk `|t|<c_r` with `c_r>c_*` exists for the termwise graph expansion**. Along one-loop tuning `beta_k=s k`, `s=log2/c_*`, `e^{-2 beta_k}=2^{-0.7430 k}` versus target `2^{-k}`: budget ratio (without `n_0`) is `5.94` at `k=10`, `1242.6` at `k=40`; with tolerance `K/(4 n_k)` (`K=1,n_0=2`) the ratio `e^{-2 beta_k}/tol` grows `47.5, 282, 9941` at `k=10,20,40`. Higher-area log coefficients grow in magnitude (no cancellation), so adding more graph terms only strengthens the `t=2` singularity. Thus report's statement that the graph coefficients present "no kinematic obstruction" to `c_r>c_*` is misstated for the graph series itself: the planar `t_j->0` cascade is absent, but the fixed Bessel `t=2` is already below `c_*` and fails the dyadic budget. Whether the **full** infinite-area 4D block-map/H2 Borel transform cancels the Bessel `t=2` and has first singularity `>c_*` (e.g. `12pi^2/11` or `2pi^2`) is not proved by these finite-area terms (`CONJECTURE`/not proved); no `(H2)` proof or counterexample is produced.

7. **Large-cube `O(1/n)` scaling test (`PROVED` exact finite-volume; `NUMERICAL` trial/tolerance scaling; SU(2) optimal `C_B` scaling not proved).** The local graph coefficients are **exactly volume-independent for cube side `n>=3`** (`L=2n>=6`) through support area 14 / total cost 16; the `n=2` (`4^4`) deviations are only the tiny wrapping terms of item 2 (`+0.081%` at area 12, `-0.562%` at area 14 in `C_log`), with no smooth `1/n` tail. Hence these local graph coefficients cannot supply the H2 large-cube `O(1/n)` quadratic-form boundary-layer bound; that remains an independent open input (S2). The exact `O(beta^2)` single-coarse-plaquette trial ratio `R_B^0(n)=1-3/((2n+1)(2n+3))=1-3/(4n^2)+O(n^-3)` approaches `1` from below as `O(1/n^2)` (`1-R_B^0` times `n^2`: `0.343,0.485,0.594,0.665,0.705,0.727,0.747` for `n=2..512`), and its deficit relative to the tolerance `K/(4n)` scales as `(1-R_B^0)/(1/(4n))~3/n` (`0.686` at `n=2`, `0.045` at `n=64`). Along dyadic `n_k=2^k n_0` (`n_0=2`), `c_r=2` fails the tolerance while `c_r=6pi^2/11` passes (ratios `0.25, 7.8e-3, 7.6e-6, 7.3e-12` at `k=5,10,20,40`); the optimal SU(2) `C_B-1` sign/scaling remains `QUOTE`/not proved as in `H2_HT_ROUND2`/`H2_TWOLOOP`.

---

## 1. Conventions, definitions, and exact evaluation

Wilson weight `w_beta(U)=e^{beta cos theta}=sum_{j>=0} a_j(beta) chi_j(U)`, with `a_j=2(2j+1) I_{2j+1}(beta)/beta`, `a_0=2I_1/beta`; normalized activities `rho_j=a_j/a_0=(2j+1)I_{2j+1}/I_1` (`PROVED`/`QUOTE` DN_SERIES_EXT, report). On a torus, the coarse `b=2` plaquette `V_P` is the outer holonomy of a `2x2` fine square. Expanding the numerator of `langle chi_{1/2}(V_P)rangle` in face spins and dividing by the partition function leaves
\[
\langle\chi_{1/2}(V_P)\rangle_{\mu^c}
=\sum_{\substack{S\ {\rm connected}\\ \partial S=\partial P}}\ \sum_{\{n_f\ge1\}} A_S(\{n_f\})\prod_{f\in S}\rho_{n_f/2},
\tag{1.1}
\]
where `A_S` are exact SU(2) spin-network integrals (`PROVED` finite algebra; `QUOTE` report/DN_SERIES_EXT conventions). All support amplitudes in this report are exact `Fraction`s; all series/Borel numerical values are `Decimal` (120 digits) or exact algebra.

- **Support enumeration (`PROVED` computer-assisted exact).** `chain_enum_fast.py` encodes plaquettes/links as integers, enumerates every connected 2-chain with boundary equal to the 8-link loop by boundary-XOR recursion, choosing the boundary link with fewest unused candidate plaquettes, and continues after a boundary closure by seeding every unused plaquette sharing a link with the current support. The continuation is necessary: stopping at first closure reproduces report's 40 area-10 supports and misses 56 attached cube-bubble supports. Validation (`checks_output.txt`): all 3845 bulk and 3830 `4^4` supports have boundary exactly `B0`, are link-connected, distinct, and amplitudes reproduce on reload.
- **Bulk vs torus.** `bulk` is the infinite lattice (coordinate box wide enough for area `<=14`; equal to any `L>=6` torus by the minimal noncontractible 2-cycle area argument). `4^4` uses exact `mod 4` links and includes wrapping. We also checked every bulk support mapped mod 4 to the torus support set (counts in §2).
- **Spin-network evaluator.** `spinint_fixed.py` (oriented epsilon edges, exact `Fraction`s) is used for all-fundamental amplitudes; its basic loop checks are `∫chi^2=1`, `∫chi^4=2`; the old report evaluator fails the latter and disagrees on `8/308` area-12 and `288/3424` area-14 supports, while agreeing on all area-10 supports. Mixed-spin amplitudes use exact Chebyshev expansion `chi_{n/2}(U)=U_n(chi_{1/2}(U)/2)` in `spin_eval.c` (C, exact `__int128`, validated on `∫chi_1^2=∫chi_{3/2}^2=1`, `∫chi_1 chi_{3/2}=0`, cube uniform spin-1 `=1/81`, and the report loop tests).

---

## 2. Exact supports and coefficients

### 2.1 Support structure (`PROVED` exact counts)

| mode | area | supports | max link mult (incl. boundary) | manifold supports | `#deg4 links` distribution `0/1/2/4` | fixed/free patch types |
|---|---:|---:|---:|---:|---|---|
| bulk | 4 | 1 | 2 | 1 | 1/0/0/0 | `(1,0)` |
| bulk | 8 | 16 | 2 | 16 | 16/0/0/0 | `(1,0)` |
| bulk | 10 | 96 | 4 | 16 | 16/80/0/0 | `(1,0):16`, `(1,1):80` |
| bulk | 12 | 308 | 4 | 300 | 300/8/0/0 | `(1,0):308` |
| bulk | 14 | 3424 | 4 | 800 | 800/2336/264/24 | `(1,0):800`, `(1,1):2600`, `(1,3):24` |
| `4^4` | 12 | 309 | 4 | 301 | 301/8/0/0 | `(1,0):309` |
| `4^4` | 14 | 3408 | 4 | 800 | 800/2304/280/24 | `(1,0):800`, `(1,1):2584`, `(1,3):24` |

(4,8,10 identical on `4^4`; full CSV in `table_support_structure.csv`.) The 24 `(1,3)` area-14 supports are the four-degree-4-link intersections (`patch sizes 5,5,1 free + 3 fixed`), source of the leading intersection mixed term; the 1584 `(1,1)` + 1016 `(1,1)`-with-two-deg4-link supports carry free 6- or 10-face bubble patches (mixed spins at extra cost 6 or 10).

### 2.2 Exact expansions and wrapped corrections (`PROVED`)

Bulk series in `z=1/beta` (exact rational coefficients through `z^6` in `table_graph_loworder_higher.csv`):
```
2 R^4     = 2 -12z +30z^2 -75/2 z^3 +45/2 z^4 -81/32 z^5 +9/8 z^6 + ...
32 R^8    = 32 -384z +2112z^2 -6960z^3 +15120z^4 -22401z^5 +22572z^6 + ...
672 R^10  = 672 -10080z +70560z^2 -303660z^3 +892080z^4 -7511049/4 z^5 +2889810z^6 + ...
616 R^12  = 616 -11088z +94248z^2 -500346z^3 +1850310z^4 -40268151/8 z^5 +20733867/2 z^6 + ...
22784 R^14= 22784 -478464z +4784640z^2 -30203040z^3 +134568000z^4 -448302078z^5 +1154055168z^6 + ...
```
`4^4` differs only by `(1/2) R^12 = (1/8192) rho_{1/2}^{12}` added at area 12 and `-128 R^14` at area 14 (`PROVED` exact wrap/support comparison). Bulk vs `4^4` exact finite-volume table (`table_finite_volume_scaling.csv`):
| area | bulk amp sum / `4^4` amp sum | bulk `c_R` / `4^4` `c_R` | bulk `C_log` / `4^4` `C_log` | rel. `C_log` diff |
|---:|---|---|---|---:|
| 4,8,10 | same | same | same | 0 |
| 12 | `77/512` / `1233/8192` | `616` / `1233/2` | `-14784/pi` / `-14796/pi` | `+8.12e-4` |
| 14 | `89/64` / `177/128` | `22784` / `22656` | `-637952/pi` / `-634368/pi` | `-5.62e-3` |

### 2.3 Mixed-spin / intersection coefficients (`PROVED` exact; `NUMERICAL` C checks)

- Patch analysis (`mixed_structures.csv`): degree-2 links merge faces into spin patches; a patch touching the boundary loop or a boundary degree-2 link is fixed to spin `1/2`; at each degree-4 link, allowed spin tuples satisfy total parity even and polygon inequality `max n <= sum others` (sufficient for SU(2) singlet existence). Enumerating all patterns with extra activity cost `<=10` gives minimal nonzero extras:
  - area 4, 8, 12: **none** (area 12 all 308 supports one fixed patch; the 8 branched supports have a degree-4 link but no free patch);
  - area 10: 80 supports `(4 fixed, 6 free)` with minimal extra `+6` (all six free faces `n=2`, spin 1); 16 smooth supports none;
  - area 14: 24 intersection supports with minimal `+2` (`n=3` spin-3/2 on the size-1 patch); 1584 bubble supports minimal `+6` (`n=2` on size-6 patch); 1016 free-10 supports minimal `+10`.
- Leading mixed cost-16 terms (exact amplitudes all equal within each case; `table_mixed_spin_terms.csv`, `table_mixed_coeffs.csv`, `table_mixed_loworder_exact.csv`):
  - **Case A:** 80 supports × `1/648` = `10/81`; term `(10/81) rho_{1/2}^4 rho_1^6`; exact `z`-series starts `1440 -43200 z +626400 z^2 -5823000 z^3 + ...`; leading small-`beta` term `5/169869312 beta^16`.
  - **Case B:** 24 supports × `1/2048` = `3/256`; term `(3/256) rho_{1/2}^{13} rho_{3/2}`; exact `z`-series starts `384 -10368 z +134784 z^2 -1118160 z^3 + ...`; leading small-`beta` term `1/33554432 beta^16`.
  - Both cases are identical on `4^4` (area 10 and the 24 intersection supports are local; verified mapped support sets equal, `PROVED`).
- Exact C cross-check (`NUMERICAL`, exact integer arithmetic): cube uniform spin-1 amplitude `1/81`; single-loop character orthogonality `∫chi_j chi_k=δ_{jk}` for `j,k in {1/2,1,3/2}`; all 80 case-A and 24 case-B amplitudes positive as listed; Chebyshev polynomial expansion exact.

---

## 3. Borel singularities and coefficients

### 3.1 Exact algebra (`PROVED` / `QUOTE` report)

For `c_n(beta)=2I_{n+1}/beta`, report proves `\mathcal B c_n(t)={}_2F_1(n+1+1/2,1/2-(n+1);1;t/2)` with log branch at `t=2` and coefficient `(-1)^n/pi` (`QUOTE`). Consequently for `S_m=I_m/I_1` normalized to `S_m(0)=1`, the leading log coefficient is
\[
C(S_m/I_1)=\frac{(-1)^{m-1}-1}{\pi}
=\begin{cases}-2/\pi,&m\ \text{even (half-integer spin)},\\ 0,&m\ \text{odd (integer spin)},\end{cases}
\]
and `rho_j=(2j+1)S_{2j+1}/I_1` has constant `2j+1` and log coefficient `-(2j+1)2/pi` iff `2j` is odd. Product endpoint rule (report closure + exact Borel algebra) gives the formula in §0; for integer-spin-only products, expansion of the zero-balanced ratio via Stirling gives `b_k ~ c 2^{-k}/k^2`, i.e. singular term `(c/2)(t-2)log(1-t/2)` at the same location `t=2`: for `S_3`/`rho_1=3Q` `c=-16/pi` / `-48/pi`, for `rho_1^m` `c=-16 m 3^m/pi` (`PROVED` exact asymptotics; verified `NUMERICAL`: `kE_k=-15.78` at `k=80`, `-15.72` at `k=90` for `rho_1` vs `-48/pi=-15.279`; `rho_1^6` `-13707`, `-14489` vs `-69984/pi=-22276.6`, slow).

Exact data table (`table_graph_higher.csv`, `table_mixed_borel.csv`, `table_integer_only_borel.csv`). All terms have nearest singularity exactly `t=2`; no `t<2` term appears, and no cancellation of the leading log occurs for any actual graph term because every support has at least one half-integer-spin face (the boundary loop forces an odd total parity; the leading mixed terms have 4 and 14 odd faces). Cumulative bulk `C_log`: `-16/pi` (area4), `-528/pi` (<=8), `-13968/pi` (<=10), `-28752/pi` (<=12), `-666704/pi` (<=14); adding mixed cost16 `-11520/pi -10752/pi` gives `-688976/pi` (`PROVED` exact).

### 3.2 Numerical extraction and correction to report's Richardson claims (`NUMERICAL`)

`table_borel_sequences.csv` gives raw `E_k` to `k=90` for `R`, `R^4`, `R^8`, `R^10`, `R^12`, `R^14`, mixed A/B, and integer-only checks. `E_k` approaches its exact target slowly from below (or above for integer-check `kE_k`); e.g. unscaled `R^8`: `E_40=3.059`, `E_80=3.968`, `E_90=4.082` vs `16/pi=5.093`; unscaled `R^10`: `3.274, 4.594, 4.767` vs `20/pi=6.366`; `R^14`: `E_80=5.802` vs `28/pi=8.913`; unscaled A `E_80=12282`, `E_90=13600` vs `29702`; unscaled B `157275,168613` vs `292051`. `t_est(k=80)` lies in `1.9877-1.9975` (`R^A`) and `1.9768/1.9842` (A/B), consistent with `t=2`. report's 6-point Richardson `E_lim` error estimates (`~1e-6`) are refuted as numerical artifacts: extrapolating a degree-5 polynomial in `1/k` over `k=40..89` wildly overshoots slow convergence; exact algebraic coefficients remain valid, and our degree-3 `1/k` fit over `k=50..90` recovers e.g. `R^10` to `3e-5`, `A`/`B` to `1.2%/0.4%` (`NUMERICAL`).

---

## 4. Uniform `c_r>2.69` and large-cube `O(1/n)` tests

### 4.1 `c_r` test (`PROVED` algebra/arithmetic; full-4D `CONJECTURE`)

`c_*=3pi^2/11=2.6917102912`, one-loop dyadic slope `s=(11/(3pi^2))log2=0.2575118068` (`QUOTE` report/H2_HT_ROUND2). For every actual graph term, the nearest Borel singularity is at `t=2 < c_*`; thus the termwise graph Borel transforms do **not** admit any uniform disk `|t|<c_r` with `c_r>c_*`. Along tuning, `e^{-2 beta_k}=2^{-(2/c_*)k}=2^{-0.7430k}` fails to beat `1/n_k=2^{-k}/n_0` (`table_c_r_budget.csv`, `table_dyadic_large_n.csv`):
| channel | `c_r` | `c_r/c_*` | `e^{-c_r beta_k}/2^{-k}` at `k=10` | at `k=40` | budget |
|---|---:|---:|---:|---:|---|
| planar block | 0.5 | 0.186 | `282.6` | `6.38e9` | FAIL |
| **graph Bessel `t=2`** | **2.0** | **0.743** | **`5.94`** | **`1.24e3`** | **FAIL** |
| threshold `c_*` | 2.69171 | 1 | `1` | `1` | border |
| conservative 4D `6pi^2/11` | 5.38342 | 2 | `9.77e-4` | `9.09e-13` | PASS |
| local OPE `12pi^2/11` | 10.7668 | 4 | `9.31e-10` | `7.52e-37` | PASS |
| instanton `2pi^2` | 19.7392 | 7.333 | `8.61e-20` | `5.48e-77` | PASS |

With explicit `O(1/n)` tolerance `K/(4n_k)` (`n_0=2,K=1`), the `c_r=2` remainder/tolerance ratio is `19.5, 47.5, 282, 9941` at `k=5,10,20,40`, while `c_r=6pi^2/11` gives `0.25, 7.8e-3, 7.6e-6, 7.3e-12` (`PROVED` arithmetic). Therefore: the planar `t_j->0` obstruction is absent, but the fixed Bessel `t=2` singularity is already an obstruction to `c_r>2.69` for the graph expansion itself; only a resummed full 4D block-map/H2 Borel transform with cancellation of the `t=2` singular part and first singularity `>c_*` could pass, and that remains `CONJECTURE`/not proved (no proof/counterexample of `(H2)`).

### 4.2 Large-cube `O(1/n)` test (`PROVED` exact finite-volume; `NUMERICAL` scaling; SU(2) target not proved)

- **Exact graph finite-volume scaling:** all bulk counts/amplitudes through support area 14 (and mixed cost 16) are independent of cube side `n>=3` (`L=2n>=6`); the `n=2` (`4^4`) difference consists of the single area-12 wrapped punctured plane (`+1/8192` amplitude, `+0.081%` in `C_log`) and 16 area-14 torus identifications (`-1/128` amplitude, `-0.562%` in `C_log`), with no `1/n` tail (`table_finite_volume_scaling.csv`, `PROVED` exact). Thus local graph coefficients cannot test or supply the H2 quadratic-form `O(1/n)` large-cube boundary estimate.
- **Large-cube trial/tolerance scaling (`PROVED` arithmetic from H2_CHARACTERS formula; `NUMERICAL` table):** `R_B^0(n)=1-3/((2n+1)(2n+3))` has `n^2(1-R_B^0)->3/4` (`0.343,0.485,0.594,0.665,0.705,0.727,0.747` at `n=2,4,8,16,32,64,512`), i.e. `O(1/n^2)` deficit approaching `1` from below, not `K/n`; its ratio to tolerance `K/(4n)` is `(1-R_B^0)/(1/(4n))~3/n` (`0.686,0.485,0.297,0.166,0.088,0.045,0.0058` for `K=1`; `table_large_cube_scaling.csv`). The tolerance requirements `K/(4n)` are `0.125, 0.03125, 0.003906, 0.000488` for `n=2,8,64,512` (`K=1`). The true SU(2) optimal `C_B-1` sign/`1/n` shape remains not proved (`QUOTE` H2_HT_ROUND2 §5 / H2_TWOLOOP); no claim beyond these exact finite-volume and arithmetic tests is made.

---

## 5. Status table

| Item | Result | Label |
|---|---|---|
| Bulk connected supports/amplitudes through area 14 | counts `1,16,96,308,3424`; sums `1/8,1/8,21/32,77/512,89/64`; expansion (0.1) | `PROVED` exact enumeration/Fractions |
| report area-10 completeness correction | missing 56 attached-cube supports; `21/32 rho_{1/2}^{10}=672 R^{10}`, `C_log=-13440/pi` (not `7/32,224,-4480/pi`) | `PROVED` |
| `4^4` wrapping corrections | area 12: `+1` support `1/8192`, sum `1233/8192`, `C_log=-14796/pi`; area 14: 16 torus identifications, sum `177/128`, `C_log=-634368/pi`; none for `L>=6` thru 14 | `PROVED` |
| Spin-network evaluator | oriented-epsilon correction; old evaluator disagrees on 8/308 area-12, 288/3424 area-14; manifold `2^{V-E}` checks pass | `PROVED` + `NUMERICAL` |
| Mixed-spin/intersection leading terms | first mixed at cost 16: `(10/81)rho_{1/2}^4 rho_1^6` (`1/648` x80) and `(3/256)rho_{1/2}^{13}rho_{3/2}` (`1/2048` x24); none below cost 16 within area<=14 | `PROVED` exact patch/C evaluation + `NUMERICAL` cross-check |
| Nearest Borel singularity / coefficients | all finite graph terms `t=2`, no `t<2`; exact `C_log=-2 N_odd coef prod(n+1)/pi`; bulk area 4..14 `-16,-512,-13440,-14784,-637952` `/pi`; mixed A/B `-11520,-10752` `/pi`; integer-only next `(t-2)log` (`rho_1: -48/pi`, `rho_1^6:-69984/pi`) | `PROVED` algebra + `NUMERICAL` `t_est`/fits |
| report Richardson error claims | 6-pt `1e-6` errors are extrapolation artifacts; raw `E_k(80)` still 20-60% below limits; exact algebra unchanged | `NUMERICAL` |
| Uniform `c_r>2.69` test | graph terms have `t=2<2.69171`, budget FAIL (`5.94` at k10, `1241` at k40); only a resummed full 4D transform cancelling `t=2` could pass | `PROVED` arithmetic / `CONJECTURE` for full resummation |
| Large-cube `O(1/n)` test | local graph coefficients exactly volume-independent for `n>=3` thru cost16; `n=2` wrapping only `+0.08%/-0.56%`; trial `R_B^0` deficit `O(1/n^2)`; tolerance/`c_r` ratios tabulated; optimal SU(2) `C_B` scaling not proved | `PROVED` finite-volume / `NUMERICAL` arithmetic / `QUOTE` open |
| Full 4D `(H2)` / block-map Borel theorem | not proved; no counterexample produced | not proved (`CONJECTURE` only for positive completion) |

---

## 6. Files and reproducibility

All files in `[internal archive]`; pure Python stdlib + C. Run `sh run_all.sh` (compiles `spin_eval.c`, enumerates bulk and `4^4`, evaluates amplitudes/mixed terms, writes all CSVs, runs `verify_all.py | tee checks_output.txt`). Full enumeration takes about 1-2 min per mode in Python; mixed case A C evaluation is the slowest step (80 jobs, CPU ~1 min; wall time depends on machine load).

- `4D_SERIES_HIGHER.md` - this report.
- `chain_enum_fast.py`, `build_supports.py` - exact integer-encoded support enumeration (`bulk`, `4^4`), cached `supports_bulk_14.pkl`, `supports_4_14.pkl`; `chain_enum.py` is the initial tuple-code exploratory version.
- `spinint_fixed.py`, `spinint.py` (old report evaluator retained for discrepancy check), `spin_eval.c`, `spin_eval` (compiled C mixed-spin evaluator) - exact spin-network evaluation.
- `amp_eval.py` - exact all-fundamental amplitudes and `table_bulk_amplitudes.csv`, `table_4_amplitudes.csv`, `table_bulk_graph_coeffs.csv`, `table_4_graph_coeffs.csv`, `amps_bulk.pkl`, `amps_4.pkl`.
- `mixed_scan.py`, `mixed_fix` logic documented in `table_mixed_spin_terms.csv`/`table_mixed_coeffs.csv` - mixed patch inventory/evaluation (`mixed_structures.csv`).
- `exact_series_higher.py` - exact low-order series and activity inventory (`table_graph_loworder_higher.csv`, `table_mixed_loworder_exact.csv`, `table_activity_inventory.csv`).
- `borel_analysis.py` - exact/high-order Borel tables and budgets (`table_RQT_exact.csv`, `table_graph_higher.csv`, `table_mixed_borel.csv`, `table_integer_only_borel.csv`, `table_borel_sequences.csv`, `table_c_r_budget.csv`, `table_cumulative_logcoeff.csv`, `table_finite_volume_scaling.csv`, `table_large_cube_scaling.csv`, `table_dyadic_large_n.csv`).
- `table_support_structure.csv` - patch/link-multiplicity inventory.
- `verify_all.py`, `checks_output.txt` - validation log (boundary/connectivity, amplitude re-evaluation, wrapping map, manifold formula, old-vs-fixed evaluator discrepancies, mixed sums, exact `E_lim` values, `c_*` budget).
- `run_all.sh` - reproduction script.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
