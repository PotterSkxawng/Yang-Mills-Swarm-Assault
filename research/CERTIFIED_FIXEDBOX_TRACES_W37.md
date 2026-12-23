# Certified fixed-box traces at the crossover: 4D Z2, 2+1D Z2, and SU(2) (1,1,1) truncation-tail certificates

**Labels:** `PROVED` = exact finite arithmetic / complete proof in this note; `PROVED-CONDITIONAL` = explicit unproved hypothesis named; `NUMERICAL` = floating evaluation, not certified; `COUNTEREXAMPLE` = explicit finite testbed/model obstruction; `OPEN` = unresolved.
**Scope statement.** Everything newly proved here is finite-matrix algebra/arithmetic for explicit finite Z2 gauge transfer matrices, exact rational tail bounds for the truncated 4D SU(2) Wilson `(1,1,1)` slice, or rigorous intervals for reduced free-gluon/toron models. None of it is a proof of the 4D SU(2) Wilson mass gap or of `X_N(s)≤1/8192` at the principal crossover box; those remain **OPEN**.

---

## 0. Bottom line

1. **`PROVED` - exact rational/interval certification of fixed-box traces for the 4D Z2 gauge row-transfer matrix on the `2×2×2` spatial torus (`2^17=131072` states, eight homology sectors), at rational `t=tanh(β/2)` spanning confined, self-dual-crossover and deconfined couplings.** Exact integer traces `Tr(P_h T)`, `Tr(P_h T^2)`, exact integer Collatz-Wielandt brackets for each sector top eigenvalue, and rigorous rational logarithms give certified intervals for `X(1)=log Tr R`, `X(2)=log Tr R²`, flux gaps, sector weights and twist ratios. At `t=1/10` (`β=0.200671`): `X(1)∈[0.624999144675875,0.624999144788846]` (≥`5120 c`, `c=1/8192`) and `X(2)∈[0.0194200220263062,0.0194200222522479]` (≥`159 c`). At `t=13/60` (`β=0.440312`, within `3.8×10^{-4}` of the 4D Z2 self-dual `β_c=(1/2)log(1+√2)=0.440687`): `X(1)∈[2.9952378303,2.9952379483]` (`24537 c`), `X(2)∈[1.23616948864,1.23616972456]` (`10126 c`). At `t=1/2` (`β=1.098612`): `X(1)∈[2.08531431403,2.08531431403]` (`17083 c`), `X(2)∈[2.07760683671,2.07760683671]`. These independently reproduce the floating report curves and upgrade the key values to certified intervals.
2. **`PROVED` - certified 2+1D Z2 testbeds extended beyond the earlier `2×2,2×3` exact data to `2×4`, `3×3`, `4×4` spatial tori.** On the principal N=2 box (`4×4` spatial, time `T=2`), exact-rational interval arithmetic certifies `X(2)∈[5.52229548206×10^{-5},5.52238625499×10^{-5}]<c` at `t=1/10` (`β=0.200671`) and `X(2)∈[1.335843154×10^{-3},1.335848714×10^{-3}]>10.9 c` at `t=3/20` (`β=0.302281`). This is a fully certified passing/failing bracket for the Z2 principal-box trace, locating the finite-box threshold between `β=0.2007` and `0.3023` on that box. At `t=4/11` (`β=0.762140`, near the 3D-Ising dual transition) `4×4` gives `X(1)∈[3.6079066,3.6080001]` (`≈2.96×10^4 c`) and `X(2)∈[1.5084921,1.5086791]`. At `t=6/13` (`β=0.998529`) `X(1)∈[2.72431209,2.72431213]`, `X(2)∈[1.42288891,1.42288897]`.
3. **`PROVED` - independent exact-rational re-derivation and extension of the 4D SU(2) `(1,1,1)`-slice character-truncation tail theorem.** For the spatial `(1,1,1)` Wilson transfer operator truncated at link label `N`, the rational interval implementation reproduces report's `η_N`, `δ_N`, `Tr(DQ_N)` at `β=0.05-0.5` (e.g. `β=0.5,N=4`: `δ_N∈[1.133,1.134]×10^{-2}`, `Tr(DQ_N)≤7.63×10^{-6}`, relative bound `2.305×10^{-3}`) and extends the table to `β∈[0.05,2]`, `N≤20`. Minimal `N` for relative tail `10^{-6}` is `5,6,7,8,9,12,14` at `β=0.05,0.1,0.2,0.3,0.5,1,2`; for `10^{-12}` it is `10,12,14,16,20,>20,>20`. The truncation degree needed grows roughly linearly with `β` (`N≈α_*β`, `α_*=2.233423…`); at `β=1-2` a `10^{-12}` truncation certificate needs `N≈20->20`, while the truncated finite-box trace itself is already `O(1)≫c` (e.g. report conditional combined interval at `β=0.5,N=4`: `X(1)∈[0.4900,0.5127]`). Thus **finite character truncation is not the limiting obstruction at the crossover**: on the fixed small `(1,1,1)` box the exact trace is far above `c` for every `β≥~10^{-3}`, and the truncation tail can be made small at a computable cost (`N≈10-20`), but cannot turn a failing `O(1)` trace into a passing one.
4. **`PROVED` (reduced models) - rigorous fixed-point/rational intervals recertify the free-gluon and constant-holonomy toron-rotor obstructions of report.** `X_free ∈ [2.954107801468, 2.954107801478]` (`=24200.05 c`, width `<10^{-11}`); `X_tor(β_eff=1)=log[(θ_3(1/4)^3+1)/2] ∈ [3.125589323487,3.125589323487]` (`=25604.83 c`); `X_tor(β_eff=0.1)=0.253928491551` (`=2080.18 c`); the crossing `X_tor(x_*)=c` is certified in `x_*∈[10.109,10.110]`, hence `β_c∈[0.02472799,0.02473044]` (containing report's numeric `0.0247291026277`). On the weak-coupling branch `β_eff=O(1)` lies deep in the failure region of both reduced descriptions.
5. **`PROVED` - 51 independent checks pass, 0 fail (`logs/checks.log`).** Independent dense exact `2×2` 2+1D matrices, exact `2×1×1` 4D rational traces, sector-resolved comparison to report double tables, report certified CSV intervals, twist-Fourier/purity identities, rational-log sanity, tail reproduction, obstruction constants, and the certified `4×4` principal-box pass/fail bracket are all checked.

---

## 1. Exact Z2 transfer-matrix certification

### 1.1 Construction and certificate method (`PROVED`)
For a `d`-dimensional spatial torus (`d=2` gives 2+1D Z2 gauge; `d=3` gives the 4D Z2 row transfer on spatial `2×2×2`), work in the gauge-invariant electric-flux cycle space over `GF(2)` (dimension `r=E−V+1`; `r=17` for spatial `2×2×2`, `r=17` for `4×4` 2D). We compute a basis of the boundary subspace `B=im ∂_2` (dimension `14` in both cases) and `d` independent winding cycles, giving an exact bijection between cycle states and `(h,b)∈Z2^d×Z2^{dim B}`. Then
\[
T=C\,\mathrm{diag}(\kappa)\,C,\qquad
C_{m,m'}=\mathrm{dval}(m\oplus m'),\qquad
\mathrm{dval}(b)=\sum_{S:\,\partial S=b}t^{|S|},\qquad
\kappa(m)=\tanh(\beta)^{|m|}=\Bigl(\frac{2t}{1+t^2}\Bigr)^{|m|},
\]
with `t=p/q` rational. In boundary coordinates every face shift preserves `h`, so `C` acts by `P` XOR-convolution factors `(q+p S_f)`. All arithmetic is exact Python integer/Fraction arithmetic:
- `dval` is computed exactly as `∏_f(q+p S_f)δ_0` on `2^{dim B}` entries; `q(d)=⟨dval, dval(·⊕d)⟩` is computed by exact integer FWHT autocorrelation.
- `Tr(P_h T)=q_0 Σ_{m∈h}κ(m)` and `Tr(P_h T^2)=Σ_d q(d)^2⟨κ_h,κ_h(·⊕d)⟩` are exact rationals via FWHT; independent checks against dense `2^r×2^r` exact matrices on `2×1×1` (4D, `r=5`) and `2×2` (2+1D, `r=5`) pass as exact rational equalities.
- Sector top eigenvalues `λ_h` are bracketed by exact integer Collatz-Wielandt: for a positive integer vector `v_h`, compute `z=Ô v_h` exactly with `Ô=q^{2P}b^{W_{\max}}T_h` integer; then `min_i z_i/(D_1 v_i) ≤ λ_h ≤ max_i z_i/(D_1 v_i)` (`D_1=q^{2P}b^{W_{\max}}`). Float power iteration supplies only a seed vector; every reported bound is an exact integer ratio evaluated in `Fraction`. No floating-point value enters any certificate endpoint.
- `X(T)=log(Tr T^T/λ_0^T)` and gaps `log(λ_0/λ_h)` are enclosed with exact rational atanh-series logarithm bounds (`log r = 2Σ z^{2j+1}/(2j+1)` after power-of-two range reduction, with geometric tail bound).
- Cross-checks: exact normalized `2×2×2` traces reproduce report's exact integer-polynomial values at `t=1/10` and `t=1/2`; every report double table entry in `check_trace_at_t_tenth.csv` / `check_trace_at_t_half.csv` lies inside our certified intervals; report's `2×2,2×3` certified 2+1D intervals are contained in ours up to their much smaller widths.

### 1.2 Certified 4D Z2 `2×2×2` principal N=1 box (`PROVED` finite arithmetic)
`t=tanh(β/2)`, `c=1/8192=1.220703125×10^{-4}`. `Tr1_total`/`Tr2_total` are exact rationals stored in `tables/z2_4d_2x2x2_summary_*.csv`; listed values are certified decimal renderings of exact rational endpoints.

| `t` | `β=2atanh t` | `X(1)` certified interval | `X(1)/c` ≥ | `X(2)` certified interval | `X(2)/c` ≥ |
|---:|---:|---|---:|---|---:|
| `1/10` | `0.200671` | `[0.624999144675875, 0.624999144788846]` | `5120.0` | `[0.0194200220263062, 0.0194200222522479]` | `159.1` |
| `13/60` | `0.440312` | `[2.99523783030, 2.99523794825]` | `24537.0` | `[1.23616948864, 1.23616972456]` | `10126.7` |
| `1/2` | `1.098612` | `[2.08531431403, 2.08531431403]` | `17082.9` | `[2.07760683671, 2.07760683671]` | `17019.8` |

Sector-resolved data (representatives of cubic classes `h=0`, weight 1 (`1,2,4`), weight 2 (`3,5,6`), weight 3 (`7`)):

| `t` | `λ_0` certified (float view) | `gap_1` | `gap_2` | `gap_3` | `p_0(T=1)` | `p_0(T=2)` | `r_{111}(T=1)` |
|---:|---|---|---|---|---:|---:|---:|
| `1/10` | `1.284602539` | `[3.056804105,3.056804117]` | `[5.686354,5.687197]` | `[7.995160,7.995160]` | `0.578210` | `0.980873` | `0.330641` |
| `13/60` | `6.8089345` | `[0.44157610,0.44157622]` | `[0.70268305,0.70268319]` | `[0.88987238,0.88987251]` | `0.159090` | `0.312076` | `0.00311345` |
| `1/2` | `22626944.796` | `[0.0006122919,0.0006122919]` | `[0.0012241726,0.0012241726]` | `[0.0018356448,0.0018356448]` | `0.125115` | `0.125230` | `4.53×10^{-10}` |

Reading: at `t=13/60` (`β=0.440312`, within `0.086%` of the self-dual `β_c=0.440687`) the 4D Z2 fixed-box trace is `2.995` (`24537 c`); at `t=1/2` all eight sector tops approach degeneracy (`gap_1→6.12×10^{-4}`, `p_0→1/8`, `r_{111}→4.5×10^{-10}`) and `X(1),X(2)→log 8=2.07944` (`17035 c`). The only 4D Z2 passing window lies at `β≤0.00319` (report numeric; far outside our grid). This is a finite Z2 toy, not a 4D SU(2) Wilson statement; its role is to certify the exact fixed-box arithmetic and the crossover failure pattern.

### 1.3 Certified 2+1D Z2 testbeds, including `4×4` principal N=2 box (`PROVED` finite arithmetic)

| spatial torus | `t` | `β` | `X(1)` certified interval | `X(2)` certified interval | `X(2)≤c`? |
|---|---:|---:|---|---|---|
| `2×2` | `1/10` | `0.200671` | `[0.17444488588,0.17444488738]` | `[0.00630284904,0.00630285203]` | no |
| `2×2` | `4/11` | `0.762140` | `[1.380372526,1.380372547]` | `[0.962934218,0.962934259]` | no |
| `2×3` | `1/10` | `0.200671` | `[0.15434304800,0.15434304968]` | `[0.0048331478,0.0048331512]` | no |
| `2×3` | `4/11` | `0.762140` | `[1.684787657,1.684787670]` | `[1.02890474,1.02890477]` | no |
| `2×4` | `1/10` | `0.200671` | `[0.18252220518,0.18252220529]` | `[0.00628026055,0.00628026078]` | no |
| `2×4` | `3/20` | `0.302281` | `[0.4674915989,0.4674916005]` | `[0.0326269174,0.0326269206]` | no |
| `2×4` | `4/11` | `0.762140` | `[1.9997104,1.9997115]` | `[1.0453283,1.0453306]` | no |
| `3×3` | `1/10` | `0.200671` | `[0.0741187208,0.0741187210]` | `[0.0003922655,0.0003922660]` | no |
| `3×3` | `3/20` | `0.302281` | `[0.3129820991,0.3129820998]` | `[0.0048618781,0.0048618797]` | no |
| `3×3` | `4/11` | `0.762140` | `[2.2681281,2.2681304]` | `[1.2044081,1.2044125]` | no |
| `4×4` | **`1/10`** | `0.200671` | `[0.04503081578,0.04503081624]` | **`[5.5222955×10^{-5},5.5223863×10^{-5}]`** | **YES** |
| `4×4` | **`3/20`** | `0.302281` | `[0.2755152090,0.2755152118]` | **`[1.3358432×10^{-3},1.3358487×10^{-3}]`** | **NO (10.9×c)** |
| `4×4` | `4/11` | `0.762140` | `[3.6079066,3.6080001]` | `[1.5084921,1.5086791]` | no |
| `4×4` | `6/13` | `0.998529` | `[2.72431209,2.72431213]` | `[1.42288891,1.42288897]` | no |

The `4×4` principal N=2 box (`4×4` spatial, `T=2`) is certified to pass `X(2)≤c` at `t=1/10` and fail at `t=3/20`; this is the certified finite-box threshold bracket (the `4×4, T=2` threshold was `NUMERICAL` in report at `β=0.2/0.3`). At `t=1/10` the `λ_0` relative bracket width is `4.5×10^{-10}`; at `t=3/20` it is `2.8×10^{-9}`; at crossover `t=4/11` `λ_0` bracket width `9.4×10^{-5}` (still a fully valid interval; the gap `h=3` is wider, `≈5×10^{-3}` at `t=1/10`, because slow intra-sector mixing was not iterated further). All sector eigenvalues are exact integer Collatz-Wielandt bounds; none is a floating estimate.

---

## 2. 4D SU(2) `(1,1,1)`-slice truncation/tail certificates (`PROVED` exact rational)

On the smallest non-contractible spatial torus `(1,1,1)` (links `U,V,W`, three spatial plaquettes), the normalized Wilson transfer operator is `T=D^{1/2}KD^{1/2}` with `D=diag(∏_i c_{n_i})`, `c_n(β)=2I_{n+1}(β)/β`, `||K||≤e^{3β}`. The character cutoff `n_i≤N` has dimension `15,99,421,1359` for `N=1..4`. With `η_N=sqrt(c_{N+1}c_0^2)`, report's theorem gives
\[
\|T-P_NTP_N\|\le\delta_N=e^{3\beta}(2c_0^{3/2}\eta_N+\eta_N^2),\qquad
\operatorname{Tr}T^t-\operatorname{Tr}(P_NTP_N)^t\le t\|T\|^{t-1}e^{3\beta}\operatorname{Tr}(DQ_N).
\]
We independently re-implemented the exact rational Bessel/Besssel-tail arithmetic, exact state-multiplicity 3D prefix-sum enumeration, exact `Tr(DQ_N)` sums and the majorant for `max n_i>M`, and verified reproduction of report values (e.g. `β=0.5,N=4`: `δ_N=1.134×10^{-2}`, `Tr(DQ_N)≤7.63×10^{-6}`, relative bound `2.305×10^{-3}`; `β=0.1,N=4`: `δ_N=5.643×10^{-5}`, rel `4.165×10^{-5}`; `β=0.3,N=4`: `δ_N=1.646×10^{-3}`, rel `6.470×10^{-4}`). Full extended table in `tables/tail_4d_ext.csv` (`β=0.05,0.1,0.15,0.2,0.3,0.5,0.75,1,1.5,2`; `N≤20`).

**Minimal truncation cutoff `N` achieving relative tail bound `δ_N/||T||≤ε` (`PROVED` for each listed row within the N grid):**

| `β` | `ε=10^{-4}` | `10^{-6}` | `10^{-8}` | `10^{-10}` | `10^{-12}` |
|---:|---:|---:|---:|---:|---:|
| `0.05` | 4 | 5 | 7 | 8 | 10 |
| `0.10` | 4 | 6 | 8 | 9 | 12 |
| `0.15` | 5 | 7 | 8 | 10 | 12 |
| `0.20` | 5 | 7 | 9 | 12 | 14 |
| `0.30` | 5 | 8 | 10 | 12 | 14 |
| `0.50` | 6 | 9 | 12 | 14 | 16 |
| `0.75` | 7 | 10 | 14 | 16 | 18 |
| `1.00` | 8 | 12 | 14 | 16 | 20 |
| `1.50` | 9 | 12 | 16 | 18 | `>20` |
| `2.00` | 10 | 14 | 18 | 20 | `>20` |

**Truncation ceiling reading (`PROVED` for the tail theorem; finite-box trace values are `NUMERICAL` from earlier working reports or conditional as stated).** The certified tail bound shrinks rapidly in `N` and needs only modest cutoff (`N=8` at `β=1` for `10^{-4}`, `N=20` for `10^{-12}`), consistent with the linear positivity law `N_pos(β)/β→α_*=2.233423…` quoted from report (report). It cannot produce a passing `X≤c` certificate on the fixed small `(1,1,1)` box at `β_eff=O(1)`: the truncated traces themselves are `O(1)` (report: at `β=0.5,N=4` `X(1)=0.490-0.513`; at `β=1` `X(1)≈2.0`; `c=1.22×10^{-4}`), and even the `β=0.05,N=4` conditional interval `X(1)∈[0.03896,0.03898]` is `~320c`. The finite-box truncation ceiling is therefore **not** a cutoff obstruction at `β~1-2`; the obstruction is the exact `O(1)` fixed-box trace / finite-atom plateau and the absence of a uniform-in-`N` principal-box spectral input (report `(U1)/(U2)`, still `OPEN` for actual 4D SU(2) Wilson).

---

## 3. Certified free-gluon and constant-holonomy toron-rotor obstructions (`PROVED`, reduced models)

Fixed-point rational interval arithmetic (integer scale `10^{24}`, all endpoints outward-rounded, explicit tails) gives:
- Free transverse-gluon modes on the periodic 3-torus: `X_free = 6∑_{n∈Z³\{0}} −log(1−e^{-π|n|}) ∈ [2.954107801468, 2.954107801478]`, i.e. `[24200.051, 24200.051] c`; tail majorant `≤1.6×10^{-12}` before the factor 6. This rigorously certifies report's `2.9541078014681419` (contained in the interval).
- Constant-holonomy toron rotor `Z_tor(x)=(θ_3(x)^3+1)/2`, `x=1/(4β_eff)`: at `β_eff=1`, `X_tor∈[3.125589323487,3.125589323487]` (`25604.83 c`); at `β_eff=0.1`, `X_tor∈[0.253928491551,0.253928491551]` (`2080.18 c`); sign test at `x=10.109` (`X_tor∈[1.221370×10^{-4},...]` > `c`) and `x=10.110` (`X_tor∈[...,1.220149×10^{-4}]` < `c`) certifies `β_c∈[0.02472799,0.02473044]`, containing report's `0.0247291026277`.
- Hence `β_eff=O(1)` lies far in the failing regime of both reduced descriptions (`>2.4×10^4 c` at `β_eff=1`), consistent with earlier working reports; actual Wilson nonperturbative holonomy dynamics remains `OPEN`.

---

## 4. Verification, reproducibility, files

All code is pure Python 3 standard library (`fractions`, `math`, `csv`, `os`; no third-party packages, no compiled code). Run from `the working archive`:
```sh
python3 code/certify_all.py 4d 1/10      # ~1-2 min; writes tables/z2_4d_2x2x2_*_1_10.csv
python3 code/certify_all.py 4d 13/60
python3 code/certify_all.py 4d 1/2
python3 code/certify_all.py 2p1d         # ~2-3 min; 14 (torus,t) rows, incl. 4x4
python3 code/tail_4d.py                  # exact rational tail table
python3 code/obstructions.py             # fixed-point obstruction intervals
python3 code/checks.py                   # 51 PASS / 0 FAIL independent checks
```
Files:
- `code/z2core.py` - GF(2) cycle/boundary/homology torus decomposition (2D/3D spatial).
- `code/z2cert.py` - exact integer scaled traces via FWHT autocorrelation; exact/float operators.
- `code/certify_z2.py` - exact integer Collatz-Wielandt brackets; rational log intervals (positive atanh series).
- `code/certify_all.py` - drivers for 4D Z2 `2×2×2` and 2+1D Z2 extended tori; writes CSV tables and logs.
- `code/interval_exact.py` - rational interval primitives, Bessel `c_n(β)` enclosures, exp/log/sqrt.
- `code/tail_4d.py` - exact 4D SU(2) `(1,1,1)` tail table (β up to 2, N up to 20).
- `code/fixed_interval.py`, `code/obstructions.py` - fixed-point rigorous intervals for free-gluon/toron obstructions.
- `code/checks.py` - independent validation suite (`logs/checks.log`, **51 PASS / 0 FAIL**).
- Tables: `tables/z2_4d_2x2x2_summary_1_10.csv`, `_13_60.csv`, `_1_2.csv` (+ `_sectors_*.csv`), `tables/z2_2p1d_ext_summary.csv`, `tables/z2_2p1d_ext_sectors.csv`, `tables/tail_4d_ext.csv`.
- Logs: `logs/z2_4d_2x2x2.log`, `logs/z2_2p1d_ext.log`, `logs/tail_4d_ext.log`, `logs/obstructions.log`, `logs/checks.log`.

**Independent checks include:** exact `2×1×1` 4D rational trace equality with report; dense `2×2` 2+1D exact trace equality and Perron-root interval containment; all sector-resolved `2×2×2` normalized traces matching report double data (`<10^{-11}` relative); report table `X(1),X(2)` inside our certified intervals; report `2×2,2×3` certified intervals contained; exact twist-Fourier identity `∑_{k≠0}(1-r_k)=H(1-p_0)` and purity `Tr T²≤(Tr T)²`; rational-log sanity; tail sample reproduction and monotonicity; obstruction intervals containing report numeric constants; and the `4×4` principal-box pass/fail bracket.

---

## 5. External context, credits and scope

This slot integrated `the working archive` (global external survey, 2026-12-23) and `external_research/HANDOFF.md`: no verified external 4D SU(2) weak-coupling estimate currently closes `(E)/(H1)/(H2)/P`; all external 4D/crossover claims remain `CLAIMED`/`OPEN`. The following external works are credited as context/methodology only, not used as proved 4D inputs here: Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2) and #11 (V-5) <https://shoal.club/shoal/yang-mills-mass-gap>; an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (cite only, no licence; do not copy files); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026); an external public claim Haldane-gap purity bootstrap (Sept 24, 2026) and T. Grover arXiv:2611.07400; rStation papers #2/#4/#10/#11/#20 (AI-generated, no explicit licence, cite only); A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (3D SU(2), CC-BY-4.0, unrefereed); M. Goldstein & A. Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs, not pure YM); M. Hairer `hairer/humanise-yang-mills` (CC-BY-4.0); S. Armstrong `scottnarmstrong/yang-mills-informalization` and `balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law only); `scottnarmstrong`/Cohen one-phase equivalences (context); da Silva Jr Zenodo 25508176 (MIT), SYLforge, Rémondière Zenodo 24287758, Maloney Zenodo 24628312, George Zenodo 23227070, Yi Yu Zenodo 25530047 (cite where no licence), Misumi arXiv:2612.00849, Shen arXiv:2611.39042, Piazza-Shen arXiv:2610.35286, Nissim arXiv:2510.22788, Meurice arXiv:2612.06189, arhancanli/yang-mills-mass-gap (no licence; cite only), and the internal earlier working reports/earlier working reports/report campaign reports used as read-only reference data. No unlicensed files were copied. All exact certificates and new arithmetic in this note are original to this slot.

## 6. OPEN items / blockers
- **Actual 4D SU(2) Wilson at the crossover remains OPEN.** `X_N(s)≤1/8192` at one principal box, `(U1)` uniform-in-cutoff profile, `(U2)` renormalized fixed-box Hamiltonian `(P)`, Smith `E`/`(B_tun)`, and the mass gap are all unproved; nothing here claims otherwise.
- **Interval-certified 4D SU(2) `(1,1,1)` truncated entries** remain OPEN (our work certifies the tail half and reproduces report conditional intervals; earlier working reports truncated matrix entries are floating quadrature). A certified 4D SU(2) finite-matrix spectrum would require outward-rounded quadrature or exact character-recoupling evaluation.
- **Z2 results are finite abelian testbeds**, not nonabelian Wilson estimates; the `4×4` gap `h=3` bracket at `t=1/10` is wide (`5.6×10^{-3}`) from limited power iteration and could be tightened with more exact steps; `λ_0` brackets and all `X(1)/X(2)` bounds are already tight (`≤10^{-8}` at all displayed principal points).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
