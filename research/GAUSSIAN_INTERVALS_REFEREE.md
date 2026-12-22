# Certified Gaussian intervals and finite-box referee audit

**Slot:** report (R2 Referee-Liaison, Opening 8: Certified finite-box computation and rigorous interval bounds)
**Date:** 2026-12-22/23
**Label convention:** `PROVED` = exact algebra/inequality from scratch; `NUMERICAL` = floating-point finite computation; `TOY` = finite small-torus / 1D testbed only, never an actual 4D SU(2) Wilson theorem; `COUNTEREXAMPLE` = a stated direction/claim is false; `OPEN` = not established.

---

## 0. Verdict card

| # | Item | Independent replication result | Label |
|---:|---|---|---|
| 1 | report certified Gaussian first-chaos intervals (`CERTIFIED_MC.md` §3, 24 CSV brackets) | **24/24 independently certified PASS, 0 failures.** Rebuilt `A, C_f, C_c, N, D` over exact `Fraction` from the definitions, looping over every cube translate directly (no translation shortcut). New certificate: metric `D ≻ 0` via exact rational LDL^T/Sylvester pivots; upper bound `hi` from `hi*D - N ≻ 0`; lower bound `lo` from an explicit rational witness vector `v` with `v^T(N - lo D)v > 0`. All endpoints re-proved from scratch (`logs/verify_w32_41_csv.log`). | `PROVED` (finite rational matrix, `TOY`) |
| 2 | New certified small-volume brackets | **22 new exact rational brackets**, width `2e-9`: `m² ∈ {1/4, 2, 4}`, `n=2,3,4`; `m²=1, n=10` (`L=24, n'=20`): `ε_X ∈ [0.083138375785, 0.083138377785]`, `n'ε_X ∈ [1.66276752, 1.66276756]`, `‖S‖ ∈ [1.836632902479, 1.836632904479]`; `m²=10, n=6`. Every row passed the exact upper-PD and rational-witness checks inside `certify` (`logs/extend_gaussian.log`, `data/gaussian_certified_new.csv`); `D ≻ 0` holds structurally (`C_c ≻ 0` and `∩_x ker S_x = {0}` because every coarse site lies in some cube `T_x`), and the added explicit metric-PD check (now in `certify`) was run on sample cases. | `PROVED` (finite rational matrix, `TOY`) |
| 3 | Earlier Monte Carlo feasibility audit (`CERTIFIED_MC.md` §2) | Counts, Hoeffding number, Doeblin exponent, Bessel tails and ideal-i.i.d. estimates are reproduced arithmetically, **but the earlier report reverses two inequality directions**: (i) §0 item 1 / §2.2 label `log10 a_L ≤ -91.72` and claim `≳10^99` proposals are *needed*; Jensen gives `a_L = Z_L e^{-βN_p} ≥ e^{-βN_p}`, i.e. only an **upper** bound `N/a_L ≤ N e^{βN_p} ≈ 10^99` on the rejection budget. (ii) §2.3 says rigorous MCMC "needs at least `Ω(1/δ_sweep)` sweeps"; a lower bound on `δ` gives only an **upper** bound on the Doeblin-certified mixing budget (`≤ 10^{825.5}` at `L=2, β=2.2`), which is vacuous, not a lower bound on true mixing time. the check data itself prints the correct directions in its comments/headers, so this is a report-text errata, not a code failure. | `COUNTEREXAMPLE` to stated direction; exact arithmetic `PROVED`; impossibility conclusion `OPEN`/heuristic (not a theorem) |
| 4 | Toy exact diagonalization replication | (a) 1+1D Z2 direct gauge-fixed enumeration matches the transfer formula, with the raw-sum normalization `Z_direct = 2[(2coshβ)^{LxLt} + (2sinhβ)^{LxLt}]`, to `≤8.4e-15` for `2×2, 2×3, 3×2, 3×3`. (b) 2+1D Z2 spatial `2×2` 32-state transfer matrix reconstructed independently (temporal kernel `K_t`, center cocycles, four 8×8 Fourier blocks, own Jacobi solver): `2^6 Tr M² = 2^7 Z_direct(2×2×2)` to `≤4.3e-13`, and gaps/traces at `β = 0.3, 0.7614133, 1.5` reproduce `CTL_TOYS` `N=2` values. | `NUMERICAL` (`TOY`) |
| 5 | SU(2) `2×2` torus four-plaquette integral | Independent S³ Weingarten contraction gives `∫_{SU(2)^8} ∏_{p=1}^4 χ_{1/2}(U_p) dU = 1/16` exactly (`PROVED` finite algebra). This supports `CTL_TOYS` §0.4/§4 correction: the connected four-plaquette β⁴ term is `(β/2)^4/16 = β^4/256`, matching multiplicity 1 and excluding `d_j² = 4` (which would give `β^4/64`). Minor wording caution: the full partition function also has local single-plaquette β⁴ terms, so "leading β⁴ partition term" should read "connected four-plaquette term". | `PROVED` (finite algebra, `TOY`) |
| 6 | report exact small-torus series / β¹²-β¹⁴ spin-network sums | Not re-derived in this slot (only its `1/16` input was independently checked). Its `EXACT` spin-network amplitudes and truncated-series brackets remain `QUOTE` here; no contradiction found. | `QUOTE` / `OPEN` for independent replication |
| 7 | Actual 4D SU(2) Wilson / Clay target | Nothing here changes the actual-Wilson status. No `E`, `H2`, `BL`, `D_N > 2/137`, or continuum/mass-gap claim is proved. | `OPEN` |

**Bottom line for the integrator:** Opening 8's certified *finite-matrix toy* computation is real and independently reproducible (24/24 plus 22 new brackets), and the toy exact diagonalization tables replicate. However, `CERTIFIED_MC.md` needs an erratum before public export: its rejection and Doeblin "impossibility" paragraphs state lower bounds where only upper bounds are proved. The qualitative feasibility judgement (brute-force quadrature, exact rejection with the simple Haar envelope, and Doeblin-based certification are hopeless at `β≈2.2`) is plausible and consistent with the code, but must be stated as `NUMERICAL`/heuristic, not as a proved lower bound on cost/sweeps.

---

## 1. Independent replication of the certified Gaussian first-chaos intervals

### 1.1 What was rebuilt (`PROVED`, exact rational arithmetic)

For the 1D periodic massive Gaussian block-average testbed of earlier working reports with fine torus `M=2L`, coarse side `L=2n+4`, block size `b=2`, coarse side `n'=2n`, and rational `m²`:

- Precision matrix `A = m² I + L_periodic`; exact `C_f = A^{-1}` by rational Gauss-Jordan.
- `B_{y,j} = (1/2)(δ_{j,2y}+δ_{j,2y+1})`, `C_c = B C_f B^T`.
- For every fine cube translate `x = 0,…,2L-1`, `V_x = {x,…,x+n'-1} mod 2L`, `E = V_x^c`, `T` = coarse blocks meeting `V_x`, `T^c` = disjoint blocks. `ImP = I - ` (regression rows on `T^c`: `e_k - (C_c[T^c,T^c]^{-1} C_c[T^c,:])_k` for `k∈T^c`, identity rows on `T`). Then
  `G_x = (C_{E,B^T ImP})^T C_{EE}^{-1} C_{E,B^T ImP}`, `H_x = ImP^T C_c ImP`,
  `N = Σ_x G_x`, `D = Σ_x H_x`.
- Targets: `ε_X = λ_max(D^{-1} N)` and `‖S‖ = λ_max(C_c^{-1} N)`.

This reproduces the exact rational matrices of report (verified exact equality of `C_f, C_c, N, D` on `(n,m²)=(2,1),(3,1/10),(4,10)` via `code/ref_gaussian_certified.py crosscheck`).

### 1.2 Independent certificate (different from report's inertia counting)

For a symmetric rational pencil `(N,M)` with `M ≻ 0` (where `M=D` for `ε_X` and `M=C_c` for `‖S‖`):

1. **Metric positive definiteness:** exact rational no-pivot `LDL^T` on `M`; all pivots strictly positive. (Sylvester criterion; exact.)
2. **Upper endpoint `hi`:** exact rational no-pivot `LDL^T` on `hi*M - N`; all pivots strictly positive ⇒ `hi*M - N ≻ 0` ⇒ `λ_max(M^{-1}N) < hi`.
3. **Lower endpoint `lo`:** take a rational vector `v` obtained by rounding the double-power-iteration eigenvector to denominator `10^9`; check exactly `v^T (N - lo M) v > 0` ⇒ `λ_max(M^{-1}N) > lo` (since `M ≻ 0`).
4. Endpoints are dyadic rationals around a double seed; the double seed is only a seed and is not part of the proof.

No floating-point decision enters the certificate. Width of each reported interval is `2×10^{-9}`.

### 1.3 Verification of the 24 report brackets

`python3 code/ref_gaussian_certified.py verify` rebuilds every `(n,m²)` system from scratch, reads the stored rational endpoints from the check data, and re-certifies each row with the method above:

```
report independent verification of report CSV: 24/24 pass, 0 fail
```

Log: `logs/verify_w32_41_csv.log`. Selected checks include `m²=1, n=8`: `ε_X∈[0.101520344298, 0.101520364299]`, `‖S‖∈[1.836632824817, 1.836632844817]`; `m²=10, n=4`: `‖S‖∈[1.174233592045, 1.174233612046]`. All agree with the report CSV and double-precision limits.

### 1.4 New certified brackets (`data/gaussian_certified_new.csv`, `logs/extend_gaussian.log`)

All rows below are exact rational intervals of width `2×10^{-9}`, certified by metric-PD + `Sylvester(hi*M-N)` + rational witness at `lo`. Values printed to 12 decimals are the exact rational endpoint decimals truncated/rounded by `%.12f`.

| m² | n | n' | L | ε_X interval | n'ε_X interval | ‖S‖ interval |
|---:|---:|---:|---:|---|---|---|
| 1/4 | 2 | 4 | 8 | [0.388390662743, 0.388390664743] | [1.553562650971, 1.553562658971] | [2.251958005998, 2.251958007998] |
| 1/4 | 3 | 6 | 10 | [0.262491746246, 0.262491748246] | [1.574950477474, 1.574950489474] | [2.305590161385, 2.305590163385] |
| 1/4 | 4 | 8 | 12 | [0.211062048975, 0.211062050975] | [1.688496391801, 1.688496407801] | [2.285147968188, 2.285147970188] |
| 2 | 2 | 4 | 8 | [0.276773361328, 0.276773363328] | [1.107093445312, 1.107093453312] | [1.582039534905, 1.582039536905] |
| 2 | 3 | 6 | 10 | [0.205190491850, 0.205190493850] | [1.231142951098, 1.231142963098] | [1.583565942420, 1.583565944420] |
| 2 | 4 | 8 | 12 | [0.162950152112, 0.162950154112] | [1.303601216895, 1.303601232895] | [1.583456958910, 1.583456960910] |
| 4 | 2 | 4 | 8 | [0.251940732342, 0.251940734342] | [1.007762929368, 1.007762937368] | [1.366431377409, 1.366431379409] |
| 4 | 3 | 6 | 10 | [0.184083485323, 0.184083487323] | [1.104500911936, 1.104500923936] | [1.366596716004, 1.366596718004] |
| 4 | 4 | 8 | 12 | [0.145015213729, 0.145015215729] | [1.160121709835, 1.160121725835] | [1.366591892890, 1.366591894890] |
| 1 | 10 | 20 | 24 | [0.083138375785, 0.083138377785] | [1.662767515693, 1.662767555693] | [1.836632902479, 1.836632904479] |
| 10 | 6 | 12 | 16 | [0.089036545668, 0.089036547668] | [1.068438548017, 1.068438572017] | [1.174233600953, 1.174233602953] |

Observations (`NUMERICAL`, finite `n` only): `m²=1` extends the report sequence smoothly (`n'ε_X` rises to `1.66277` at `n=10`, `‖S‖` approaches `1.836632904…`); the new low-mass `m²=1/4` `‖S‖` is slightly nonmonotone in `n` (`2.25196 → 2.30559 → 2.28515`), so no monotonicity claim is made. As report already warned, these are first-chaos quadratic forms on finite 1D Gaussian tori, not full-`L²` Gaussian all-chaos bounds and not SU(2) Wilson.

---

## 2. Audit of the Monte-Carlo feasibility inequalities (`CERTIFIED_MC.md` §2)

Independent recomputation is in `code/obstacle_audit.py`, log `logs/obstacle_audit.log`. Exact checks reproduced:

- Lattice counts: `V=L^4`, links `4L^4`, plaquettes `6L^4`, gauge-fixed dimension `9L^4` (`144, 729, 2304, 36864` for `L=2,3,4,8`).
- Rejection sampler: `a_L = Z_L e^{-βN_p}`. Since `⟨cos θ_p⟩_Haar=0`, Jensen gives `Z_L ≥ exp(β Σ_p⟨cosθ_p⟩)=1`, hence **`a_L ≥ e^{-βN_p}`** (lower bound on acceptance). Equivalently `N/a_L ≤ N e^{βN_p}` (upper bound on expected proposals). Trivial other bound `Z_L ≤ e^{βN_p}` gives `a_L ≤ 1`.
- Hoeffding `N = 2 log(2/δ)/ε² = 42,832,826` for `ε=10^{-3}, δ=10^{-9}` (report's `4.28×10^7` correct).
- Heat-bath minorization: per link conditional density ratio to Haar `≥ e^{-2β|V|} ≥ e^{-12β}` (`|V|≤6`), sweep over `4L^4` links gives `exp(-48βL^4)`, Haar→μ factor `e^{-βN_p}`, so **`δ_sweep ≥ e^{-β(48L^4+6L^4)} = e^{-54βL^4}`** (lower bound on `δ_sweep`).
- Character tail: `w = Σ_{m≥0} t_m χ_{m/2}`, `t_m=(m+1)I_{m+1}(β)/I_1(β)`, `|χ_{m/2}|≤m+1`, `R_M=Σ_{m>M}(m+1)^2 I_{m+1}/I_1`. Recomputed Bessel values: `t_1 = 2I_2/I_1 = 0.866255, 0.928958, 0.987026` at `β=2.0,2.2,2.4`; at `β=2.2`: `R_8=4.726e-5, R_20=2.036e-18, R_30=4.616e-32`; minimal `M` under the crude log-Z bound `N_p R_M e^{β(N_p-1)} Z_1 < 10^{-3}` on `L=2,N_p=96` is `M=64,70,76` at `β=2.0,2.2,2.4` (labels `65,71,77`); `log10((M+1)^Np)=174.0,177.7,181.1` (report's `10^{178}` at `β=2.2` correct).
- Ideal i.i.d. noise: pair `(2,4)`: target `σ_P(4)=2.03e-5`, `4.7e5` sweeps/point; pair `(4,8)`: target `1.27e-6`, `1.2e8` sweeps/point (or `1.0e6` with favorable `σ_P(8)=2e-5`). Matches report's `NUMERICAL` estimates.

### 2.1 Errata: reversed inequality directions in the report text

| Location in `CERTIFIED_MC.md` | Stated | Correct statement from the same proof |
|---|---|---|
| §0 item 1 ("one needs `10^{99}` proposals"); §2.2 table/lines 88, 98-109 | `log10 a_L ≤ -91.72`; `N/a_L ≈ 10^{99}` required | Jensen gives `log10 a_L ≥ -91.72`, so `N/a_L ≤ 10^{99.35}` is an **upper** bound on expected proposals (vacuous budget), not a proved lower bound. A lower bound on cost needs an **upper** bound on `Z_L`, not proved there. |
| §0 item 1 / §2.3 line 124 | Doeblin minorization implies one "needs at least `Ω(1/δ_sweep)` sweeps" (factor `10^{825.5}` at `L=2,β=2.2`) | `δ_actual ≥ δ_sweep` gives a certified mixing bound `n ≤ O(log(1/ε)/δ_actual) ≤ O(log(1/ε)/δ_sweep)` = huge; the lower bound is too small to certify anything. It does **not** prove the true chain mixes slowly or needs that many sweeps. |

Notably the check data prints the correct direction in its own text ("`log10 worst-case proposal upper bound(N*e^{beta N_p})`", "`this is a valid minorization... shows Doeblin-based certification is vacuous here, not that the actual chain mixes slowly`"). The summary text appears to have reversed these when describing the script. **Recommended action:** fix §0 items 1-2, §2.2 caption/paragraphs and §2.3 final sentence before public export; keep the qualitative feasibility conclusion labelled `NUMERICAL`/heuristic. The spin-truncation and ideal-i.i.d. paragraphs are arithmetically consistent with their stated crude bounds (and properly conditional).

---

## 3. Toy exact-diagonalization replication (`code/exact_diag_referee.py`, `logs/exact_diag_referee.log`)

### 3.1 1+1D Z2 gauge (`NUMERICAL` check of an exact identity)

Direct sum over all `2^{V+1}` gauge-fixed link configurations on `Lx×Lt` tori vs the transfer eigenvalues `λ0=(2coshβ)^{Lx}`, `λ1=(2sinhβ)^{Lx}`. For `(Lx,Lt) ∈ {(2,2),(2,3),(3,2),(3,3)}` and `β ∈ {0.2,0.5,1.0}`:

```
Z_direct = 2 * [ (2 cosh beta)^{Lx*Lt} + (2 sinh beta)^{Lx*Lt} ]
```

with relative discrepancy `≤ 8.4e-15`. The raw orbit count carries the factor 2 relative to the normalized transfer trace convention in `EXACT_GAUGE_SPECTRA` §1.1; eigenratio `(tanhβ)^{Lx}` and all twisted ratios are unaffected. Flagged as a normalization note, not an error in that report's eigenratio table.

### 3.2 2+1D Z2 spatial `2×2` transfer matrix (`NUMERICAL`, `TOY`)

Independent construction: gauge-fix a spanning tree (5 free link bits, 32 states), `w_i=e^{-β p_neg(i)}`, temporal kernel `K_t(δ)=e^{3βV} Σ_{W∈{0,1}^V} e^{-2β |δ ⊕ δW|}`, symmetric matrix `M_{ij}=K_t(δ_{ij}) w_i w_j`, center cocycles `c_x,c_y`, four orbit-Fourier blocks of size 8, dense Jacobi eigensolve.

- **Trace identity vs direct 3D orbit enumeration** (`2×2×2` torus, 17 free bits, 24 plaquettes): `2^6 Tr M² = 2^7 Z_direct` with relative errors `0`, `1.7e-14`, `3.0e-13`, `4.3e-13` at `β=0, 0.3, 0.5, 0.8`.
- **Spectra/traces at `N=2`** reproduce `CTL_TOYS` table:

| β | `E_{00,1}` | `E_{10}` | `E_{11}` | `L10` | `L11` | `θ(1)` | `X(1)` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.3 | 8.64780 | 4.52583 | 7.84250 | 1.5915e-2 | 6.0966e-4 | 3.2765e-2 | 0.03224 |
| 0.7614133 | 4.91190 | 0.51998 | 0.93497 | 0.60347 | 0.39793 | 1.6159 | 0.96160 |
| 1.5 | 11.48009 | 0.02013 | 0.04006 | 0.98011 | 0.96077 | 2.9210 | 1.36635 |

These match the quoted `CTL_TOYS` `N=2` entries (`8.648/4.526/7.843`, `3.277e-2/3.224e-2`; `4.912/0.5200/0.9350`, `1.616/0.9616`; `11.480/0.02013/0.04006`, `2.921/1.3664`) to displayed digits; differences are only rounding/truncated table precision. No `N=3` or larger torus was repeated here.

### 3.3 SU(2) `2×2` torus four-plaquette integral (`PROVED`, finite algebra)

Independent S³ Weingarten contraction on the 8-link, 4-plaquette `2×2` torus (each link carries two fundamental slots, one unique pairing weight `1/2` per link, four closed index loops each contributing `2`): exact result **`1/16`**. This confirms the report/`SMALLTORUS_DATA` input quoted by `CTL_TOYS` §0.4/§4. With `a_{1/2}(β)=(β/2)+O(β^3)` the connected four-plaquette contribution is `a_{1/2}^4/16 = β^4/256`; the multiplicity-1 transfer formula `(a_{1/2}/2)^4` gives the same `β^4/256`, whereas `d_j²=4` would give `β^4/64`. Thus the `CTL_TOYS` multiplicity-1 correction to `EXACT_GAUGE_SPECTRA` §1.2 is supported; the phrase "leading β⁴ partition term" in `CTL_TOYS` §4 should be read as "connected four-plaquette term" because the full partition function also contains local single-plaquette β⁴ terms.

---

## 4. Relation to openings and recent reports

- **O1/O2/O4 (principal-box spectrum, flux/twist gaps, toron potential):** the 2+1D Z2 transfer/spectrum replication validates the exact small-box transfer methodology used in `CTL_TOYS`/`SMALLTORUS_GAPS`; those remain `TOY`/`NUMERICAL`. The certified-interval method here applies to rational finite-dimensional quadratic forms only; it does not certify the continuous-link SU(2) operator or the floating quadrature behind the truncated transfer matrices.
- **O22 (gauge-invariant compression / physical torons):** our `1/16` integral and 2+1D Z2 exact diagonalization are a clean finite gauge-sector testbed (center sectors split; no claim about 4D physical torons).
- **O9/O10/O14/H2 work (`H2_EXTREMIZER`, Gaussian maps, `CERTIFIED_MC` §3):** the 24+22 certified brackets are a zero-error benchmark for first-chaos Gaussian `ε_X, ‖S‖` asymptotics; they remain 1D first-chaos toy values, not a BL/`X_avg` proof for Wilson.
- **MC routes (`LOOP_MCMC`, `MC_SERIES`, `CERTIFIED_MC` §2):** the errata do not rescue exact rejection or Doeblin MCMC certification at `β≈2.2`; the brute-force/Doeblin bounds are vacuous in the proved direction, so any impossibility claim must be stated qualitatively or backed by a genuine free-energy/mixing lower bound.
- **Exact series route (`SMALLTORUS_DATA`, `P0_SMITH`, `P0_BYPASS`, `BOREL_SADDLES`):** no new algebraic input here; the `1/16` spin-network check supports the small-torus character convention. The an earlier working report β¹²/β¹⁴ and `D2`/threshold brackets were not independently recomputed in this slot and remain `QUOTE`/`OPEN` from the referee standpoint.

---

## 5. Files, reproducibility, logs

The accompanying check files are self-contained:

- `code/ref_gaussian_certified.py` - independent exact rational matrix builder; modes `crosscheck`, `verify`, `extend`.
- `code/obstacle_audit.py` - independent §2 feasibility arithmetic and direction audit.
- `code/exact_diag_referee.py` - 1+1D Z2, 2+1D Z2 transfer/Jacobi, SU(2) `1/16` contract.
- `data/gaussian_certified_new.csv` - 22 new exact rational brackets.
- `logs/verify_w32_41_csv.log` - `24/24 pass, 0 fail`.
- `logs/extend_gaussian.log` - 22 new brackets generated (`271.8 s` wall).
- `logs/obstacle_audit.log` - recomputed obstacles and direction errata.
- `logs/exact_diag_referee.log` - exact-diagonalization checks.
- `run_all.sh` - reproduction script.

Run:

```sh
sh run_all.sh
```

`run_all.sh` reruns `obstacle_audit.py`, `exact_diag_referee.py`, `ref_gaussian_certified.py crosscheck`, `verify` (about 3-4 min on a loaded host) and documents the optional `extend` command (about 4.5 min; output already stored). Pure Python 3 stdlib; no floating-point claim is part of any rational bracket certificate.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
