# Independent replication and referee report: existence-side renormalization chain (O4c/LOC2, Wick/tree localization, c2_infinity, B_eff)

## Integrator card

- **Claims and labels:** Clean-room replication of the strongest upstream results in the existence-side renormalization chain. Verified: 23 connected Wick pairings (`1+3+1+3+15`), 463 ordered differentiated monomials and 271 Wick-weighted monomials (`PROVED`, exact enumeration plus exact rational Gaussian oracle); sharp fixed-rate tree-localization exponent `p0=24` and falsity of `p0=6` (`PROVED`, exact combinatorics); sharp row-sum constant `15D` and polydisc-vs-Euclidean-ball `N_b` arithmetic (`PROVED` algebra); certified constants `c_G, c_*, gamma2=51/121, A_L, B_L, B_L/A_L=17/(11pi^2)` and exact rational straddle `149/1000 < B_L(13) < 3/20` (`PROVED`, rational interval arithmetic); exact Laurent scheme covariance `A'=A, B'=B, C'=C+B c0-A c1`, `D'` non-invariance and cohomology coefficients (`PROVED`); weighted-harmonic and unit-circle-forcing counterexamples, infinite-dimensional cascade obstruction, monotone-forcing frontier and sparse-spike model (`PROVED` analytic + `COUNTEREXAMPLE` in stated abstract/model classes); threshold brackets `T1(13,32)=29.79345`, `T1(13,20)=16.12375`, `T5(32)=70.89559`, `T5(20)=39.20735`, `T2(13,32)=72.52572`, `T2(13,20)=40.89566` and `h_min=1467` (`NUMERICAL`, high-precision Decimal, normalized proof-route constants); exact rational single-plaquette values `c2^pure=1507/6144`, `L_SW=-167/384`, `Q_SW=1/8`, `L_SW2=5/8`, `Q_SW2=0`, `z2(1)=-397/6144` (`PROVED`, finite local `m^2=1` one-plaquette model only); consumer dependency graph 37 nodes / 39 edges acyclic with all claimed no-path edges (`PROVED` graph audit). All upstream check scripts rerun and reproduce their committed outputs byte-for-byte.
- **Scope:** Exact algebra, combinatorics, conditional implications, abstract/model counterexamples and graph audits only. No actual 4D SU(2) Wilson theorem, unconditional (O4c)/(LOC2*), actual `c2_infinity=B_L`, history independence, `B_eff=B_L`, mass gap or existence is proved; all remain `OPEN`.
- **Constants:** `c_G=11/(3pi^2)=0.3715110066885718...`; `c_*=17/(3pi^4)=0.0581738994432112...`; `gamma2=51/121`; `A_L(3)=0.408146557323525`; `B_L(3)=0.063910560808055`; `A_L(13)=0.952906917895741`; `B_L(13)=0.149213105997897`; `B_L/A_L=17/(11pi^2)=0.156587283810886`; `15D`; `p0=24`; `h_min=1467`.
- **One-line summary:** Independent replication confirms the exact Wick/combinatorial, constant, scheme, obstruction, threshold, plaquette and dependency-graph results of the existence-side chain, records one context-dependent PASS count and one inconsistent torus-split exponent, and leaves every actual 4D Wilson target open.
- **Files:** clean-room verification script (`verify_w39_213.py`, pure Python 3 standard library, deterministic) and its output log (`verify_output.txt`, 63 checks), plus this report.

## 1. Reruns of upstream check scripts

Each upstream check script was copied alone into a fresh temporary directory and run, then rerun in place so workspace locator files were available:

| Script | Isolated copy | In-place rerun | Difference vs committed log |
|---|---|---|---|
| O4c chain checks | `PASS=39 FAIL=0 TOTAL=39` plus 2 SKIP (locator files absent) | `PASS=41 FAIL=0 TOTAL=41` | byte-identical |
| Tree-localization checks | `PASS=43 FAIL=0 TOTAL=43` | same | byte-identical |
| Exact plaquette checks | `PASS=4 FAIL=0` | same | byte-identical |
| Bridge/threshold checks | `PASS=44 FAIL=0` | same | byte-identical |
| Master-theorem/DAG checks | `PASS=62 FAIL=0` | same | byte-identical |
| Cavalry checks | `PASS=38 FAIL=0` | same | byte-identical |

**Erratum R1 (reproducibility, non-mathematical).** The headline `41 PASS` of the O4c chain script is context-dependent: its last two checks read two workspace text files relative to the script location; an isolated copy silently converts them to SKIP and reports `PASS=39 TOTAL=39`. In workspace context the committed log reproduces exactly. Any clean-room package should pin those locator files explicitly.

## 2. Clean-room independent verification (63 PASS / 0 FAIL)

All checks were re-derived from definitions in a single independent pure-stdlib script with no imports of upstream code:

- **Constants (11 checks):** independent Machin `pi` interval (width ~3.5e-86), atanh `ln 3/ln 13` intervals, exact rational identities `c_G^2*gamma2=c_*` and `c_G*gamma2=17/11`, all reported 15-digit constants enclosed, exact rational straddle `149/1000<B_L(13)<3/20`, `c_*` separated from `0.058`.
- **Wick combinatorics (10 checks):** independent perfect-matching enumeration gives channel counts `qC:1, rCC:3, aaC:1, avCC:3, vvCCC:15` (total 23), every pairing connected, base-factor counts `2,3,3,4,5`, ordered product-rule monomials `1*4+3*9+1*9+3*16+15*25=463`, Wick-weighted `4+27+1/2*9+48+1/2*375=271`, `vvCCC` split `9+6`, at most 6 internal legs and `p0=4*6=24`.
- **Gaussian oracle (2 checks):** independent exact rational polynomial and explicit matching-moment evaluation on three deterministic seeds; exact `E[X^6]=15` and diagonal `z2=(15/2)D=15`.
- **Row-sum/N_b (4 checks):** channel-coefficient sum `1+3+1/2+3+15/2=15`; Euclidean-ball extremal exceeds the polydisc bound by `sqrt(N)>1`; sharp linear family `z2=D/2`; log-exponent arithmetic `4a+2+6` gives 20 for `a=3` and 32 for `a=6`.
- **Tree localization (5 checks):** three-terminal Steiner identity verified on a 4D grid and by star minimization; exact `C(16,6)^4=4,112,408,592,388,096` versus `41^6=4,750,104,241` at `D=10` (ratio 865751), so `p0=6` is false at fixed rate; `C_{ln2}=81`; `(6!)^4=268,738,560,000`.
- **Scheme and cohomology (6 checks):** exact Laurent conjugation on four rational tuples confirms `A'=A`, `B'=B`, `C'=C+B c0-A c1`; example `(7,11,19,13,17; 2,-3,5,-7)` gives `(A',B',C')=(7,11,62)`; `D'` changes `-2/7 -> -254/105` on the tuple `(0,1/3,-2/5,7/11)`; log shift `B'=B+aA`; cohomology `a1..a4=(-4/3,-88/315,-176/11025,-1144/826875)` and identity mod `d^15`; order-4 rotation average `5/4=tr(Q)|A|^2/2`.
- **Counterexamples/obstructions (11 checks):** weighted-harmonic slow-log `q=1/2` tail `W(1e5)=3.2921` versus `sqrt(log N)=3.3931` (ratio 0.970), `q=1 -> 0.978`, `q=2 -> 0.110`, exact anchor `4609/2520`; unit-circle forcing model `M=-1, G=1` gives `B_eff=1/2`, residual `0.15219`, `G=0 -> 0`; cascade CE-1 finite-truncation ratio `0.759` (predicted `0.816`), CE-2 slow decay `d16=0.6205 -> d256=0.3852`; `lambda_N^{2^{N-2}}=0.7787>1/2`; monotone sandwich exact for `N=2..35`; sparse-spike blocks disjoint, cumulative density `0.04<1/10`, `L5=171,798,691`; saturated transient `2047/512`; Cauchy-min `4/3` versus boundary derivative `3`.
- **Thresholds (5 checks):** independent 80-digit Decimal solves reproduce all six `T1/T5/T2` brackets; rigorous lower/upper integral brackets give `S(1466)>0.25007386 > 1/4 > 0.24997155 > S(1467)`, hence `h_min=1467`.
- **Exact rational single plaquette (4 checks):** independent dual-number/quaternion/Gaussian-moment code reproduces `c2^pure=1507/6144`, `L_SW=-167/384`, `Q_SW=1/8`, `L_SW2=5/8`, `Q_SW2=0`, and `tau=1` identity `z2(1)=-397/6144`. This is a finite `m^2=1` one-plaquette local model, not a 4D Balaban/Wilson value.
- **Consumer dependency graph (5 checks):** parsed graph has 37 nodes, 39 edges and is acyclic; `O4C` reaches none of `BEFF_ID/BEFF_EQ_BL/BEFF_LE_BL`; `LOC2_STAR` reaches none of `V_INF_RESOLVENT/CAP_CONTRACTION/R1/R3`; removing `BEFF_ID` disconnects `LOC2_STAR` from `BEFF_EQ_BL/BEFF_LE_BL`; `CAP_CONTRACTION -> V_INF_RESOLVENT -> C2_INF -> BEFF_ID -> BEFF_EQ_BL` with `R1,R3` ancestors; `T1/T2/T3/AVG_COBOUND/BEFF` have no path to `UV_TRANSFER/SHOOT_UV/MASS_GAP_SEED_E`.

## 3. Errata and scope verdicts

**Erratum R2 (constant inconsistency, unresolved upstream).** One upstream report states the torus-split rate `kappa_V^{(2)} = 1/2 min(kappa0, delta0/8) = min(kappa0/2, delta0/16)`, while another states `kappa_V^{(2)} = min(kappa0/2, 3 delta0/16)`; an older report states `kappa0/2`. Both cannot be literal. Only the weaker `min(kappa0/2, delta0/16)` is safe absent a line-level re-derivation; the larger `3 delta0/16` is unsupported by the displayed `l/4` split. This is a constant-level discrepancy, not a refutation of exponential decay or (O4c) existence.

**Strengthened observation.** For the diagonal cascade `M e_n = (1-2^{-n})e_n`, not only `lambda_N^{2^{N-2}}=0.7787>1/2`; in fact `||M^a||=sup_n (1-2^{-n})^a = 1` for every finite `a`, so capacity contraction fails identically.

| Chain item | Referee verdict | True scope |
|---|---|---|
| O4c/LOC2 uniform-in-background | Arithmetic/constants and p0=24 correct; torus-split constant flagged R2; actual Wilson line-level readings (W),(H),(A),(TL) not proved | `PROVED-CONDITIONAL` on named readings; algebra `PROVED` |
| Complex-B holomorphy | Upstream relies on OCR-level printed lemma reading; no page-image lock; strict print-only proof absent | `PROVED-CONDITIONAL` (OCR reading) |
| 23-pairing / 463 monomial / p0=24 / N_b | Independently replicated exactly; `p0=6` false at fixed rate; `(1+|x|)^6` false | `PROVED` combinatorics/algebra |
| c2_infinity=B_L, history independence, B_eff | Exact residual decomposition, coefficient equivalence, total-contraction/monotone frontier and cascade counterexamples replicated; no structural sign/equality; actual Wilson unresolved | `PROVED-CONDITIONAL` + abstract `COUNTEREXAMPLE` |
| Infinite-dimensional cascade obstruction | CE-1/CE-2 and capacity-contraction failure verified | `PROVED` abstract Hilbert-space class |
| Pinned Balaban Gaussian-determinant B_eff | Only local one-plaquette exact rationals replicated; actual Balaban determinant and `B_eff=B_L` uncomputed | finite model `PROVED`; 4D `OPEN` |
| Non-Wilson testbeds/separators | p0=24/p0=6, plaquette, forcing/neutral-cycle/spike testbeds correct and properly scoped | `PROVED` / `COUNTEREXAMPLE` model class |
| Consumer bridge | Dependency graph acyclicity and no-edge claims verified; threshold numbers verified as normalized proof-route constants only | graph audit `PROVED`; thresholds `NUMERICAL` |

**Bottom line.** All replicated algebra, combinatorics, exact-rational, model-class and conditional results survive independent clean-room recomputation. Two errata R1 (context-dependent PASS count) and R2 (torus-split exponent) should be recorded; neither changes the qualitative conditional chain. No actual 4D SU(2) Wilson statement is closed.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
