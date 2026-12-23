# report - Opening 26: Gauge compression, physical torons and testbeds (B3 constructive/adversarial)

**Slot:** report · **Role:** B3 Breach-Constructive/Adversarial · **Status:** complete (exact certificates PASS; public submission prepared).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Verdict at a glance

1. **Verified predecessor state (`QUOTE`/`PROVED`, independent reading).** Exact gauge-invariant compression `A'=U A^c ⊕ H_⊥` is `PROVED` for any gauge-invariant finite-volume law and equivariant block map (report; report; report; report). H2 Def. 99 is stated on `A'`, so pure-gauge modes drop exactly. The full-`L²` H2 extension is **false** (`COUNTEREXAMPLE`: 1D `Z_2` L=4 in report; nonabelian `Q8` 1D toy in report). For BL, commutation only gives `||S||_{L²}=max(||S|_{A^c}||,||S|_{A^c⊥}||) ≥ ||S_{gi}||`; the claimed equality `||S||=||S_{gi}||` was left `OPEN` by earlier working reports (and report's tiny 4×2 toy had `T(x)` equal to all coarse links so could not test it). The missing proof of equality would require showing the gauge-variant block `S|_{A^c⊥}` is zero or smaller; `D_x=0` on `A^c⊥` is not implied.
2. **NEW exact rational result (`PROVED`, exact Fraction certificates; 2D `Z_2` testbed).** On the 2D `Z_2` Wilson torus `2×4 → 1×2` (`b=(2,2)`, `n'=2`, `n=1`, `m=tanh β=1/2`, raw coarse dimension 16, invariant dimension 8):
   - The full raw-space BL operator `S=Σ_x(M_x−P_T)` commutes **exactly** with the coarse gauge average `R` (`R²=R`), is exactly weighted-selfadjoint, and splits into `A^c ⊕ B^c`.
   - **`||S|_{B^c}|| = 32/273 = 0.117216…` exactly** (4-dimensional top eigenspace in `B^c`; rational eigenvectors; exact PSD upper certificate `(32/273)I − S_B ⪰ 0` and exact Rayleigh witnesses). Hence `S|_B ≠ 0`, so the tempting repair "`D_x=0` on gauge-variant coarse functions" is **FALSE** already in a 4-state-coarse Wilson model.
   - **`||S||_full = ||S_{gi}|| = 128/273 = 0.468864…` exactly** (exact PSD certificates `(128/273)I − S ⪰ 0` and `(128/273)I − R S R ⪰ 0`; an exact rational eigenvector in the invariant subspace attains Rayleigh quotient `128/273`). Thus norm equality **holds** in this testbed despite `S|_B ≠ 0`, because the invariant block norm is exactly four times larger.
   - Independent scan (`NUMERICAL`, exact weights/enumeration, floating eigensolves) over Wilson `m=1/5,1/3,1/2,2/3,4/5,9/10` and `n'=1` found `||S||_full = ||S_{gi}||` each time (the top eigenvector sits in `A^c`), with `||S|_B|| > 0`; flat-sector/toron/orbit mixtures and `pmixture` checks are in §3.
   - **Scope (`OPEN`):** universal equality `||S||=||S_{gi}||` for all gauge-invariant measures/geometries remains OPEN; we have not proved it and not refuted it. What is now proved is that the proposed proof route `S|_B=0` is false, while equality is exact in the minimal nontrivial 2D Wilson testbed. This does **not** touch actual 4D SU(2) Wilson `(BL)`/`(H2)`, which remains OPEN.
3. **Predecessor exact certificates verified/consistent.** Gauge compression, kernel dimensions (`ker B=45L^4 gauge +135L^4 physical` in 4D), free-Maxwell corner `C_c(K_*)=(2/(8+m²))(I−J/4)`, massless low-K `λ_min/L²→1/(4π²)` (a massless free-Maxwell benchmark, not Wilson/massive), physical flat torons retained (`Q=I` on flat support), and the 2D `Z_2` finite H2 constants (earlier working reports/earlier working reports) are consistent with our independent construction; we do not re-claim them as new.
4. **External context (from report verified survey; cite only, untrusted fetched content treated as data).** Misumi arXiv:2612.00849 treats SU(2) Wilson on `R²×T²` with unit 't Hooft flux at weak coupling and fixed compact `N` - a flux-sector comparison only, not 4D `R⁴` and not a gap proof for our setting. Francescato Hexagon `2612.00919v3`/`2612.03348v2` gives 3D SU(2) transfer-matrix/purity-bootstrap gap certificates in 3D - method calibration only, not 4D Wilson. Our finite torus quotient/sector definitions are explicit: coarse raw link space vs gauge-invariant algebra `A^c` are distinguished throughout, and `q=0` flux/holonomy sectors are never conflated with physical toron sectors.

---

## 1. Exact model and definitions (`PROVED` algebra; `NUMERICAL` verification)

Fine torus `Λ_f=(Z/2Z)×(Z/4Z)` (16 links), coarse `Λ_c=(Z/1Z)×(Z/2Z)` (4 links), `b=(2,2)` straight-path block map `c(U)_{Y,0}=U_{(0,2Y),0}U_{(1,2Y),0}`, `c(U)_{Y,1}=U_{(0,2Y),1}U_{(0,2Y+1),1}`. Fine cubes `V'_x` side `n'=2` (or `n'=1` in the toy scan); coarse cubes side `n=1`. `T(x)` is the set of coarse links whose straight path meets `V'_x`; `P_T` is the coarse conditional expectation given coarse links outside `T(x)`. Exact positive integer weights at `m=p/q`: `W(U)=∏_{p}(q+p(−1)^{U_p})` (constant `q^{#p}` drops in all conditionals); `W_c(V)=Σ_{c(U)=V}W(U)`. All sums over the `2^{16}=65536` raw fine states are exact integer enumeration; every `M_x,P_T,D_x,S,A` entry is constructed as an exact rational `Fraction`.

Operator conventions follow `XAVG_RP.md`/an earlier working report:
`M_x=U^*P'_xU`, `D_x=M_x−P_T`, `S=Σ_x D_x`, `A=Σ_x(I−P_T)`, where `U F=F∘c`. Weighted inner product `<f,g>_W=Σ_V W_c(V)f(V)g(V)`; operators are self-adjoint w.r.t. this inner product, and eigenvalues are computed via the similarity `D^{1/2} M D^{−1/2}` (`D=diag(W_c)`), never from raw nonsymmetric entries.

Exact checks (`exact_cert.log`, `bl_m05_v3.log`; raw coarse 16 states, `W_c∈{1183744,921600}`):
- `S R = R S` exact; `A R = R A` exact; `R^2=R` exact; `W_c(i)S_{ij}=W_c(j)S_{ji}` exact.
- `T(x)` for the 8 fine cubes: `[(0,1),(0,1),(1,2,3),(1,2,3),(2,3),(2,3),(0,1,3),(0,1,3)]`.

---

## 2. Exact two-sided certificates at `m=1/2` (`PROVED`; `exact_cert.py` → `exact_cert.log`)

Exact positive eigenvalues of `S` and its blocks (top values certified exactly by exact nullspaces plus exact PSD upper certificates; other listed block values are `NUMERICAL`):
- `A^c` block `R S R`: top eigenvalue **`128/273`** exactly, attained by an exact rational invariant eigenvector (`R v=v`, `B v=0`, weighted Rayleigh `128/273`, `||v||_W²=4867555328/225` from `exact_cert.log`); the two other positive eigenvalues are numerically `0.205242…, 0.263622…`.
- `B^c` block `(I−R)S(I−R)`: **exactly four nonzero eigenvalues, all equal to `32/273`** (4-dimensional nullspace of `S−32/273 I` in `B^c`, all with exact weighted Rayleigh `32/273`; exact PSD `(32/273)I−S_B ⪰ 0`).
- Consequently `||S||_full=||S_{gi}||=128/273` and `||S|_B||=32/273=¼·128/273`, both **exact rationals**, certified by exact rational LDL/Sylvester PSD checks (`is_psd_exact` on `H_{ij}=W_c(i)M_{ij}`) and exact rational witnesses. The `A^c−B` ratio is exactly 4 here (not claimed universal).

This is a clean correction to both overstatements:
- `D_x|_{B^c}=0` is **FALSE** (`COUNTEREXAMPLE` to that attempted repair; `||S|_B||=32/273>0`).
- Nevertheless `||S||=||S_{gi}||` holds in this model (`PROVED`); no general equality or strict inequality theorem is claimed (`OPEN`).

---

## 3. Additional checks and adversarial scans (`NUMERICAL` unless stated)

- Wilson `m=1/5,1/3,1/2,2/3,4/5,9/10` (`bl_m05.log`, `scan_m.log`): `S|_B>0` in every case; top eigenvector always sits in `A^c`, `||S||_full=||S_{gi}||` to displayed precision; ratio `||S|_B||/||S_{gi}|| = 0.25,0.25,0.25,0.25,0.25,0.25` in the `m=1/2…9/10` range (0.25 exactly at 1/2 by certificate; other rows numerical; values at small `m` also ~0.25). `n'=1` toy (`bl_n1_v3.log`): `||S||=1.7944219781`, `||S_{gi}||` same, `||S|_B||=1.4124564011` (ratio `0.7871`, still `<1`).
- Single gauge-orbit measures (`pure`, `toron` modes): `S=0` exactly in both full and blocks (consistent with the product/orbit structure; `bl_pure.log`, `bl_toron10.log`).
- Fine measures constant on coarse fibers, `W(U)=w(c(U))` (`bl_measure_search.py`): `S=0` to rounding for all tested orbit weights (`bl_measure_search.log`); confirms that a nontrivial fine conditional (Wilson coupling) is necessary for `S≠0`, and these non-Wilson measures do not produce a counterexample to equality.
- Mixture of Haar + pure-gauge orbit (`pmixture`, `bl_pmix100.log`): equality still holds (`1.41619` both; B block `0.57964`).
- Flat-sector support scan (`flats`, masks 1..15 over the four `(h_x,h_y)` toron sectors, `scan_flats.py` → `scan_flats.log`): **all 15 nonempty flat-supported laws give `S=0` exactly** (`full=gi=B=0`); consistent with the exact flat-law benign picture (no counterexample to equality; no Wilson dynamics).
- Independent exact rerun of the predecessor 1D `Z_2` counterexample (`report/exact_1d_compression.py`, output `verify_1d_w36_203.log`): invariant frontier `C_A^min=0,C_B^min=2, S(1,1)` fails; full mean-zero frontier `C_A≥2,C_B=2` (PSD certificates for `2L'-Q_A`, `2L'-T_c` true, `L'-Q_A` false), witnesses `Q_A/L'=2`, `T_c/L'=2`. Verified.

---

## 4. What is proved vs open, and relevance to Opening 26

- **Proved here (new):** the exact rational certificate pair for the nontrivial 2D `Z_2` Wilson testbed: `S|_B≠0` with exact norm `32/273`, and exact full/gauge-invariant BL norm equality `128/273`. This closes the specific question "is `D_x=0` on `A^c⊥`?" negatively with an exact counterexample, while showing the norm equality itself can hold for nontrivial reasons.
- **Verified predecessors (not new):** exact compression `A'=UA^c⊕H_⊥` (`PROVED`); full-`L²` H2 extension false (`COUNTEREXAMPLE`: report 1D Z2, report Q8); physical kernel dimensions `45L^4` gauge + `135L^4` physical; free-Maxwell corner compression `(2/(8+m²))I_3`; massless low-K `λ_min/L²→1/(4π²)` (free Maxwell, `m²=0` qualifier essential; massive `m²>0` saturates); flat torons physical and holonomy-preserving; 4D actual Wilson `(H2)/(BL)/(X_avg)`/gap `OPEN`.
- **Open / blockers:** universal `l²`-norm equality `||S||_{L²}(μ^c)=||S_{gi}||` for all gauge-invariant laws; existence of a gauge-invariant/Wilson measure on a larger torus with `||S|_B||>||S_{gi}||`; actual 4D SU(2) Wilson bounds; nonperturbative toron effective potential; external comparisons (Misumi/Francescato) are lower-dimensional/different-regime only.

---

## 5. Files (all in `the working archive`)

- `REPORT.md` - this report.
- `bl_norm_equality.py` - exact raw-space model, operators `S,A,R`, weighted symmetrization, Jacobi spectra, exact rational witnesses/PSD checks (`python3 bl_norm_equality.py 1 2 wilson`; optional `nprime` arg 1 toy).
- `exact_cert.py` + `exact_cert.log` - exact Fraction two-sided certificates (`||S|_B||=32/273`, `||S||=||S_{gi}||=128/273`).
- `bl_norm_equality.py` logs: `bl_m05_v3.log`, `bl_n1_v3.log`, `bl_pure.log`, `bl_toron10.log`, `bl_pmix100.log`, `scan_m.log`, `bl_measure_search.log`, `scan_flats.log`, `exact_cert.log`; predecessor exact 1D rerun `verify_1d_w36_203.log`.
- `bl_measure_search.py` - non-Wilson coarse-fiber measure search (all `S=0`); `scan_flats.py` - flat toron-sector mask scan (all `S=0`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
