# Corrected Density-Floor Staircase for the OPE-Reconstruction-Mass-Gap Chain

**Theme:** principal · Wave report · Exact rational computation and certification

## 1. Result summary

The OPE → stress/Ward → scalar Wightman reconstruction branch of the 4D SU(2) Wilson Yang-Mills proof chain replaces the stress input `I2` by four named open roots `{I1_EXT, OPE_EXT, SUB, FLOOR}`. Its scalar bottleneck is the density-floor exponent condition on the channel/subtraction margin. Two formulas were in circulation:

- the Taylor-order-dropped exponent `σ_old(w,d;κ,θ)=max(7−w−θ, 7−d+κ−θ)`, which at fixed `{0,4,5}` subtraction gives `σ=1+κ` and a `κ<1` boundary with a unit-step staircase; and
- the order-aware exponent `σ_m(w,d;κ,θ)=max(7−w−θ, 7−m−d+κ−θ)`, where `m` is the Taylor order.

This report certifies the order-aware formula by exact rational closed-form identities (`L=16`, so every quarter-power is rational) and derives the corrected consequences:

1. **Order-aware exponent (`PROVED`, exact rational identities).** For `a=L^{-N}`, `s_j=aL^j`, the raw factor `R_m=a^{w−7}L^m Σ_{j=0}^{N−1} s_j^{m+d−w−κ}` has the exact closed forms below for `p=m+d−w−κ >0, =0, <0`, and growth exponent `σ_m(w,d;κ,0)=max(7−w, 7−m−d+κ)`:
   - `p>0`: `R_m=a^{w−7}L^m(1−a^p)/(L^p−1)`, exponent `7−w`;
   - `p=0`: `R_m=a^{w−7}L^m N`, critical log, exponent `7−m−d+κ`;
   - `p<0`: `R_m=a^{m+d−7−κ}L^m(1−L^{pN})/(1−L^p)`, exponent `7−m−d+κ`.
   Verified for `(m,w) ∈ {(0,7),(1,6),(2,7)}`, `d=5..13`, `κ ∈ {0,1/4,...,3}`, `N=1..5` (27 aggregate identities, 1755 exact cases, 0 failures).

2. **Fixed `{0,4,5}` subtraction, full Ward source (`PROVED`).** B4 order-zero selection gives `Hom_{B4}(R⁴⊗V₄,V_d)=(0,0,53,0)` at `d=0,4,5,6`; first-order channels exist at `d=0,4` and every even `d≥6` (`3,40,889,...`); second-order channels at odd `d≥5`. After removing `{0,4,5}` the retained channels are `m=0`: odd `d≥7`; `m=1`: even `d≥6`; `m=2`: odd `d≥7`. Therefore
   ```
   σ_fixed(κ) = max(1, κ),          σ_fixed(κ) < 2  ⇔  κ < 2.
   ```
   The `(IB_η)` window is `(0,1)` for `0≤κ≤1` and `(0,2−κ]` (open when the net log power `Q>0`) for `1<κ<2`; `η_max=min(1,2−max(1,κ))`. Exhaustive enumeration over all `2⁹` subsets of `{0,4,5,6,7,8,9,10,11}` on the quarter grid `0≤κ≤4.5` shows `{0,4,5}` is the unique inclusion-minimal removal set for `κ<2` (connected variant `{4,5}`).

3. **Corrected adaptive staircase (`PROVED`).** Removing all allowed channels `d≤M` (`M≥5`): `q_min(M)=min_{retained}(m+d−5)=M−4` (`M` even), `M−3` (`M` odd), `σ_M(κ)=max(1, κ−q_min(M)+2)`, ceiling `κ<q_min(M)`. Hence for every integer `j≥0` and `κ∈[2j,2j+2)` the unique inclusion-minimal downward-closed prefix with `σ_worst<2` is `{0,4,5,...,5+2j}` (connected `{4,...,5+2j}`), with worst channels `m=0,d=7+2j` and `m=1,d=6+2j`, `σ_worst=max(1,κ−2j)∈[1,2)` and ceiling `κ<2j+2`. At `κ=2j+2` the old prefix gives `σ=2`, the next prefix `{0,4,...,7+2j}` gives `σ=1`. Window widths are **2**, not 1.

4. **Exact refutation of the stale `κ<1` boundary (`ERRATUM`).** The unit-step staircase `κ∈[n,n+1) ⇒ {0,4,...,5+n}` is the `m=0`-only artifact. It is correct only on even unit intervals `[2j,2j+1)` and over-removes one dimension on odd intervals `[2j+1,2j+2)` (e.g. `κ∈[1,2)` needs only `{0,4,5}`, not `{0,4,5,6}`; `κ∈[3,4)` needs only `{0,4,5,6,7}`, not through `8`). Exact witness at `κ=3/2`, `m=1,w=6,d=6`: `R_1=64^N(64/3)(1−4^{-N}) ∼ a^{-3/2}`, so `σ=3/2<2` (the stale formula gives `5/2`); at `κ=3/2, η=1/4`, `Q_j=16 s_j^{1/4}` has `max_j Q_j=8` for every `N`, satisfying `κ+η=7/4≤2` (the stale criterion `≤1` rejects it). Removing the first-order `d_C=6` channel alone is power-neutral (`σ` stays `max(1,κ)`, ceiling `κ<2`); removing all of `m=1` gives `σ=κ` but still ceiling `κ<2` from the order-zero `d=7` channel. Raising the ceiling to `κ<4` requires removing both `d=6` and `d=7` (prefix `{0,4,5,6,7}`, `M=7`).

5. **Certified OPE/reconstruction leaf-cut-constant table (`PROVED` finite graph/cuts/constants).** The 45-node OPE/reconstruction/mass-gap sub-DAG is acyclic in base (27 rules) and refined (28 rules) presentations. Exact frontiers match the audited consumer graph: `OS_BASE {BAL,R47}`; `OPE_WORD {BAL,R47,I1}`; `STRESS_WARD,F3 {BAL,R47,I2}`; `GAP_H,E4_COORD,SPECTRAL_GAP {BAL,R47,E}`; scalar `EUCL_SCALAR,E1_SCALAR,RECON,WIGHTMAN_SCALAR,CLUSTER_SCALAR,JOINT_SPEC,MASS_GAP_QFTCONTENT {BAL,R47,E,I2}`; `E1_FRAME` adds `SD_FRAME,WARD_FRAME,AN_FRAME`; `WIGHTMAN_ALL` adds `SHARP_TIME`. Refinement replaces `I2` by `{I1_EXT,OPE_EXT,SUB,FLOOR}` in exactly the 11 `I2`-dependent targets (+3 leaves each), all others unchanged. Non-reachabilities: `I1` never reaches `STRESS_WARD/F3/E1_SCALAR/WIGHTMAN_SCALAR/MASS_GAP_QFTCONTENT/GAP_H`; `E` never reaches `OS_BASE/OPE_WORD/STRESS_WARD`; `I2` never reaches `GAP_H/SPECTRAL_GAP/E4_COORD/OS_BASE`; refinement roots never reach `SPECTRAL_GAP/GAP_H/OS_BASE/WALL2_GAP`. Exhaustive minimal-input cuts: `F3` 2 (`{I2_DIRECT}`, `{I1_EXT,OPE_EXT,SUB,FLOOR}`); scalar `E1/RECON` 4 (minimum 2); `FRAME_E1` 4 (minimum 5, includes the `I2` alternatives); adding `LIST_EXT` 4 (minimum 6). Constants verified: `D*=2/137`; `C_*=1708/25`; `q=3416/3425`; `1−q=9/3425`; `0.002631195<log(3425/3416)<0.002631196`; `0.6773988<log(63/32)<0.6773989`; `15log2>2/137`; `3/274+1/274=2/137`; `δ₁₀^max>1/8192>δ₁₁^max`; `16/625·625/256=1/16`; `ϖ≤1/2` iff `C_A≤2,Γ=1`; `1/4097<2/137`; `C_new=426149/6250<C_*`; `q_new=426149/428125`; `1−q_new=1976/428125>23/5000`; frame contacts `10=3+5+1+1`, branch dims/codims `(3,6,7,10)/(7,4,3,0)`, actual branches `N=0,W` codims `7,3`.

6. **Surviving neighboring obstructions (`PROVED` finite/exact).** Block plaquette count `N_P(n)=6n²(n+1)²≤24n⁴`; positivity-only floor gives effective exponent `≥12βn³→∞` (`κ=∞` worst case); averaged `L^q` constant `w/p^{1/q}=1` vs pointwise `w/p=k^{q−1}` (`q=2..8`, `k=2..20`); spectral support `{0,1/k,3}` has scalar gap `3` but full gap `1/k→0`.

7. **Scope and open status.** All results are exact finite/kinematic algebra, exact rational identities, exhaustive finite enumeration, a finite dependency graph, and exact constants. The corrected `κ<2` is the sharp kinematical boundary of the conditional channel algebra, not an actual-Wilson theorem. All actual 4D SU(2) Wilson inputs - the OPE `I1_EXT`, repaired `OPE_EXT`, exact coincident subtraction `SUB`, density floor `FLOOR` (`κ<2` quantile form), `I2`, `E`, Ward/F3, scalar and frame covariance, Wightman reconstruction, the mass gap, and the Clay problem - remain **open**. No actual-Wilson statement is proved or refuted.

A pure-stdlib exact-arithmetic certificate (`public_checks.py`, output `public_checks.log`) verifies 99 checks with 0 failures.

---

## 2. Certified corrected staircase

| `κ` window | minimal removed dims | connected variant | worst retained | `σ_worst` | ceiling |
|---|---|---|---|---|---|
| `[0,2)` | `{0,4,5}` | `{4,5}` | `m=0,d=7; m=1,d=6` | `max(1,κ)` | `κ<2` |
| `[2,4)` | `{0,4,5,6,7}` | `{4,5,6,7}` | `m=0,d=9; m=1,d=8` | `max(1,κ−2)` | `κ<4` |
| `[4,6)` | `{0,4,5,6,7,8,9}` | `{4,...,9}` | `m=0,d=11; m=1,d=10` | `max(1,κ−4)` | `κ<6` |
| `[6,8)` | `{0,4,...,11}` | `{4,...,11}` | `m=0,d=13; m=1,d=12` | `max(1,κ−6)` | `κ<8` |

`q_min(M)=M−4` (`M` even), `M−3` (`M` odd); per-step `κ+η≤q_min(M)`. Removing the first-order `d_C=6` channel alone is power-neutral (ceiling `κ<2` unchanged). Corrected open scalar leaf: **density-floor exponent `κ<2`** (quantile form `κ_eff<2`) under fixed `{0,4,5}` subtraction, with all actual-Wilson leaves open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
