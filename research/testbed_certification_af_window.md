# earlier report - Certified domain vacuity of the fixed-box obstruction and exact tuned-box testbeds (C01-L3, E3)

## Integrator card

- **Ledger item moved:** C01-L3 - Fixed/sub-principal box obstruction `16 T^4 eps <= 3/32` and the asymptotic-freedom window; decide whether actual Wilson tuning survives.
- **Opening exploited -> result:** earlier report §3 quantitative fixed/slow-box obstruction and `FIXEDBOX_ASYMPTOTICS.md` §2/§4 trajectory map -> certified critical couplings and AF-window domain analysis showing the rigorous v4 obstruction is **vacuous below explicit doubly astronomical cutoffs** (`beta>=264` needs `log10 N > 307.8`; the `T>=3` obstruction under `16T^4 eps<=3/32` needs `beta>=6,787,278.8`, i.e. `log10 N > 7,934,291`), plus exact 2D SU(2) continuum/finite-`N` and 2D `Z_2` tuned-box testbeds (principal survives above exact thresholds; sub-principal and fixed-time fail) and a toy-to-Wilson overclaim scope matrix. `code/checks.py` -> `logs/checks.log`: **115 PASS / 0 FAIL** (pure stdlib, exit 0).
- **Claims / labels:**
  1. Inherited v4 fixed-box constants `c, delta, a_*, Delta_T=2/93, T Delta_T=2/31, q_T<=186/2821, X_T>=log(60/31)>c` - **PROVED** (quoted v4 Theorem 10, exact arithmetic recertified).
  2. Certified critical couplings `beta_min(T)` for the inherited window and the sharp `V_T` window; certified two-loop tuning inverse `ell(beta_N)=log N`; v4-domain vacuity and principal/sub-principal window separation - **PROVED** (certified rational brackets; explicit thresholds).
  3. Exact 2D SU(2) transfer-tower testbed (continuum threshold `x_B`, finite-`N` certified Bessel traces; principal `x>x_B` gives `X<c`; sub-principal `T_N=sqrt(N)` and fixed `T=3` give `X>c` and grow) - **PROVED (2D solvable testbed; TOY comparator, no 4D transfer)**.
  4. Exact 2D `Z_2` finite-group tuned-box threshold `x_B=a_*/2=4.505426155751078653...`; principal survives, sub-principal fails - **PROVED (2D finite-group TOY)**.
  5. Abstract equal-gap `M_eff` witness (`q=9.1>a_*` but `X>c` at rank 3; `X<c` at rank 2; exact criterion `q>=a_*+log M_eff`) - **PROVED finite algebra (TOY separator)**.
  6. Decision: **actual Wilson principal tuning survives the quoted fixed/sub-principal box obstruction** (non-implication/vacuity; the obstruction also misses all polynomial sub-principal boxes for all feasible `N`). Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, `E`, mass gap remain **OPEN**.
- **Scope:** the only actual-4D-SU(2)-Wilson input is the quoted v4 Theorem 10 lower bound and its transfer-trace consequence; every 2D SU(2), 2D `Z_2`, finite-group, quoted finite-box (`4D Z_2 2^3`, `2+1D Z_2 4x4`), and abstract/equal-gap result is explicitly labelled testbed/TOY and is not promoted to 4D Wilson. The residual sub-principal region between the rigorous window and `T_N=Ns` is **OPEN** rigorously (toron sketch is `PROOF SKETCH WITH GAPS`).
- **Constants:** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.220777633837710765...e-4`; `a_*=log(1/delta)=9.010852311502157306090797...`; `c_1=11/(3 pi^2)=0.371511006688571828...`; `eps(beta/2)=24(log(beta/2)+5.42)/beta`; inherited `16T^4 eps<=3/32` <=> `T^4 eps<=3/512` <=> `beta >= 4096 T^4 (log(beta/2)+5.42)`; sharp `V_T=(3/16)d_T/(d_T+6/T^2)`, `d_T=1-e^{-a_*/T}`; 2D SU(2) `x_B=9.010852611920927...9.010852611921109`, `x_B-a_*=3.00418...e-7`; 2D `Z_2` `x_B=a_*/2=4.505426155751078653...`.
- **Files (workdir `the working archive report/`):** `CLAIM.md`, `REPORT.md`, `code/checks.py`, `logs/checks.log`, `logs/run_stdout.txt`, `tables/af_window.csv`, `tables/tuning_inverse.csv`, `tables/scope_matrix.csv`.
- **One-line public summary:** Exact rational certification of the 4D SU(2) fixed-box obstruction window along asymptotic freedom (vacuous below explicit astronomical cutoffs; principal box untouched) with exact 2D SU(2)/2D `Z_2` tuned-box testbed separators, leaving actual 4D `(B_tun)` open.

---

## 1. Setup and recertified inherited constants (`PROVED`)

On the cube `(2T)^3 x T` with `beta>=264` (`c_p=beta/2>=132`), `T>=3`, `eps(c_p)=12(log c_p+5.42)/c_p`, the quoted v4 Theorem 10 states (`FIXEDBOX_ASYMPTOTICS.md` Thm 2.1): if `16 T^4 eps < 3`, then `0 <= 1-r_1 <= Delta_T := 32 T^2 eps/(1-16 T^4 eps/3)`, hence `X_T >= log(1+(1-Delta_T)^T)`.

We recertify the earlier report chain at the boundary `v:=T^4 eps = 3/512`, `T=3`: `Delta_T = 2/93` exactly, `T Delta_T = 2/31`, `q_T <= T Delta_T/(1-Delta_T) = 186/2821 = 6/91`, `X_T >= log(1+(91/93)^3) > log(60/31) > c`. Rational-interval evaluations certify `e^c`, `delta`, `a_*` to width `<1e-24`, `60/31>e^c`, `log(60/31)>c`, `a_*-186/2821 > 8.94`, and `c_1` inside `(0.371511,0.371512)`. The algebraic equivalence `16 T^4 eps<=3/32 <=> beta >= 4096 T^4 (log(beta/2)+5.42)` is exact (`16*24=384`, `(3/32)/384=1/4096`).

## 2. Certified critical coupling, AF-tuning inverse, and v4-domain vacuity (`PROVED` certified)

### 2.1 Critical couplings `beta_min(T)`

For each `T`, `beta_min^old(T)` is the unique root of `beta = 4096 T^4 (log(beta/2)+5.42)`; `beta_min^sharp(T)` is the root of `beta = (24 T^4/V_T)(log(beta/2)+5.42)` (using the sharp threshold from the parallel analytic lane earlier report; our independent interval computation matches their certified `beta_min^sharp(3)=306225.092544122657` to all displayed digits). Certified brackets (`tables/af_window.csv`):

| `T` | `beta_min^old(T)` | `log10 N` at `beta_min^old` | `beta_min^sharp(T)` | `log10 N` at `beta_min^sharp` |
|---:|---:|---:|---:|---:|
| 3 | 6,787,278.812991 | 7,934,291.870 | 306,225.092544 | 357,973.5209 |
| 4 | 22,717,942.636682 | 26,557,156.832 | 854,919.198839 | 999,393.9594 |
| 5 | 57,856,858.577854 | 67,634,371.114 | 1,980,079.941150 | 2,314,701.0047 |
| 10 | 1,044,208,766.729743 | 1,220,674,746.812 | 30,970,384.103472 | 36,204,218.9805 |
| 100 | 14,344,706,002,881.245 | 16,768,888,537,388.92 | 405,428,337,536.426 | 473,943,669,575.19 |

`beta_min(T)` is strictly increasing in `T` (certified for adjacent table rows); just above `beta_min^old(3)`, `T=3` satisfies `16*3^4 eps <= 3/32` while `T=4` does not. The first `T>=3` obstruction is `T=3`, and the `beta_min^sharp` column shows the earlier report threshold enlarges the window by the asymptotic factor `(V_T/(3/512))^{1/4} -> 32^{1/4}=2.3784`, but not the order of magnitude of the required `N`.

### 2.2 Vacuity along the two-loop tuning

With `ell(beta)=beta/c_1-(51/121)log(1+beta/4)` (strictly increasing for `beta>0` since `1/c_1-(51/121)/(beta+4)>0`), `C(h)=0` tuning `ell(beta_N)=log N` has certified inverse (`tables/tuning_inverse.csv`):

| `N` | `beta_N` | `N` | `beta_N` |
|---:|---:|---:|---:|
| `10^3` | 2.64580 | `10^100` | 86.03116 |
| `10^6` | 5.26412 | `10^300` | 257.28513 |
| `10^12` | 10.46652 | `10^307` | 263.27673 |
| `10^50` | 43.15811 | `10^308` | 264.13267 |

1. **`beta>=264` domain threshold.** `beta=264` corresponds to `ell(264)=708.8392`, i.e. `log10 N=307.84499`: `beta_N<264` for all `N<=10^307` and `beta_N>264` for `N>=10^308`. Thus for every conceivable lattice size (`N` below `10^308`) the quoted v4 theorem's hypothesis `beta>=264` is simply not met along the AF tuning. (For a general fixed `C(h)`, the same cutoffs shift by `e^{-C}`; they remain astronomical for any fixed tuning constant.)
2. **`T>=3` vacuum.** Even after entering `beta>=264`, no `T>=3` box is obstructed until `beta` reaches `beta_min^old(3)=6,787,278.812991` (`log10 N>7.93e6`) under `16T^4 eps<=3/32`, or `beta_min^sharp(3)=306,225.092544` (`log10 N>3.58e5`) under the sharp `V_T`. Hence the rigorous fixed/sub-principal obstruction contains **zero** `T>=3` boxes for every `N` below `10^{357,973}` (sharp) or `10^{7,934,291}` (inherited).
3. **Principal window.** At `N=10^k` (`k=3,6,12,50,100,300,307`) the old-window boundary `T_max^old(N) = [beta_N/(4096(log(beta_N/2)+5.42))]^{1/4}` is certified `<1` (0.103, 0.119, 0.138, 0.188, 0.219, 0.280, 0.281 respectively), far below `N s` for `s=1` and even `s=1/100`; directly `16 N^4 eps(beta_N/2) > 3/32` at `T=N` in every case. The asymptotic `T_max(N)=Theta((log N/log log N)^{1/4})` is `o(N s)` for every fixed `s>0`.

**E3 finding (domain vacuity):** the quoted actual-Wilson fixed-box obstruction is valid but has an enormous threshold gap: its hypothesis is unmet along AF tuning below `N≈10^{308}`, and its `T>=3` conclusion is empty below `N≈10^{3.6e5}` even with the sharpened threshold. It therefore kills only fixed boxes and boxes growing slower than `(log N/log log N)^{1/4}` at `N` far beyond the above cutoffs; it cannot refute the principal tuned box or any polynomial sub-principal box `T_N=N^alpha` at any feasible `N`.

## 3. Exact testbeds tied to C01-L3 (`PROVED` solvable/finite testbeds; all TOY comparators only)

### 3.1 Testbed A: 2D SU(2) exact transfer tower (`TOY` comparator, no 4D transfer)

The exact 1+1D Wilson transfer on a spatial circle has `e_m(beta)=c_m(beta)=2I_{m+1}(beta)/beta`, `Z_N=sum_m (c_m/c_0)^{L_x L_t}`, `L_x=2Ns`, `L_t=Ns`, `beta=4N^2/g^2`, with continuum `X_cont(x)=log Z(x)`, `Z(x)=sum_{m>=0} e^{-x m(m+2)/3}`, `x=3g^2s^2/4` (earlier report §2; `2D_ANALOG.md`).

- **Exact continuum threshold:** `Z(x_B)=e^c` certified at `x_B in [9.010852611920927301, 9.010852611921109200]` (contains `9.010852611921107`), with `x_B-a_* in [3.00418e-7, 3.00421e-7]` (positive multiplicity shift): `X_cont(3.67)=0.025212>c`, `X_cont(4.5)=0.011054>c`, `X_cont(9)=0.000123402>c` (fails just below threshold), `X_cont(9.19)=0.000102050<c`, `X_cont(10)=0.000045399<c`. **Principal `T_N=Ns` survives for `x>x_B`.**
- **Sub-principal `T_N=sqrt(N)`:** `x=3/(4N)` -> `X_cont` certified `1.17597 (N=4)`, `1.90114 (16)`, `2.594-2.627 (64)`, `3.021-3.455 (256)`, all `>c` and above the exact lower bound `log(1+e^{-2/N})>c`; `X_cont(3/(4N))~0.5 log N -> infinity`. **Sub-principal boxes fail.**
- **Fixed lattice time `T=3`:** `x=27/(4N^2)` -> `X_cont=0.76296 (N=4)`, `2.20003..2.20108 (16)`, `3.1035..3.8737 (64)`, increasing and `>c`. **Fixed boxes fail.**
- **Certified finite-`N` Bessel traces** (outward relative-precision intervals; positive series with geometric tails): at `s=3.5` (`x=9.1875>x_B`), `X_4=0.000095194224` (matches earlier report `0.000095194224`), `X_8=0.000100484037`, `X_16=0.000101847101`, all `<c`; at `s=3.25` (`x=7.921875<x_B`), `X_4=0.000340817565`, `X_8=0.000357084149`, `X_16=0.000361256312`, all `>c`. Finite-`N` sub-principal/fixed-time lower bounds via the single `m=1` term: `T=2,N=4`: `X_4>=0.60312`; `T=4,N=16`: `X_16>=0.66997`; fixed `T=3`, `N=4`: `>=0.50299`, `N=16`: `>=0.68004`; all `>c`.

This is an exact solvable **separator**: principal tuned box survives, sub-principal/fixed-time boxes fail. It proves nothing about 4D: 2D has quadratic `beta_N=4N^2/g^2` (no asymptotic freedom), an explicit spectrum (no missing `(P)`), no free-gluon/toron obstruction, and no `16T^4 eps` theorem.

### 3.2 Testbed B: 2D `Z_2` finite-group tuned box (`PROVED` finite-group 2D TOY)

With `X(x)=log(1+e^{-2x})`, `X(x)<=c <=> 1+e^{-2x}<=e^c=1+delta <=> x>=a_*/2`. Certified threshold `x_B=a_*/2=4.505426155751078653...`; `X(4.5)=0.000123402>c`, `X(4.6)=0.000101034<c`, `X(5)<c`, `X(9)<c`; sub-principal `x->0` gives `X->log 2>c`. Again principal survives and sub-principal fails, in an exactly solvable finite-group lower-dimensional model; **TOY only**.

### 3.3 Quoted finite-group/finite-box seed testbeds (`TOY`, cited not recomputed)

earlier report/earlier report: exact 4D `Z_2` `2^3` finite box has `X(1)<=c` only for `beta<beta*~0.00318933` (at crossover `X(1)=24537c`); earlier report/earlier report: 2+1D `Z_2` `4x4` principal `N=2` passes at `t=1/10` and fails at `t=3/20`. These are finite-group finite-box facts, not actual 4D SU(2) ceilings.

### 3.4 Abstract equal-gap `M_eff` witness (`PROVED` finite algebra, TOY)

At `q=9.1>a_*`, an equal-gap rank-3 positive transfer spectrum gives `X=log(1+2e^{-q})=0.000223307>c`, while rank 2 gives `X=log(1+e^{-q})=0.000111660<c`; the sharp rank-3 criterion is `q>=a_*+log 2=9.703999492062102615...`. This shows the tuned-box identity `q>=a_*+log M_eff` is load-bearing, and that edge-gap data alone cannot decide `X<=c`; no Wilson realization is implied.

## 4. Toy-to-Wilson overclaim audit (`tables/scope_matrix.csv`)

| Object | Result (THIS SLOT) | Label | 4D Wilson scope / overclaim flag |
|---|---|---|---|
| 2D SU(2) principal `T_N=Ns` | `X_N<c` certified for `s=3.5`, `N=4,8,16`; threshold `x_B=9.010852611921...` | PROVED 2D testbed | NO 4D transfer; quadratic `beta_N`, no AF; **FLAG: 2D survival does not prove 4D `(B_tun)`** |
| 2D SU(2) sub-principal `T=sqrt(N)`, fixed `T=3` | `X_cont>c`, grows; finite-`N` lower bounds `>c` | PROVED 2D testbed | Structural comparator only; matches 4D toron sketch heuristically |
| 2D `Z_2` tuned box | exact threshold `a_*/2`; principal survives, sub-principal fails | PROVED finite-group 2D TOY | **FLAG: toy finite-group benchmark only** |
| 4D `Z_2 2^3`, 2+1D `Z_2 4x4` (quoted) | finite-box crossings/brackets | PROVED finite exact / TOY | **FLAG: not actual 4D SU(2) ceiling** |
| Abstract equal-gap `R` states | `q=9.1>a_*` gives `X>c` at `R=3`, `<c` at `R=2` | PROVED finite algebra / TOY | **FLAG: abstract toy cannot decide 4D** |
| v4 Thm 10 fixed/sub-principal obstruction (quoted) | `beta>=264,T>=3,16T^4eps<=3/32 => q_T<=186/2821, X_T>=log(60/31)>c`; domain vacuous below explicit `beta,N` cutoffs | PROVED (quoted theorem) + certified | ACTUAL 4D SU(2) WILSON (quoted input); touches only fixed/slow boxes, not principal/feasible sub-principal; **OK only as non-implication** |

Explicit overclaims rejected: (i) presenting 2D SU(2) or 2D `Z_2` principal-box success as evidence for actual 4D `(B_tun)`; (ii) presenting the 4D `Z_2` `2^3` crossing or 2+1D `Z_2` brackets as actual 4D SU(2) fixed-box ceilings; (iii) using abstract two-state/equal-gap spectra as 4D Wilson counterexamples; (iv) treating the v4 fixed-box obstruction as refuting the principal tuned box (it does not; domain vacuity and `T_max=o(Ns)`).

## 5. Ledger status change and decision for C01-L3

- **C01-L3 status change (E3 contribution):** from "inherited window `16T^4 eps<=3/32` with unspecified effective range" to (a) exact certified critical couplings for the inherited and sharp thresholds; (b) certified v4-domain vacuity along the two-loop AF tuning (`log10 N > 307.84` just to enter `beta>=264`; `log10 N > 3.58e5` sharp / `>7.93e6` inherited before any `T>=3` is obstructed); (c) certified `T_max(N)<1` at all sampled feasible `N` and `16 N^4 eps>3/32` at the principal box; (d) exact 2D SU(2) and 2D `Z_2` testbed separators with finite-`N` certification; (e) toy-to-Wilson scope matrix.
- **Decision:** actual Wilson principal tuning **survives** the fixed/sub-principal box obstruction (`PROVED` non-implication/vacuity, independent of earlier report's analytic sharp-threshold route and consistent with it). Fixed boxes and polylogarithmically slow boxes are rigorously killed only at astronomical `N`/`beta`; polynomial sub-principal boxes are outside the rigorous v4 window at all feasible `N` (their heuristic toron no-go remains `PROOF SKETCH WITH GAPS`). Actual 4D SU(2) Wilson `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and mass gap remain **OPEN**; no positive evidence for `X<=1/8192` is produced.
- **Cross-check with parallel analytic lane earlier report:** our independent certified `beta_min^sharp(3)=306225.092544` and `log10 N=357973.5209` agree with earlier report's `306225.092544122657` / `N~10^{3.58e5}`; the E3 lane adds the `beta>=264` vacuity threshold (`N~10^{307.84}`), old-window critical couplings (`6.787e6` at `T=3`), tuning inverse table and exact testbeds.

## 6. Reproduction and credits

From `yang-mills/the working archive report/`: `python3 code/checks.py` (pure Python 3 stdlib, deterministic, relative-precision `Fraction` intervals, ~3 min on the campaign host) writes `logs/checks.log` (**115 PASS / 0 FAIL**, exit 0) and `tables/{af_window,tuning_inverse,scope_matrix}.csv`. Seeds/credits: earlier report §2-§3 (2D SU(2) tower, fixed-box constants), earlier report §5 (fixed-box no-go scope and exact finite-group TOY testbeds), earlier report (rational-interval certification style; no code copied), `research/FIXEDBOX_ASYMPTOTICS.md` / earlier report Thm 2.1-2.2 and §4 (quoted v4 Thm 10, trajectory map), `research/2D_ANALOG.md` (2D heat-kernel formulas), earlier report (parallel sharp-threshold analytic lane). No external sources, no network, no third-party packages.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
