# Adversarial audit of the strong-coupling representation and weighted multi-sheet tail claims

## Integrator card

- **Exact claims and labels:**
  1. **Independent red-team replication - `PROVED` (70/70 exact checks, 0 failures).** All load-bearing constants and algebra of the two audited lanes survive independent re-derivation from definitions: SU(2) seam tensor `T = P0 x P0 + (1/3) P1 x P1` on all 256 tuples; `6j = -1/3` and twice-spin scan `363` nonzero / `180` negative; Temperley-Lieb loop weight `-2`; seam link-matching table and degree-3 closed form; the unbounded normalized-ratio theorem `R(t) >= sqrt(3) 2^(t-1)` with `P(1+u) = 9900 + 37980u + 56439u^2 + 42352u^3 + 17094u^4 + 3540u^5 + 295u^6` and limit `64/27`; the infinite-rank triangular minor `L(2r,j,j) = 0 (j<r)`, `L(2r,r,r) = 2^(2r)/(2r+1)`; the exact 78-cube graph (`1062` edges, `356` maximal cliques, `P_78`, `8` simple roots, `r_min` in `[0.024190252493510478, 0.024190252493511366]`), five certified threshold brackets below `2.2`, and `w_cube(2.2)/r_min > 1.66`; the anomalous/normal `F=18` cap pair weights `(3,3)` versus `(260/27,12)` with `32` states each, reproduced by an independent geometry and discrete-surface evaluator; cap aggregate `11491264/27`; the closed all-degree-2 support injection `N_n <= 6*5^(n-1)` (proof audited, all `n`) and its finite census `21,604` states, `N_1..N_5 = 0`, `N_6 = 12`; the scalar product-factorization no-go numbers `g_2^4 >= 18`, `rho(2) >= 0.0142239526142133`, per-plaquette lower bounds `0.256031147056` plain and `0.269515675270` profile, thresholds `3.9058 / 3.7104 / 4.1535`; the finite-cutoff seam ranks `0,2,3,...,16` for `K=1..16`, odd lower-bidiagonal minor, and bond-dimension failure bounds `F <= 2D+2` (degree 2) and `F <= 4 floor((D+2)/2)` (degree 3).
  2. **Proof-architecture erratum, conclusion survives - `ERRATUM` / `PROVED` after repair.** Prior reports infer "no positive local delta-pairing / FK tensor" from `rank_Q{A,B,C,D} = 4` and the coefficients `(1/3,1/3,-1/6,-1/6)`. Rank 4 inside the four-tensor span does not by itself exclude positive combinations of the other 20 delta-pairing tensors; the full 24-pairing span has dimension `14`. The conclusion is restored by an elementary stronger argument: in the full pairing basis `T = (1/3)U_id - (1/6)U_P1 - (1/6)U_P2 + (1/3)U_P3`, and `T` has 8 negative matrix entries equal to `-1/6`, while every delta-pairing tensor is entrywise `0/1` nonnegative. Hence no nonnegative combination of all 24 pairings (indeed no entrywise-nonnegative local pairing tensor) equals `T` or `t_{1/2}(beta) T` for any `beta>0`.
  3. **Certificate source erratum - `ERRATUM` (superseded, quantitative only).** The infinite-rank report quotes `total = 0.014991710657798652`, margin `8.289342e-6`, omitting the non-mod-2 `n=11` term `R_n11 = 4x^12*4800 + 4x^16*39321600 = 7.281583584e-6`. Corrected ladder: source-level row `0.014998990690`, margin `1.00931e-6`; exact-enclosure v2 `0.014998992241383`, margin `1.007758617e-6`; exact-enclosure v3 `0.014998992371723`, margin `1.007628277e-6`; current v4 `0.014998992372720`, margin `1.007627280e-6` after the current-wave one-tripled term `<= 9.974050728e-13`. All margins stay positive; `T_0 = 11608` and gap `>= 5.835620465125828e-5` are unaffected.
  4. **Inherited counterexample-source erratum - `ERRATUM`.** A prior report claims doubled and tripled cube counts refute the five-choice count `3*5^(F-1)` at `F=12,18`: `49,152 > 9,375` and `15,045,919,506,432 > 2,288,818,359,375`. Relative to `F = 6k`, these comparisons are false: `N_2 = 49,152 < 3*5^11 = 146,484,375`; the printed tripled value is `9 * N_3`; `N_3 = 1,671,768,834,048 < 3*5^17 = 2,288,818,359,375`. Only `k=4`, `F=24` refutes `3*5^(F-1)` (`N_4 = 20,446,719,959,719,867,318,272 > 3*5^23 = 35,762,786,865,234,375`, ratio `571,731.73`). The all-order divergence theorem is unchanged.
  5. **Label and minor sibling errata - `ERRATUM` (non-load-bearing).** The infinite-rank report's line 111 orders the cap profiles as "link-degree/base `((2,32),)/((2,28),(3,4))`"; the correct pairing is base `{2:32}`, full link-degree `{2:28,3:4}`. A current-wave sibling's tail-ratio line in its closed-support report states `hcap_{k+1}/hcap_k = 4x^2(k+1)/(k+2)^2 <= q = 0.010362`; the coded ratio is `4x/(k+2) = 0.039926` (or `4x(k+1)/(k+2)^2 = 0.038447` for the tighter formula printed in its text). Both exceed `q` and both are below `1/2`, so the tail bound survives after replacing `q`; the printed tail `2.808e-148` uses the coded (looser) `hcap_25 = 3.12754e-26` (the printed tight formula would give `9.09e-157`). The dominant `B_deg2` value is unchanged.
  6. **Minor precision note.** The Temperley-Lieb formula `tr(J^q) = 2(-1)^(q/2)` holds for even `q`; odd traces are `0`.
- **Scope:** Fixed-coupling 4D SU(2) strong-coupling sheet/polymer combinatorics, local link-tensor algebra, exact finite 78-cube graph/Sturm arithmetic, and the conditional fixed-coupling `(M°)` certificate arithmetic only. Actual 4D SU(2) Wilson weak-coupling, crossover `2.2`, mass gap, continuum existence and Clay remain `OPEN`. No toy, finite-model or conditional statement is promoted to an actual-Wilson theorem.
- **Constants:** `N_2=49152`, `N_3=1671768834048`, `N_4=20446719959719867318272`; `3*5^11=146484375`, `3*5^17=2288818359375`, `3*5^23=35762786865234375`; `L(2^6)=4832/63`, `g_2^4>=18`, `rho(2)>=0.0142239526142133`; caps `11491264/27`, anomalous/normal `(3,3)` vs `(260/27,12)`; `R_n11=7.281583584e-6`; witness ladder margins `8.289342e-6` (stale) -> `1.00931e-6` -> `1.007758617e-6` -> `1.007628277e-6` -> `1.007627280e-6`; `T_0=11608`; gap `>=5.835620465125828e-5`; `r_min` in `[0.024190252493510478,0.024190252493511366]`; `w_cube(2.2)=0.040165819655187...`; local ceiling `beta_tree<=2.144940249229<2.2`.
- **Files:** `CLAIM.md`, `REPORT.md`, `redteam.py`, `redteam.log`, `redteam.json`.
- **One-line public summary:** An independent red-team audit confirms the strong-coupling representation and multi-sheet tail constants with 70 exact checks, exposes one proof-architecture gap in the positive loop-gas obstruction (conclusion repaired by entrywise negativity), corrects a stale certificate row and an inherited cube-count erratum, and finds one minor sibling tail-ratio typo, while all actual-Wilson targets remain open.
- **Opening exploited:** Prior-wave representation classification (seam tensor, `6j` signs, Temperley-Lieb loop weight, infinite-rank minor), seam-link algebra and normalized-ratio theorem, exact `F=18` cap anomaly, corrected fixed-coupling witness, and the current-wave claims on closed all-degree-2 support growth, scalar product-factorization exclusion, and finite-cutoff seam rank.
- **Ledger item moved:** Representation classification (cluster/loop-gas/Shearer/clique/parity/non-KP representations for actual Wilson) and weighted multi-sheet tail beyond profile heuristics (seam/degree-3/4/6 links) are moved to audited status: leading claims confirmed in true scope, errata registered (one proof gap repaired, one stale certificate row corrected, one inherited counterexample comparison corrected, one sibling ratio typo corrected), residual blockers named (`OPEN`).

---

## 1. Method

`redteam.py` is a self-contained pure-Python-3-standard-library script (exact `int` and `fractions.Fraction` decisions; floats only for display). It was written from the mathematical definitions without importing sibling checkers. The only file reads are the two explicit cap-counterexample supports from a prior-wave JSON record and the archived certificate-table strings used for line-locking. It prints a PASS/FAIL line per check and writes `redteam.log` and `redteam.json`.

Result: **SUMMARY PASS=70 FAIL=0** (about 14 s on the audit host). Sections: A (seam-link matching algebra), B (SU(2) seam tensor, full pairing-basis check, `6j`, Temperley-Lieb), C (78-cube local graph, exact Sturm, Bessel thresholds), D (independent cap-pair geometry and discrete-surface weight evaluation), E (certificate source-fidelity ladder), F (current-wave sibling claims).

## 2. Representation classification audit

### 2.1 Seam tensor and the full pairing-basis erratum

The inherited identities are exact. With `A = delta_ae delta_cg delta_bf delta_dh`, `D = eps_ac eps_eg eps_bd eps_fh`, `B = eps_ac eps_eg delta_bf delta_dh`, `C = delta_ae delta_cg eps_bd eps_fh`:

- `T = (1/3)A + (1/3)D - (1/6)B - (1/6)C = P0 x P0 + (1/3) P1 x P1` on all `2^8 = 256` index tuples (0 mismatches).
- `rank_Q{A,B,C,D} = 4`; coefficient mass is positive `2/3`, negative `1/3`, two negative channels.
- `6j = {1/2 1/2 1; 1/2 3/2 1} = -1/3` (sign `-1`, square `1/9`), and the twice-spin `{1,2,3,4}^6` scan has `363` nonzero symbols, `180` negative.
- `tr(J^q) = 2(-1)^(q/2)` for even `q` (`q=2` gives `-2`, so `-2 kappa < 0` for every `kappa > 0`).

**Erratum (proof architecture).** The step "rank 4 of `{A,B,C,D}`, hence the pairing-basis coefficients are unique, hence no positive local delta-pairing/FK tensor" is incomplete as stated: the primitive delta-pairing tensors are the 24 permutation pairings between the four left indices `(a,c,b,d)` and four right indices `(e,g,f,h)`, and those 24 span a `14`-dimensional space, so nonnegative expansions outside `span{A,B,C,D}` are not excluded by rank 4 alone. In fact `B`, `C`, `D` are signed differences of primitive pairings (`Y = epsx eps = X - X'`).

**Repair (conclusion survives and is stronger).** Expanding in the primitive 24-pairing basis gives exactly

```
T = (1/3) U_id - (1/6) U_P1 - (1/6) U_P2 + (1/3) U_P3
```

where `U_id`, `U_P1`, `U_P2`, `U_P3` are `0/1` delta-pairing tensors. Moreover `T` has 8 negative entries, each equal to `-1/6`, for example at `(a,b,c,d,e,f,g,h) = (0,0,1,1,1,0,0,1)`. Every primitive delta-pairing tensor is entrywise `0/1` nonnegative, so any nonnegative combination is entrywise nonnegative. Therefore no positive local delta-pairing / standard-loop-gas / positive-weight FK pairing tensor equals `T` or `t_{1/2}(beta)T` for any `beta > 0` (since `t_{1/2}(beta) = 2 I_2/I_1 > 0` in a positive multiple). The published conclusion is correct; the proof should cite the entrywise-sign argument (or the full-basis linear program), not rank 4 of the four-dimensional span.

### 2.2 Local criteria ceiling and cap anomaly

Independent re-enumeration reproduces: `G_78` has 78 vertices, 1062 edges, degree histogram `{22:12, 24:48, 34:6, 42:12}`, 12 maximal link cliques `K_11`, 356 maximal cliques (max size 11); `P_78(w) = 1 + 78w + 1941w^2 + 19624w^3 + 88479w^4 + 183258w^5 + 170107w^6 + 62136w^7 + 7332w^8` with 532,956 independent sets and independence number 8; exact Sturm gives 8 simple positive roots of `P_78(-x)`, nearest zero in `[0.024190252493510478, 0.024190252493511366]`. Exact rational Bessel enclosures certify the five threshold brackets: KP `[1.4025955,1.4025956]`, Shearer `[1.4043481,1.4043482]`, Fernandez-Procacci `[1.4540861,1.4540862]`, local-zero `[1.9616204,1.9616205]`, regular-tree `[2.1449402,2.1449403]`, all below `2.2`. At `beta = 2.2`, `w_cube` is in `[0.040165819655058, 0.040165819655778]`, `w_cube/r_min > 1.660413`, and `P_78(-w_cube) < 0`. These are method ceilings, correctly scoped.

The anomalous/normal `F=18` cap pair was re-checked from the two explicit supports without importing the prior evaluator. Both supports have 16-plaquette mod-2 closed all-degree-2 bases with profile `{2:32}`, one added cap plaquette `q` whose four links each have base degree 2, full link profile `{2:28,3:4}`, `q`-link profile `(3,3,3,3)`, and 32 states. Independent discrete-surface traversal gives anomalous `(connected,total) = (3,3)` with `(ncomp,chi)` statistics `{(1,0):20,(1,-2):10,(1,2):2}`, and normal `(260/27,12)` with `{(1,2):20,(2,4):2,(1,0):10}`. The local cap multipliers `L(1,1,2)/L(1,1) = 4/3`, `L(1,1,1,1,2)/L(1,1,1,1) = 2`, `b=0 -> 0`, and `(4/3)^4 = 256/81` are exact. Census sums reproduce: 4056 caps, `k0`-sum 31632, aggregate `11491264/27` split `(670784/9, 8467712/27, 1011200/27)`; one-doubled lower aggregates `5200/3`, `538720/9`; and the extended `k in {1,2}` aggregate `1182320096/2187`.

**Minor label erratum.** The infinite-rank report orders the two identical profiles as "link-degree/base `((2,32),)/((2,28),(3,4))`"; the correct order is base `{2:32}`, full link-degree `{2:28,3:4}`. Weights, counts and conclusions are unaffected.

### 2.3 Finite-cutoff seam rank claim

Independent exact `Fraction` elimination computes `rank_Q L3^(K) = 0,2,3,4,...,16` for `K=1..16`, matching the current-wave claim. The even minor `L(2r,j,j)` is upper triangular with diagonal `2^(2r)/(2r+1)` and positive entries for `j>=r`; the odd minor `L(2r-1,2m,1)` is lower bidiagonal with diagonal `2^(2r)/(2r+1)`, subdiagonal `2^(2r-1)/(2r)`, and zeros otherwise; the two minors use disjoint parity column sectors, so ranks add to `2 floor(K/2)`. The bond-dimension bounds `rank >= 2 floor((D+2)/2) > D` and total-sheet failure by `4 floor((D+2)/2)` are valid; the values for `D=1..10` are `4,8,8,12,12,16,16,20,20,24`. No erratum. One qualification already noted by the current-wave report: the unnormalized degree-2 kernel `L2(k1,k2) = delta_{k1,k2} 2^k/(k+1)` already has infinite diagonal rank, so infinite rank is not special to degree 3; the degree-3 theorem adds fixed-degree, parity-even and normalized-ratio strength.

## 3. Weighted multi-sheet tail and seam-link algebra audit

### 3.1 Exact seam algebra

The inclusion-exclusion formula for `nadm(kvec)` matches brute-force labelled-corner perfect matchings on 12 test vectors. The degree-3 closed form `nadm(a,b,c) = a! b! c!/(x! y! z!)` matches inclusion-exclusion for all `1<=a,b,c<=8` (512 cases). Exact link values reproduce: `L(1,1)=1`, `L(2,2)=4/3`, `L(1,1,2)=4/3`, `L(1,1,1,1)=2`, `L(1,1,1,1,1,1)=5`, `L(1,1,1,1,2)=4`, `L(2,2,2)=8/3`, `L(2,2,2,2)=8`, `L(2,2,2,2,2,2)=4832/63`, `L(1,2,3)=2`, `L(1,1,4)=0`; degree-2 `L(k,k)=2^k/(k+1)` for `k=1..10`.

The normalized-ratio theorem is exact: `R(t)^2 = (2t)!^6 (2t+1)^3 / (t!^6 (3t+1)!^2)` for `t=1..6`; `R(1)^2 = 3`; `P(t) = 16[(2t+1)(2t+3)]^3 - [(3t+2)(3t+3)(3t+4)]^2` has `P(1+u) = 9900 + 37980u + 56439u^2 + 42352u^3 + 17094u^4 + 3540u^5 + 295u^6`, all positive coefficients, so `P(t)>0` for all `t>=1`, i.e. `R(t+1)^2 > 4 R(t)^2`; `R(t)` is unbounded and `R(t+1)/R(t) -> 64/27`. The `R(t)` display table for `t=1..8` and the degree-4/6 normalized-ratio tables at `k=2,4,6,8` match. The infinite-rank minor checks pass (`L(2r,j,j)=0` for `j<r`, `L(2r,r,r)=2^(2r)/(2r+1)` for `r,j=1..8`; positive entries for `j>=r`), and `L(a,b,a+b)=2^(a+b)/(a+b+1)` for `1<=a,b<=7`.

### 3.2 Five-choice count crossing and inherited source erratum

The cube family `N_k = 12 (k!)^12 ((k-1)!)^6` at `F = 6k` gives:

| `k` | `F` | `N_k` | `3*5^(F-1)` | verdict |
|---:|---:|---:|---:|---|
| 2 | 12 | 49,152 | 146,484,375 | below |
| 3 | 18 | 1,671,768,834,048 | 2,288,818,359,375 | below |
| 4 | 24 | 20,446,719,959,719,867,318,272 | 35,762,786,865,234,375 | violated (ratio 571,731.73) |

The inherited report's auxiliary claim that the doubled and tripled cubes refute `3*5^(F-1)` is incorrect: `9,375 = 3*5^5` is not the `F=12` bound, and the printed tripled value `12 * (6*3*2^5) * 6^12 = 15,045,919,506,432` equals `9 * N_3`. The all-order divergence conclusion `Sigma N_k x^(6k) = infinity` for every `x>0` remains true, and the first cube crossing is `k=4`, `F=24`.

### 3.3 Closed all-degree-2 support injection and finite census

The canonical boundary-link completion argument was audited line by line and is valid for all `n`: root at the lexicographically least of the two support plaquettes containing the fixed link (at most 6 choices); while the current subset `S_t` is proper, the lexicographically least boundary link `e_t` exists by connectedness, lies in exactly one plaquette of `S_t`, and has a unique second support plaquette (at most 5 choices among the 6 plaquettes containing `e_t`); the process cannot stop before reaching the support and the sequence determines the support as a set, giving `N_n <= 6*5^(n-1)`. An independent boundary-link DFS through size 6 reproduces exactly: `21,604` states, `22,340` branches, `742` pruned degree-3 additions, closed supports `N_1 = ... = N_5 = 0`, `N_6 = 12`, and 12 distinct canonical sequences of length 6 (the 12 cube boundaries through the fixed link). The unrestricted `n=2` counterexample `105 > 30` is also confirmed and separates the two classes.

**Minor sibling tail-ratio erratum.** In the closed-support report, the `k>=25` tail uses `hcap_k = 2 x^(k+1) 4^k/((k+1)! I_1^lo)` in its checker, with ratio `hcap_{k+1}/hcap_k = 4x/(k+2)`, and states the ratio as `4 x^2 (k+1)/(k+2)^2 <= q = 4 x^2 * 26/27^2 = 0.010362`. At `x = 0.2695`, the true coded ratio is `0.039926` (and for the tighter formula printed in the report text, with an extra `1/(k+1)`, it is `0.038447`). Both exceed the quoted `q` but both are below `1/2`, so the tail bound `4(5 hcap_25)^6` remains valid once `q` is replaced; the printed tail `2.808e-148` corresponds to the coded `hcap_25 = 3.12754e-26`, while the tighter printed formula would give `9.09e-157`. The certified `B_deg2(0.539) <= 1.538812106141575e-5` is dominated by the body sum and is unchanged.

### 3.4 Scalar product-factorization exclusion

The obstruction is valid in its stated class. `L(2,2,2,2,2,2) = 4832/63` requires `g_2^6 >= 4832/63`, and `18^3 = 5832 <= (4832/63)^2`, so `g_2^4 >= 18`. The exact profile factor is `q_eff Psi^2 = 400400000/380367009`. My Bessel lower enclosure gives `rho(2) >= 0.0142239526142133` at `beta = 55615/100000`, so `rho(2) g_2^4 >= 0.256031147056` plain and `>= 0.269515675270` at the profile. The geometric-majorant thresholds are `g_0 < 3.9058` plain at `0.55615`, `< 3.7104` at the profile, and `< 4.1535` plain at `0.539`. The proved closed all-degree-2 base `5` fails the profile (`5 * 0.269516 = 1.3476 > 1`) and even a hypothetical base `4` fails (`1.0781 > 1`). The theorem is correctly scoped to link-independent scalar product bounds and does not rule out degree-aware linked summation.

### 3.5 Certificate source-fidelity ladder

Independent Bessel evaluation at `beta = 55615/100000`, `F_s = 3/200`, `q_s = 1001/1000` gives `x = 0.144509753819` and `R_n11 = 7.281583584e-6`. The source-level row with corrected `N_p(12,16)=(80,2728)` and `R_n11` gives `total = 0.014998990690` and margin `1.009310013e-6`. The infinite-rank report instead reproduces the pre-`R_n11` row `0.014991710657798652` with margin `8.289342e-6`; the difference in totals is `7.280032e-6`, matching `R_n11` up to the cap-shell terms. The full supersession ladder is:

| Row | Added terms | Total | Margin |
|---|---|---:|---:|
| stale pre-`R_n11` box | none | 0.014991710657798652 | 8.289342e-6 |
| source-level row | corrected `N_p`, `R_n11` (caps12 only) | 0.014998990690 | 1.00931e-6 |
| exact-enclosure v2 | + `R_caps16`, `R_caps18` | 0.014998992241383 | 1.007758617e-6 |
| exact-enclosure v3 | + two-doubled + four new low shells | 0.014998992371723 | 1.007628277e-6 |
| current v4 | + current-wave one-tripled term `<=9.974050728e-13` | 0.014998992372720 | 1.007627280e-6 |

All margins are positive; `T_0 = 11608` and the gap lower bound `>= 5.835620465125828e-5` are unaffected. Minor bookkeeping note: the live control note at one checkpoint still called v3 current while the item rows carried v4; the values themselves are consistent.

## 4. Quantifiers, uniformity, circularity, scope

- **Quantifiers and uniformity.** The positive local loop-gas/FK obstruction is correctly quantified for all `beta > 0` because `t_{1/2}(beta) > 0`; after the entrywise repair it also covers arbitrary nonnegative combinations of all 24 pairings. The `R(t)` obstruction holds for all `t >= 1` through a positive polynomial in `u = t-1`. The closed all-degree-2 support bound holds for all `n >= 1`. The finite-cutoff rank theorem holds for every even `K` and every `K >= 1` with the `K-1` lower bound; exact equality for odd `K` beyond `K=15` remains a certified finite range only. Bond-dimension bounds hold for every `D >= 1` in the stated rank-`D` factorization class over characteristic-0 fields. The five local threshold brackets are uniform fixed-coupling constants, not actual-Wilson crossover claims.
- **Circularity.** The fixed-coupling chain assumes explicitly (i) the sheet-to-support tree reduction, (ii) the finite-shell census including the repaired cap classes and quoted embedded counts, and (iii) a weighted all-order seam/mixed-`k` tail majorant. It uses no downstream target (existence, mass gap, continuum, or weak-coupling positivity) as input. The tail lemma `(T)` and the `(FC<=16)` cube-boundary completeness remain `OPEN`; the new low-shell terms are positive and bounded far below the margin but do not close the tail.
- **Scope fidelity.** No overclaim of an actual 4D SU(2) Wilson theorem was found. Local criteria are scoped as method ceilings; the fixed-coupling witness is labelled conditional; the surviving representation is properly restricted to the infinite-dimensional vector-valued sheet/surface polymer gas; actual Wilson weak-coupling, mass gap, crossover `2.2`, continuum and Clay remain `OPEN`.

## 5. Errata register

| ID | Defect | Severity | Disposition |
|---|---|---|---|
| E1 | Rank-4 uniqueness in `span{A,B,C,D}` does not alone exclude positive combinations of the other 20 delta pairings (full 24-pairing rank is 14) | proof-architecture gap; conclusion correct | repaired by entrywise negativity of `T` (8 entries `-1/6`) and full 24-pairing expansion |
| E2 | Infinite-rank report quotes pre-`R_n11` total `0.014991710657798652`, margin `8.289342e-6` | stale certificate box | superseded by source-level `1.00931e-6`, v2 `1.007758617e-6`, v3 `1.007628277e-6`, v4 `1.007627280e-6` |
| E3 | Inherited report claims doubled/tripled cubes refute `3*5^(F-1)`; printed tripled value is `9*N_3`; `9,375 = 3*5^5` is not the `F=12` bound | inherited source erratum | corrected; first crossing `k=4`, `F=24`; divergence theorem unchanged |
| E4 | Infinite-rank report line 111 reverses base/full link-degree profiles `((2,32),)/((2,28),(3,4))` | label-only erratum | correct order: base `{2:32}`, full `{2:28,3:4}` |
| E5 | Closed-support sibling tail ratio written `4x^2(k+1)/(k+2)^2 = 0.010362`; actual coded ratio `4x/(k+2) = 0.039926` (tight `4x(k+1)/(k+2)^2 = 0.038447`); printed tail `2.808e-148` uses coded `hcap_25=3.12754e-26` not printed tight formula (`9.09e-157`) | minor derivation/print typo | both ratios `<1/2`, tail bound survives after replacing `q`; `B_deg2` value unchanged |
| E6 | Temperley-Lieb trace formula written for general `q` | precision note | valid for even `q`; odd traces are `0` |

## 6. Survival confirmations

- Seam tensor identity, pairing-basis rank 4, `6j = -1/3`, scan `363/180`, TL `-2`, and the positive-loop-gas/FK no-go conclusion (with E1 repair).
- Infinite-rank triangular minor and the finite-cutoff rank theorem `0,2..16`, odd bidiagonal minor, and bond-dimension failure bounds.
- 78-cube graph, maximal cliques, `P_78`, 8 simple roots, `r_min`, five threshold brackets, `w_cube(2.2)` and ratio.
- All seam link values, degree-3 closed form, `R(t)` theorem and `P(1+u)`, `64/27` limit, degree-4/6 ratios, and triangular minor.
- Independent cap-pair geometry and weights `(3,3)` vs `(260/27,12)`, 32 states, `(ncomp,chi)` statistics, local multipliers, `11491264/27` aggregate and splits.
- Closed all-degree-2 canonical injection proof (all `n`), independent DFS counts `21,604 / 22,340 / 742`, `N_1..N_5=0`, `N_6=12`, and 12 distinct canonical sequences.
- Scalar product-factorization exclusion numbers and scope.
- Certificate ladder arithmetic and the v3/v4 positive margin.

## 7. Reproduction

From the slot directory:

```
python3 redteam.py
```

prints 70 PASS, 0 FAIL lines and writes `redteam.log` and `redteam.json`. Pure Python 3 standard library; exact integers and `Fraction`; no network; no sibling checker imports.

**Final labels:** `PROVED` - independent exact arithmetic/algebra/combinatorics confirmations listed in Sections 2-3. `ERRATUM` - E1 proof-architecture gap in the loop-gas argument (conclusion repaired), E2 stale certificate row, E3 inherited counterexample comparison, E4 label order, E5 sibling tail-ratio line, E6 even-`q` qualifier. `OPEN` - weighted all-order seam/mixed-`k` multi-sheet tail, finite-shell completeness beyond repaired/quoted classes, actual 4D SU(2) Wilson weak-coupling, mass gap, crossover `2.2`, continuum and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
