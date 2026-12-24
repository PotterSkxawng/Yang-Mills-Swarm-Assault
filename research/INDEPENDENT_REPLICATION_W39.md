# earlier report - Campaign C18 X2: independent replication, referee verdicts, and two new errata

## Integrator card

- **Exact claims / labels (verdicts on campaign and seed results):**
  1. **PASS - `PROVED` (product-Gaussian testbed):** earlier report all-chaos coherence `R_coh(g) ≤ n'^3`, sharp `C=1`. Clean-room re-derivation of the exact Gram formula against direct Wick expectation (`k ≤ 3`, degrees `≤ 2`), the pair certificate over 2,000+ compatible pairs up to `k=4`, the polynomial identity `c[(1+y)/(c+x)+(1+x)/(c+y)]−2 = [(x−y)²+(c−1)(c(x+y)+x²+y²)]/((c+x)(c+y))`, 6,000 feasible quadratic samples, sharpness `m=1..14`, and the 4D cut-anchor count `n'^3` per sign by direct enumeration (`n'=4,6,8`, multiple `L`): **26,962 PASS / 0 FAIL** (`replicate.py A`). Seed `checks.py` rerun: **9,942 PASS / 0 FAIL**.
  2. **PASS - `PROVED` (restricted-flat finite-group / constrained pure-link):** earlier report exact boundary `1027 < q=1/(e^{2/2055}−1) < 1028`, `D(1027)>2/137>D(1028)` (margins `1.152297e−9`, `1.419286e−5`), cyclic realization, `N_4` census `S3 126, Q8 736, D8 736, A4 576, S4 2016`, `D8×D8` no 2-generation, latent two-line toy `H0` dim 12 exact LDL min pivot `0.003255208`, FT-W `x*` bracket relative width `0.000243558`, derivative margin `2.8714`: **27 PASS / 0 FAIL** clean-room (`replicate.py B`); seed `checks.py` rerun **51 PASS / 0 FAIL**.
  3. **PASS - `CERTIFIED` (reduced constant-mode local-chart toron model only):** earlier report/470 K=210/K=238. Independent reruns reproduce `cert210.json` identically, `max|ub−ev|=2.0e−7`, all seven exact `B_lb/delta_ub` ratios (`680.315562` at `β=1`; `1.002394` pass at `883/10000`; `0.989567` fail at `11/125`), K=210 `≥δe^{6.528}` False, K=238 `≥δe^{6.528}` True; `checks.py` **10 PASS / 0 FAIL**.
  4. **FAIL (referee counterexample) - earlier report Lemma 2.3 phase-selection rule is false; Theorem 2.1 `PROVED` proof of `BP_loc(n',1−m^4)` is invalid.** Exact one-slice `Z_2` layered model with `h=1` cube-hit line and `O=2` outside full lines in the same time slice, `m=1/2`, basis mode `φ=χ(inside segment)`: `P_xφ = m²D_1(D_2+D_3)/(1+m²D_2D_3) ≠ 0` and exact `||P_xφ||² = 1/10 = 0.1 > m^4 = 1/16 = 0.0625` (more generally `O=1: 1/16`, `O=3: 29/224`, `O=4: 31/205`, `O=5: 2309/13664`, growing to `m²=1/4` as `O→∞`). Hence the pointwise step `||P_x f_in||² ≤ m^4||f_in||²` fails; the claimed `PROVED` rate `ϖ=1−m^4` and the forward separator are **unproved / downgrade to `PROOF SKETCH WITH GAPS`** until repaired. (The 335 seed checks pass because their two-line toy has `O=0` outside lines.)
  5. **PASS - earlier report cross-`A` Gram erratum for earlier report (`PROVED` testbed / `ERRATUM`):** corrected 4-star and perpendicular `R_coh`/`R_w` closed forms and table at `n'=4,6,8` independently verified (deficits `−n'^3/4` and `−n'^5/2`); `checks.py` rerun **71 PASS / 0 FAIL**; clean-room formula check **48 PASS / 0 FAIL** (with earlier report census).
  6. **PASS - earlier report K=238 all-coupling thresholds + 1027/1028 boundary:** `check_all.py` rerun **29 PASS / 0 FAIL**; 1027/1028 independently certified; K=238 `Ω>6.528` reproduced through the rerun of the K=210/K=238 certification. Caveat: K=238 moment-matrix rebuild is engine-level, not clean-room rebuilt here (earlier report/earlier report cover that).
  7. **PASS WITH ERRATUM - earlier report M=20 O4c→L10/CFN chain, frontier, estimator, realizability:** `checks.py` rerun **53 PASS / 0 FAIL**; proof spot-checks pass. **ERRATUM to Theorem 2(2) displayed formula:** the `1/(1−q)` factor in `T_N^h(ε) ~ (c/A)(ln N)^{1−q}/(1−q)` (`0≤q<1`) is spurious; correct is `T_N^h(ε) ~ (c/A)(ln N)^{1−q}`. Own `checks.py` already uses the correct normalization (`ratio W_N·A/(ln N)^{1−q}→1`), and the corrected form is continuous at `q=1` (`c/A`). Boundedness iff `q≥1`, vanishing iff `q>1`, and all spike/estimator/realizability conclusions are unchanged.
  8. **PASS - earlier report flat-support rigidity:** `checks.py` rerun **94 PASS / 0 FAIL**; independent `N_G` census (incl. `2T=5856`) **48 PASS / 0 FAIL**; proofs of Theorems A-C sound. Scope: finite-volume lattice / finite group; kills only the flat-layer lift proposal, no continuum or mass-gap claim.
  9. **PASS (checks) with contaminated consumer row - earlier report consumer DAG:** `checks.py` rerun **70 PASS / 0 FAIL**; bridge constants independently reproduced. Its accepted-results row for earlier report (`PROVED`, `ϖ=15/16`) must be revised per verdict 4; DAG invariants still hold and no actual-Wilson node is closed.
- **Scope:** exact finite algebra/testbed, finite-group, constrained pure-link, and certified reduced-model statements only. **Actual 4D SU(2) Wilson `(B°)`/`(B_tun)`, `E`, `(H1)`, `(H2)_diag`, `BP_loc`, coherence/M2, `O4c`, `L10`, `B_eff`, mass gap remain `OPEN`; nothing here closes or refutes an actual-Wilson node.**
- **Constants:** `C=1` coherence; `q=1027.0000811…`; `D(1027)−2/137>1.152297e−9`; `2/137−D(1028)>1.419286e−5`; `B_lb/δ_ub(β=1)=680.315562` (K=210), `684.827802` (K=238); `β≥883/10000` fails `(B°)` in K=210 local model, `β≥8839/100000` K=238 `a=6/5`; `Ω>6.5225`/`6.528`; earlier report witness `1/10 > m^4=1/16`; earlier report frontier corrected `(c/A)(ln N)^{1−q}`.
- **Files:** `the working archive report/{CLAIM.md, REPORT.md, replicate.py, replicate_A.log, replicate_B.log, replicate_C.log, test_358_odd.py, test_358_odd.log, verify_c18.py, verify_c18.log, rerun_seeds.sh, rerun_seeds2.sh, reruns.log, rerun_w38_*.log, rerun_w39_*.log, frontier_check.log}`.
- **One-line public summary:** Independent clean-room replication confirms the campaign's exact coherence, phase-boundary, Ritz and flat-support results, while finding a false phase-selection lemma (with an exact `1/10 > 1/16` counterexample) in the layered `BP_loc` separator proof and a spurious `1/(1−q)` factor in the scalar forcing-frontier formula.
- **Opening exploited:** earlier report, earlier report, earlier report/470, earlier report, earlier report/393, earlier report and the first landed C18 results (earlier report, earlier report, earlier report, earlier report, earlier report).
- **Ledger item moved:** C18-L1 and C18-L5 (replication/verdicts), with referee verdicts changing C18-L2 (K=238/1027 certified PASS), C18-L3 (earlier report erratum PASS), C18-L4 (M=20 chain PASS + frontier erratum), and C18-L6 (**earlier report forward separator downgraded from `PROVED` to proof-gapped**).

---

## 1. What was done

As X2 I (i) re-derived the load-bearing exact algebra of the seed results from their definitions in clean-room pure-stdlib Python without importing any originating `checks.py`, (ii) reran the originating `checks.py` suites from scratch to test determinism/reproducibility, and (iii) adversarially probed the strongest proof steps for hidden edge cases. Totals: clean-room `replicate.py` **27,006 PASS / 0 FAIL**; `verify_c18.py` **48 PASS / 0 FAIL**; seed and sibling reruns all pass except where noted below. The substantive new findings are the earlier report lemma counterexample and the earlier report displayed-formula erratum.

### Verdict table

| Target | Verdict | Independent evidence | Scope |
|---|---|---|---|
| earlier report coherence `C=1` | PASS (`PROVED`) | 26,962 clean-room; seed rerun 9,942/0 | product-Gaussian testbed |
| earlier report boundary/N4/toy/FT-W | PASS (`PROVED`) | 27 clean-room; seed rerun 51/0 | restricted-flat / constrained pure-link |
| earlier report/470 K=210/K=238 | PASS (`CERTIFIED`) | certify rerun; 10/0; ratios match; cert210 identical | reduced local-chart constant-mode model |
| earlier report Lemma 2.3 / Thm 2.1 | **FAIL as proved** (`COUNTEREXAMPLE` to lemma) | exact `||P_xφ||²=1/10>1/16`; analytic family | constrained layered pure-link model |
| earlier report / earlier report engines | PASS (rerun) | 62/0 + ritz84 exit 0; 138/0 | certified computation tools |
| earlier report opening ledger | PASS (rerun) | 102/0 | audit ledger |
| earlier report earlier report erratum | PASS (`ERRATUM`) | 71/0 rerun + closed-form algebra | product-Gaussian testbed |
| earlier report K=238 / 1027-1028 | PASS (caveat: engine rebuild not clean-room) | 29/0 rerun; 1027/1028 clean-room | reduced model + finite group |
| earlier report M=20 chain/frontier | PASS + **ERRATUM** (frontier factor) | 53/0 rerun; continuity/asymptotic check | conditional/model class |
| earlier report flat-support rigidity | PASS (`PROVED`) | 94/0 rerun; independent N_G 48/0 | finite-volume lattice |
| earlier report consumer DAG | PASS checks; row on earlier report needs update | 70/0 rerun | consumer map |

---

## 2. earlier report: clean-room replication (PASS)

`replicate.py A` implements the product-Gaussian model directly: for supports of `k=1,2,3` edges and Hermite degrees `m∈{1,2}`, `W_{A,σ}` is built as an exact rational polynomial in the iid standard normals `(c_e,d_e)` using `λ_e He_{m_e}((c_e+σ d_e)/√2)` (rational coefficients because only even total powers of `√2` survive), and inner products are evaluated by exact Gaussian moments `E[z^{2r}]=(2r−1)!!`. Results:

- Gram formula `K_{(A,σ),(B,τ)} = P(A∪B)1[agree]−P(A)P(B)` verified for all type pairs in `ms = [1],[2],[1,1],[1,2],[2,2],[1,1,1],[2,1,1]`, including cross-`A` `<W_{e,+},W_{ef,++}>=1/8`, single-edge `-1/4`, two-edge same-support disagreeing signs `-1/16`.
- Pair certificate `C_{ij} ≥ 2K_{ij}` checked on every compatible pair for ten degree/support families up to `k=4` (e.g. `[1,1,1,1]`: 848 pairs, min margin `45/1024`; `[3,1,2]`: min margin `21/2048`); incompatible pairs have `K<0`. The key polynomial identity and `2^t ≥ 1+t` verified over `c≤10, x,y≤12`.
- 1,500 random feasible rational vectors per family `[1,1],[1,2],[1,1,1],[2,2,2]` satisfy capacities, `u^TKu ≤ Σu_i d_i`, and the intermediate `Σ d_i u_i(1−u_i) ≥ Σ_{i<j} C_{ij}u_i u_j`.
- Sharpness `R_coh(He_m)/n'^3=(2^m−2)/(2^m−1)` for `m=1..14`; dense RP arithmetic `720/47`.
- 4D cut-anchor geometry enumerated directly over all `M^4` cube translates (`path base 0`, direction 0, `n'=2n`, `M=2L`): `(n,L)=(2,5),(2,7),(3,6),(4,7)` give `64,64`, `64,64`, `216,216`, `512,512` cut anchors per sign, exactly `n'^3` each - confirming the capacity normalization.

Seed `checks.py` rerun gives 9,942 PASS / 0 FAIL. The theorem survives clean-room replication.

## 3. earlier report: clean-room replication (PASS)

`replicate.py B` re-derives the rational Taylor bounds independently: `e^{2/2055}−1 < 1/1027` with margin `7.67e−11` and `>1/1028`, so `1027<q<1028` (`q=1027.00008110…`); 8-term alternating-log bounds give `D(1027)−2/137 > 1.152297e−9` and `2/137−D(1028) > 1.419286e−5` (and `D(1026)>2/137`). Independently enumerated multiplication tables give `N_4(S_3)=126`, `N_4(Q_8)=N_4(D_8)=736`, `N_4(A_4)=576`, `N_4(S_4)=2016`; `D8×D8` max pair-generated subgroup order is `<64`; no `n>4` has `(n−2)|n`; `D8^{6145}` needs `12290>12288` generators. The latent two-line toy reproduces `H0` dimension 12 and exact LDL min pivot `0.003255208`. FT-W brackets reproduce `x*∈(4868549/10^{10},4868550/10^{10})`, relative width `0.000243558<2.44e−4`, derivative margin `2.8714` at `α=0.9999`. Seed rerun 51/0.

## 4. earlier report / earlier report K=210/K=238 reproducibility (PASS, certified)

Rerunning `certify_k210.py` (37.1 s) in a clean output directory prints `B210>=delta*e^6.528? False; B238? True`; `checks.py`: 10 PASS / 0 FAIL. Rerunning `cert210.py` reproduces `max|ub−evglobal|=2.0e−7` and a `cert210.json` identical to the seed; `fast_exact.py` reproduces all seven ratios: `β=1: 680.315562`; `23/250: 1.165993`; `9/100: 1.075466`; `89/1000: 1.032127`; `177/2000: 1.010872`; `883/10000: 1.002394` (pass); `11/125: 0.989567` (fail). The reported constants are reproducible. These remain certified statements about the reduced constant-mode local-chart Hamiltonian only.

## 5. Referee finding: earlier report Lemma 2.3 is false; `BP_loc(n',1−m^4)` proof is invalid

### 5.1 The claimed lemma

earlier report Theorem 2.1 claims that in the layered full-support pure-link model (finite group `G`, sign character `χ`, latent `τ_t∈{±1}` shared per time slice, each direction-1 line a product-constrained link cycle), `BP_loc(n',ϖ)` holds with `ϖ=1−m^4`, via Lemma 2.3: for a cube `V_x` and Peter-Weyl basis mode `φ` with support `A`,

> `P_xφ = m^{|S|}Ψ_S` if `A∩V_x` equals the union of the full inside segments of the lines in `S⊂H` (the `n'^3` lines meeting `V_x`), with `S` even and nonempty, and `P_xφ=0` otherwise; hence `||P_xφ||²=m^{2|S|}≤m^4` for every matched mode.

The proof asserts `S⊂H` is "forced equal to `S`" and unique, discarding terms where `S` contains lines outside `H`.

### 5.2 Exact counterexample

Take one time slice of the model in the `Z_2` case (`χ(U)=∏_{e}U_e∈{±1}`), with `L` direction-1 lines each a cycle of `M_line=2` links. The cube `V_x` hits `h` lines, selecting the first link of each as its inside segment; the remaining `O=L−h` lines are fully outside `V_x` in the same slice. The exact slice density relative to product Haar is

`ρ = ½[∏_lines(1+mσ_ℓ)+∏_lines(1−mσ_ℓ)] = Σ_{S even} m^{|S|}∏_{ℓ∈S}σ_ℓ`.

Let `φ=P_1`, the character on the inside segment of hit line 1. This is a legitimate product-Haar basis element in the expansion of Lemma 2.2. For `h=1, O=2, m=1/2` (lines `1` hit; `2,3` outside; `σ_1=P_1D_1`):

`ρ = 1 + m²(σ_1σ_2+σ_1σ_3+σ_2σ_3)`, `E_inside[ρ]=1`, `E_inside[P_1 ρ]=m²D_1(D_2+D_3)`.

Hence

`P_xφ = m² D_1(D_2+D_3)/(1+m²D_2D_3)`,

which is **nonzero** even though the only inside-matched line set is `S∩H={line 1}` (odd). `D_1` is an independent Rademacher variable (proper segment of a hit line is product Haar). Under the outside marginal, `D_2D_3=+1` with probability `5/8`, where `(D_2+D_3)²=4` and `(1+m²D_2D_3)²=25/16`; at `D_2D_3=−1` the numerator vanishes. Therefore

`||P_xφ||² = m^4 · E[(D_2+D_3)²/(1+m²D_2D_3)²] = (1/16)·(5/8)·(64/25) = 1/10 = 0.1 > 1/16 = m^4`.

Exact enumeration (`test_358_odd.py`, 64-state brute force for `L=3,h=1,O=2`) confirms `1/10`; the same exact enumeration gives:

| outside lines `O` | `||P_xφ||²` (m=1/2) | vs `m^4=1/16` |
|---:|---:|---:|
| 1 | `1/16` | 1.00× |
| 2 | `1/10` | 1.60× |
| 3 | `29/224 ≈ 0.129464` | 2.07× |
| 4 | `31/205 ≈ 0.151220` | 2.42× |
| 5 | `2309/13664 ≈ 0.168984` | 2.70× |

The value is independent of `h≥1` (other hit lines contribute only the constant `1` in `E_inside[ρ]`) and tends to `m²=1/4` as `O→∞` (the posterior factor `Z_odd/Z_even` tends to `±1`). The minimal algebraic mechanism is already visible with two outside lines: the two matched subsets `S={line 1, line 2}` and `S={line 1, line 3}` (each size `|S|=2`, even, amplitude `m²`) add coherently in the exterior variable, giving norm² `1/10>m^4`. The report's train of reasoning only kept `S⊂H`, where `|S|` would have to be even on its own; in the true model, odd `|S∩H|` pairs with an odd number of outside lines in the same slice, and even `|S∩H|` pairs with an even number, so `S` is neither confined to `H` nor unique given `A∩V_x`.

### 5.3 Consequence and scope

- **Lemma 2.3 is false as stated.** Its conclusion `P_xφ=0` fails for `O≥1`, and its bound `||P_xφ||²≤m^4` fails for `O≥2` (`1/10>1/16`).
- The proof of `BP_loc(n',ϖ)` uses exactly the pointwise inequality `||P_x f_in^x||² ≤ m^4||f_in^x||²` for every cube `x`; this is false for basis modes, so the `PROVED` label on Theorem 2.1 (`ϖ=1−m^4`) is unsupported. The same applies to the corollary separator `E+FVC+(H1)+RP+BP_loc(n',15/16) ⇏ (H2)_diag`, which needs that `BP_loc` bound.
- Why the seed `checks.py` (335 PASS) missed it: its §D two-line toy has only two lines total (`O=0` outside lines), so no odd-`S_H` term can be completed by an outside line; all its tests pass while not exercising the regime present in the 4D torus (`M²−n'^2≫0` outside lines per hit slice).
- What is **not** claimed here: this does not show the final averaged inequality `E_{n'}(f)≥(1−m^4)Var(f)` is false; cubes cutting a mode contribute large boundary terms, so a repaired averaged/gauge-invariant argument might still prove some `BP_loc` rate (a safe candidate is `1−m^2`). The referee verdict is that the printed proof and `PROVED` rate are invalid as written; repair is required before earlier report can be cited as `PROVED`.
- **Consumer impact:** earlier report §2 row `C-358-consumer` (`PROVED`, `ϖ=15/16`, `C_A≥(9/64)L0/n0`) and earlier report §4 ("Nonabelian separators/bridges: both directions have explicit pure-link counterexamples") must be revised/downgraded for the forward layered separator; the reverse `earlier report` separator (`d(G)≤3L0^4`, `D=15log(|H|/z)>2/137`) is unaffected (verified in §3).

## 6. C18 sibling verdicts

- **earlier report (PASS):** independent exact algebra confirms the corrected 4-star numerator `n'^6−n'^3/4+15/256`, denominator `n'^6+2n'^5−n'^2/16`, `R_coh=(n'^6−n'^3/4+15/256)/(n'^3+15/256)`, and perpendicular numerator `n'^6/2−n'^5/2+3n'^4/16`, denominator `n'^6+n'^5−n'^4/4`; all nine table rows at `n'=4,6,8` and the deficits `−n'^3/4`, `−n'^5/2` match exactly (`verify_c18.py`). Rerun 71 PASS / 0 FAIL. Surviving qualitative claims (`K_W≥1`, perpendicular limit `1/2`, collinear `R_coh=n'^3`) confirmed. Scope: product-Gaussian testbed only.
- **earlier report (PASS with caveat):** `check_all.py` 29 PASS / 0 FAIL reproduces K=238 `684.827802`, `Ω>6.528`, `Ω>6.528` conservative `6.528581`, thresholds `8839/100000`, `4421/50000`, `51/200`, `813/5000`, `511/2000`, and the 1027/1028 rational inequalities. K=238 certification is confirmed by my rerun of `certify_k210.py`; K=238 moment-matrix rebuild from scratch was not duplicated (covered by earlier report/earlier report). Caveat noted: its §4 relies on the earlier report forward separator now proof-gapped.
- **earlier report (PASS + ERRATUM):** rerun 53 PASS / 0 FAIL; spot checks of `q=1` limit `c/A`, sparse-spike lower bound `(1/k)ln(1+AL_k/h)`, and `C_v(20)<C_v(32)` pass. **Erratum:** Theorem 2(2) printed `T_N^h(ε) ~ (c/A)(ln N)^{1−q}/(1−q)` for `0≤q<1` must be `T_N^h(ε) ~ (c/A)(ln N)^{1−q}`. Proof: split `m=N−1−j`; the near side `j∈[N/2,N]` contributes `≈c(ln N)^{−q}Σ_{m≤N/2}(h+Am)^{−1}=(c/A)(ln N)^{1−q}(1+o(1))`; the far side `j<N/2` is `O(1)`. The printed factor contradicts continuity at `q=1` and the report's own `checks.py` (which computes `W_N·A/(ln N)^{1−q}→1`). No impact on the `q≥1` boundedness criterion or spike counterexample.
- **earlier report (PASS):** rerun 94 PASS / 0 FAIL. Clean-room finite-group census (`verify_c18.py`) reproduces `N_G`: `Z2 16, Z3 81, Z4 256, V4 256, C6 1296, S3 126, D8 736, Q8 736, A4 576, S4 2016, 2T 5856`; all satisfy `N_G≥15|G|−14≥8|G|` with equality only `Z2`. Algebraic proofs of Theorems A-C (`|F|=|G|^{V−1}N_G`, uniform conditional law, `D_full=15log(N_G/|G|)≥45log2`, SU(2) Haar-null flat set, IVT `β_c`) checked line by line: valid. Scope: finite-volume lattice, finite `β`; no continuum claim.
- **earlier report (PASS checks, one row needs revision):** rerun 70 PASS / 0 FAIL, 60 nodes/109 edges/11 targets/27 missing roots. Independently verified bridge constants `δ` bracket, `D(1027)>2/137>D(1028)`, `x_FT` bracket. Its accepted-results row for earlier report must change per §5.

## 7. Seed engine reruns (reproducibility ledger)

| Script | Result | Note |
|---|---|---|
| earlier report `checks.py` | 9,942 PASS / 0 FAIL | deterministic |
| earlier report `checks.py` | 51 PASS / 0 FAIL | deterministic |
| earlier report `checks.py` | 335 PASS / 0 FAIL | passes but misses `O≥1` outside-line modes (§5) |
| earlier report `checks.py` | 102 PASS / 0 FAIL | opening ledger |
| earlier report `audit.py` / `ritz84.py` | 62 PASS / 0 FAIL; exit 0 | engine soundness |
| earlier report `audit.py` | 138 PASS / 0 FAIL | exact dyadic intervals |
| earlier report `certify_k210.py` + `checks.py` | certify exit 0; 10 PASS / 0 FAIL | K=210/K=238 Ω>6.528 confirmed |
| earlier report `cert210.py` + `fast_exact.py` | exit 0; `cert210.json` identical; 7/7 ratios match | K=210 |
| earlier report `check_all.py` | 29 PASS / 0 FAIL | K=238/1027 |
| earlier report `checks.py` | 71 PASS / 0 FAIL | cross-A erratum |
| earlier report `checks.py` | 53 PASS / 0 FAIL | M=20 chain |
| earlier report `checks.py` | 70 PASS / 0 FAIL | consumer DAG |
| earlier report `checks.py` | 94 PASS / 0 FAIL | flat-support rigidity |

## 8. Reproduction

Pure Python 3 stdlib, exact `Fraction` arithmetic, deterministic:
- `python3 the working archive report/replicate.py A` → `replicate_A.log` (26,962 PASS / 0 FAIL)
- `python3 the working archive report/replicate.py B` → `replicate_B.log` (27 PASS / 0 FAIL)
- `python3 the working archive report/replicate.py C` → `replicate_C.log` (17 PASS / 0 FAIL)
- `python3 the working archive report/test_358_odd.py` → `test_358_odd.log` (counterexample table)
- `python3 the working archive report/verify_c18.py` → `verify_c18.log` (48 PASS / 0 FAIL)
- `zsh the working archive report/rerun_seeds.sh`, `rerun_seeds2.sh` → `reruns.log`, `reruns2.log`

**Final label ledger.** `PROVED` (clean-room replicated): earlier report coherence; earlier report boundary/constrained separator; earlier report corrected formulas; earlier report flat-support rigidity. `CERTIFIED` (rerun): earlier report/470 K=210/238; earlier report K=238/1027. `PROVED-CONDITIONAL`/model-class: earlier report (with frontier-formula erratum). `COUNTEREXAMPLE` to a lemma / `PROOF SKETCH WITH GAPS`: earlier report Lemma 2.3 and Theorem 2.1 proof. `OPEN`: actual 4D SU(2) Wilson all nodes, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
