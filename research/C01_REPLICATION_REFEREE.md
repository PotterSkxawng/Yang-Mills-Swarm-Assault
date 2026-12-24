# Independent replication and referee report: sharp compression tails, tuned-box constants, and scope audit

## Integrator card

- **Claims/labels:** Independent replication/referee of the sharp two-block compression theorem and its extremal counterexample (`PROVED`), sharp Wilson-slice tail identity (`PROVED`), tuned-box multiplicity identity (`PROVED`), certified 2D SU(2) and rotor tuned-box brackets (`PROVED` exact interval arithmetic, model/testbed only), sector-resolved convex certificate (`PROVED`), single-plaquette positivity/tail constants (`PROVED` exact interval), and mass-gap route consumer inequalities (`PROVED-CONDITIONAL` on quoted inputs); two presentation errata issued (`ERRATUM`, non-load-bearing).
- **Scope:** No actual 4D SU(2) Wilson theorem, counterexample, or crossover fixed-box impossibility is claimed or replicated. All replicated statements are finite-dimensional algebra, single-plaquette/lower-dimensional models, exact interval evaluations, or conditional reductions; actual 4D Wilson tuned-box targets remain `OPEN`.
- **Constants verified:** `c=1/8192`; `delta=e^c-1=1.2207776338377107650351967...e-4`; `a_*=log(1/delta)=9.01085231150215730609079739...`; sharp tail `delta_N^sharp=e^{3 beta}c_0^3 sqrt(r_N)/(2-sqrt(r_N))`; 2D root `x_B=9.0108526119211...` with `Z(a_*)>e^c` and `x_B-a_*=3.0041895e-7...`; rotor `x_*=10.109545977...`, `x_*-a_*=1.098693665...`, `x_*-x_single=8.1377e-5...`; single-plaquette `min q_2(beta=2)=0.131210228804...`, `delta_4=0.522160340633...`; consumer `64*32^19*137^2<4*63^19` and `R_min=18.6190913...`.
- **Files:** `replicate.py` (clean-room pure Python 3 stdlib interval suite, no seed imports), `replicate.log` (full PASS/FAIL run), `REPORT.md` (this synthesis).
- **One-line public summary:** An independent clean-room interval-arithmetic referee confirms the campaign's sharp compression-tail, tuned-box/model calibration, and consumer constants, while recording two presentation errata and confirming that actual 4D Wilson transfer claims remain open.
- **Opening exploited:** Sharp two-block compression theorem and `(1,1,1)` character tail; tuned-box identity and certified 2D SU(2) calibration; rotor tuned-box bracket; sector convex certificate; single-plaquette `eta_N`/`delta_N` positivity engine.
- **Ledger item moved:** Independent replication/referee gate for the sharp compression-tail and character-truncation constants, with line-locked scope verdicts on the dependent tuned-box, zero-free/multiplicity, benchmark, and consumer items.

---

## 1. Verdict table

| # | Replicated statement | Source opening | Label | Replication verdict |
|---:|---|---|---|---|
| 1 | `c=1/8192`, `delta=e^c-1`, `a_*=log(1/delta)` exact interval brackets | tuned-box identity / multiplicity seeds | `PROVED` | **PASS** (`delta` width 3.5e-88; `a_*` inside seed bracket) |
| 2 | Sharp compression norm `||T-PTP|| <= M a^2 b/(2a-b)`, attained by explicit rank-1 2x2 `K` | C02 sharp two-block theorem | `PROVED` | **PASS** (exact extremizer; 400 random rational feasible blocks; scalar proof bound grid; mutation rejected) |
| 3 | Sharp `(1,1,1)` tail `delta_W36/delta_sharp=4-r`; at `beta=1,N=4` `rho_sharp=3.16401e-3`, `delta_sharp=9.17749e-2` | C02 sharp character tail | `PROVED` | **PASS** (exact identity and independent Bessel interval brackets) |
| 4 | Tuned-box identity `-log S = q_T - log M_eff`; multiplicity thresholds `a_*+log M` | C05 tuned-box multiplicity | `PROVED` | **PASS** (50 rational spectra; thresholds match to 1e-9) |
| 5 | 2D SU(2) calibration: `x_B in [9.010852611920645,9.010852611921555]`, `Z(a_*)>e^c`, `x_B-a_* approx 3.0041895e-7` | 2D SU(2) Wilson calibration | `PROVED` (model) | **PASS** (exact rational-Taylor interval root; bare edge fails) |
| 6 | Rotor bracket `x_* in (10.109545977,10.109545978)`, `log M_eff=1.098693665...`, `x_*-x_single=8.1377e-5` | tuned-box rotor benchmark | `PROVED` (reduced model) | **PASS** (exact interval `theta_3`/`Z_tor` signs) |
| 7 | Sector-resolved convex certificate `sum z_j^k <= A*(Theta,u,k)`, sharp at `M` copies of `u` plus remainder | sector-resolved certificate theorem | `PROVED` | **PASS** (200 random rational tests; exact extremal equality; `k=1` identity) |
| 8 | `beta=2`: `q_1(pi)<0`, `q_2>0` (`min=0.131210228804...`), `q_3(pi)<0`, `delta_4=0.522160340633...<1`; `eta_22(10)=2.35157e-9` | single-plaquette truncation positivity engine | `PROVED` | **PASS** (exact intervals; non-upward positivity confirmed) |
| 9 | mass-gap route consumer: exact integer inequality `64*32^19*137^2<4*63^19`, floor-safe `R=19/2` ratio `0.87896`, `R=20` bound `0.009145`, `R_min=18.6190913...` | consumer constants | `PROVED-CONDITIONAL` | **PASS** (exact rational/integer arithmetic; quoted upstream chain untouched) |
| 10 | Mutation/corruption detection: shifted `a_*`, scaled sharp tail, shifted rotor root, doubled `delta_4`, shifted 2D root | referee harness | self-test | **PASS** (all five corruptions flagged) |

`replicate.py` ran to completion with **41 PASS / 0 FAIL** in about 1 second (pure Python 3 standard library; outward-rounded Decimal/Fraction intervals; no seed code imported).

---

## 2. What was checked and how

### 2.1 Exact constants and sharp compression tail
The suite re-derives `delta=e^{1/8192}-1` and `a_*=log(1/delta)` using directed-rounding Taylor/atanh series and records intervals of width `3.5e-88` (`delta`) and `<1e-70` (`a_*`). The compression theorem was tested independently in three ways: (i) exact rational verification that the explicit rank-one `K=[[1-rho,sqrt(rho(1-rho))],[...,rho]]`, `rho=a/(2a-b)`, has determinant 0, trace 1, and residual eigenvalue exactly `a^2 b/(2a-b)`; (ii) 400 deterministic random rational feasible 2x2 contractions satisfy the operator-norm bound; (iii) the proof's scalar quadratic bound is verified on a rational grid. Multiplying the constant by `0.999` is rejected by the extremizer, confirming sharpness in the norm/positivity class. The tail identity `delta_W36/delta_sharp=4-r` is exact for rational `r`; independent Bessel intervals at `beta=1,N=4` reproduce the sharp-tail table entries.

### 2.2 Tuned-box identity, 2D SU(2) and rotor calibrations
The algebraic identity `-log S=q_T-log M_eff` was checked on 50 rational spectra. The 2D SU(2) tower `Z(x)=sum_{m>=0} exp(-x m(m+2)/3)` was evaluated by exact rational-Taylor intervals with geometric tail; the certified root bracket lies inside `[9.0108526119211-4.55e-13,9.0108526119211+4.55e-13]`, `Z(a_*)>e^c`, and the `x_B-a_*` bracket overlaps `3.004189501454e-7`. For the rotor `Z_tor(x)=(theta_3(x)^3+1)/2`, exact interval signs certify `x_* in (10.109545977,10.109545978)` (inside the seed bracket), `log M_eff` overlapping `[1.0986936644,1.0986936675]`, and shift `x_*-x_single` inside `[8.13758,8.13788]e-5`. These are exact reduced-model computations, not 4D Wilson transfer statements.

### 2.3 Convex certificate and single-plaquette positivity
The sector convex lemma `sum_j z_j^k <= A*(Theta,u,k)` was tested on 200 rational feasible vectors and its equality clause on `M` copies of `u` plus remainder; `k=1` reduces to `Theta`. For the beta=2 single-plaquette density `q_beta=sum (n+1) r_n chi_n`, exact Bessel intervals reproduce `q_1(pi)<0`, global `q_2` minimum `0.131210228804...>0`, `q_3(pi)<0`, and `delta_4=0.522160340626...<=delta_4<=0.522160340633...<1`; `eta_22(beta=10)=2.35157e-9` matches the seed. The non-monotonicity `q_2>0>q_3` (with `q_4>0`) is therefore confirmed.

### 2.4 Consumer constants
Exact integer arithmetic confirms `64*32^19*137^2=47...288 < 4*63^19=61...908` (ratio 0.772574), hence the floor-safe `R=19/2` bound `8(32/63)^{19/2}<2/137`; `R=20` yields `0.0091450119<0.014599`, and `R_min=2 log 548/log(63/32)=18.6190913...`. These remain conditional on the quoted universal `MAC(2)`, v4 Theorem 13(a), Smith consumer lemmas, and a tuned-box certificate that is still `OPEN` for actual Wilson.

---

## 3. Errata issued (non-load-bearing)

1. **Outward display truncation in one seed check log (`dec()` prints both endpoints truncated toward zero).** The printed 24-decimal `delta` bracket `[0.000122077763383771076503, 0.000122077763383771076503]` literally excludes the true value `0.0001220777633837710765035196...` (upper printed endpoint is below the true lower bound by `5.197e-25`); similarly the printed `M=1` threshold `9.010852311502` is below `a_*` by `1.573e-13`. The internal exact Fraction intervals and the underlying theorems are valid; the repair is to format the lower endpoint with floor and the upper endpoint with ceiling (or print guard digits). Verdict: **PASS on mathematics, ERRATUM on reporting/outward-formatting**.
2. **Vertex sign in the beta=2 `q_2` positivity log.** The true vertex of `q_2(x)=1+4r_1x+12r_2x^2-3r_2` is `x_*=-r_1/(6r_2) approx -0.5397422360`, not `+r_1/(6r_2)`. The seed code evaluates the correct minimum formula `1-3r_2-r_1^2/(3r_2)` and the positivity verdict is unaffected; only the printed/labelled vertex sign should be corrected. Verdict: **PASS on positivity, ERRATUM on sign label**.

---

## 4. Scope verdicts for the campaign ledger

- **Actual 4D SU(2) tuned-box criterion `X_N(s)<=1/8192` at one pinned tuned box:** `OPEN`. The replicated corpus supplies exact conditional reductions, model/testbed calibrations, and sharp finite truncation ceilings, but no actual-Wilson bound or 4D counterexample; this replication found no hidden 4D proof and upgrades nothing.
- **Actual-Wilson `(B_tun)/(B°)` and multiplicity:** identity `g>=a_*+log M_eff` is `PROVED`; actual Wilson edge gap and multiplicity uniformly along a principal sequence remain `OPEN`.
- **Fixed/sub-principal box obstruction:** `PROVED` only from quoted fixed-box theorems and explicit constants; it does not decide the moving tuned box. No independent proof of the quoted input was attempted here.
- **Exact symmetry-reduced transfer/truncation and sharp norm-only tail:** abstract sharp compression theorem and its two-state sharpness counterexample are `PROVED`; the `O(864)`-type norm/positivity ceiling is sharp in its declared class; any improvement for actual Wilson must use Wilson-specific structure and remains `OPEN`.
- **Zero-free/multiplicity:** exact tuned-box identity and abstract multiplicity counterexamples are established; zero-free strips alone do not bound `M_eff`; actual tuned-box sector certificates remain `OPEN`.
- **2D SU(2), finite-group, rotor benchmarks:** exact/interval calibration values are `PROVED` in their declared model scope; they are separators/testbeds only and transfer no 4D weak-coupling estimate.
- **Consumer map:** exact algebra and consumer constants are `PROVED-CONDITIONAL` on the quoted upstream chain and on `(B_tun)`/`(P)` for actual Wilson; the missing Wilson hypotheses remain explicit and `OPEN`.

**Bottom line:** All replicated core algebra, interval certificates, bounds, and consumer inequalities pass. Two non-load-bearing reporting errata were found; no mathematical refutation was found in the replicated core. Actual 4D SU(2) Wilson Yang-Mills transfer/tuned-box claims remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
